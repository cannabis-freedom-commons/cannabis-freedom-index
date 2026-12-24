"""Reproduce the B3/B4 screen and the pharmacy comparisons in access.md."""

from collections import Counter
import json

from check_leads import DATA, EXPORT, annual, index, rows


# Editorial review of organised non-medical flower supply. See access.md for evidence.
# An empty string means no route identified in this review, never a legal finding.
ROUTES = {
    "CA": "retail", "UY": "pharmacy or club", "DE": "association", "MT": "association",
    "AG": "", "CZ": "", "DM": "", "GD": "", "LC": "", "LU": "", "TT": "", "ZA": "",
}


def screen():
    sample = index((r for r in rows(EXPORT / "scores.csv")
                    if r["rank"] and r["recreational"] == "Legal"), lambda r: r["id"])
    if sample.keys() != ROUTES.keys():
        raise ValueError(f"Review changes to the sample: {sample.keys() ^ ROUTES.keys()}")
    fields = "cultivation access clubs visitors seeds seeds_trade clones clones_trade".split()
    results = {}
    for found in (True, False):
        group = {k: {"route": ROUTES[k], **{f: sample[k][f] for f in fields}}
                 for k in sorted(sample) if bool(ROUTES[k]) == found}
        results["identified" if found else "unresolved"] = {
            "profiles": group,
            **{f: Counter(r[f] for r in group.values()) for f in ("seeds_trade", "clones_trade", "visitors")},
        }
    return results


def pharmacy():
    national = annual("ircca-uruguay-access.csv")
    months = index(rows(DATA / "ircca-uruguay-monthly.csv"),
                   lambda r: (int(r["year"]), int(r["month"])))
    places = index(rows(DATA / "ircca-uruguay-departments.csv"),
                   lambda r: (int(r["year"]), r["department"]))
    years = (2024, 2025)
    results, listed, territories = {}, {}, {}
    for year in years:
        n = national["uy", year]
        buyers, grams = int(n["buyers"]), int(n["grams_sold"])
        active = [int(months[year, m]["buyers"]) for m in range(1, 13)]
        results[year] = {
            "registered": int(n["pharmacy_registered"]), "buyers": buyers, "grams": grams,
            "grams_per_buyer": grams / buyers, "buyer_months": sum(active),
            "months_per_buyer": sum(active) / buyers, "grams_per_active_month": grams / sum(active),
            "jan_jun_mean_buyers": sum(active[:6]) / 6, "jul_dec_mean_buyers": sum(active[6:]) / 6,
        }

        d = {name: r for (y, name), r in places.items() if y == year}
        unknown = d.pop("sin dato")
        if len(d) != 19 or sum(int(r["pharmacies"] or 0) for r in d.values()) != int(n["pharmacies"]):
            raise ValueError(f"Check pharmacy coverage in {year}")
        # Blanks in 2024 are treated as no pharmacy listed only after checking the total.
        listed[year] = {k for k, r in d.items() if int(r["pharmacies"] or 0) > 0}
        territories[year] = {"unknown": int(unknown["pharmacy_registered"])}
        for label, keys in (("listed", listed[year]), ("none_listed", d.keys() - listed[year])):
            adults = sum(int(d[k]["adults_2023"]) for k in keys)
            count = sum(int(d[k]["pharmacy_registered"]) for k in keys)
            territories[year][label] = {
                "departments": sorted(keys), "adults": adults,
                "registered": count, "per_1000": count * 1000 / adults,
                "all_routes_per_1000": sum(int(d[k]["registered"]) for k in keys) * 1000 / adults,
            }
        t = territories[year]
        if t["listed"]["registered"] + t["none_listed"]["registered"] + t["unknown"] != results[year]["registered"]:
            raise ValueError(f"Check registration coverage in {year}")

    growth = {k: (results[2025][k] / v - 1) * 100 for k, v in results[2024].items()}
    newly_listed = {name: [int(places[y, name]["pharmacy_registered"]) for y in years]
                    for name in sorted(listed[2025] - listed[2024])}
    previous = sum(int(months[2023, m]["buyers"]) for m in range(7, 13)) / 6
    return {"annual": results, "growth_percent": growth, "territories": territories,
            "jul_dec_mean_buyers_2023": previous,
            "newly_listed": newly_listed, "no_longer_listed": sorted(listed[2024] - listed[2025])}


if __name__ == "__main__":
    print(json.dumps({"screen": screen(), "pharmacy": pharmacy()}, ensure_ascii=False, indent=2))
