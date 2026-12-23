"""Reproduce the exploratory comparisons in 2027.md. Read local CSVs only."""

import csv
from collections import Counter
from itertools import combinations
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "datasets"
EXPORT = Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / ".cache/page-review/data"
YEAR = 2026
SEGMENTS = "possession cultivation enforcement sharing consumption access".split()


def rows(path):
    with path.open(encoding="utf-8-sig", newline="") as stream:
        return list(csv.DictReader(stream))


def index(records, key):
    result = {}
    for row in records:
        k = key(row)
        if k in result:
            raise ValueError(f"Duplicate observation for {k}")
        result[k] = row
    return result


def annual(name):
    return index(rows(DATA / name), lambda r: (r["country"], int(r["year"])))


def countries():
    scores = rows(EXPORT / "scores.csv")
    ranked = index((r for r in scores if r["rank"]), lambda r: r["id"])
    panel = index(rows(EXPORT / "panel.csv"), lambda r: (r["id"], int(r["year"])))
    if max(y for _, y in panel) != YEAR:
        raise ValueError("Use the 2026 edition of the exports, including its current statuses.")
    for k in ranked:
        if any(float(panel[k, YEAR][s]) != float(ranked[k][s]) for s in SEGMENTS):
            raise ValueError(f"Panel and scores disagree for {k}")
    print(f"{len(ranked)} ranked countries, {len(scores) - len(ranked)} other profiles")

    def value(k, year, field="score"):
        row = panel[k, year]
        if row["basis"] != "recorded":
            raise ValueError(f"Review historical coverage for {k} in {year}")
        return float(row[field])

    def ahead(k, year):
        return sum(value(other, year) > value(k, year) for other in ranked)

    same = [k for k in ranked if value(k, YEAR) == value(k, YEAR - 1)]
    moves = Counter(ahead(k, YEAR) - ahead(k, YEAR - 1) for k in same)
    print("A1  Same score:", len(same), "Change in number strictly ahead:", dict(sorted(moves.items())))
    for r in rows(EXPORT / "history.csv"):
        if (r["country"] in ranked and r["date"].startswith(str(YEAR))
                and r["date_estimated"] == "false" and r["score_before"] != ""):
            print("A2 ", r["id"], r["score_before"], "→", r["score_after"])
    for k in ranked:
        changes = {s: value(k, YEAR, s) - value(k, YEAR - 1, s) for s in SEGMENTS}
        if any(changes.values()):
            print("A2 ", k, {s: v for s, v in changes.items() if v})

    for start in (2016, 2009):
        gains = [k for k in ranked if value(k, YEAR, "possession") > value(k, start, "possession")]
        sharing = Counter(value(k, YEAR, "sharing") - value(k, start, "sharing") for k in gains)
        print("B1 ", start, "to", YEAR, "possession up:", len(gains), "sharing deltas:", dict(sharing))

    for source in ("wdr2026", "earlier"):
        legal = [k for k, r in ranked.items() if r["recreational"] == "Legal" and r["users_source"] == source]
        older = []
        for k in legal:
            # Only compare a single dated survey year with a later year-end score.
            year = int(ranked[k]["users_survey_period"])
            if value(k, year, "possession") < value(k, YEAR, "possession"):
                older.append((k, year))
        print("C1 ", source, "lower possession score in survey year:", older, "out of", len(legal))
    print("C1  All legal profiles by source:", Counter(r["users_source"] for r in scores
                                                       if r["recreational"] == "Legal"))

    producers = [k for k, r in ranked.items() if r["production"] == "medical"]
    missing = [k for k in producers if ranked[k]["medical"] == "None verified"]
    print("H1  Medical production category:", len(producers), "no verified patient route:", len(missing), missing)
    starts = Counter()
    for (code, year), row in annual("clinicaltrials-cannabis.csv").items():
        if code.upper() in ranked and 2021 <= year <= 2025 and int(row["trials"]) > 0:
            starts[code.upper()] += int(row["trials"])
    print("H2  Trial hosts:", len(starts), "no verified patient route today:",
          {k: v for k, v in starts.items() if ranked[k]["medical"] == "None verified"})


def sourcing():
    uy = annual("oud-uruguay-cannabis-sourcing.csv")
    ca = annual("health-canada-cannabis-sourcing.csv")
    row = uy["uy", 2024]
    groups = {
        "legal_total": ["registered_grow", "club", "pharmacy", "shared_legal"],
        "domestic_illegal_total": ["unregistered_grow", "shared_unregistered",
                                   "bought_grower_club", "proxy_grower_club_pharmacy"],
        "dealer_flower_total": ["bought_flower", "proxy_flower", "shared_flower"],
        "dealer_pressed_total": ["bought_pressed", "proxy_pressed", "shared_pressed"],
    }

    def total(fields):
        return round(sum(float(row[f]) for f in fields), 1)

    for field, components in groups.items():
        if total(components) != float(row[field]):
            raise ValueError(f"Check Uruguay table 13 subtotal for {field}")
    if total([*groups, "unknown"]) != 100:
        raise ValueError("Check Uruguay table 13 denominator")
    print("B2  Uruguay legal including sharing:", [(y, r["legal_total"]) for (_, y), r in uy.items()])
    print("B2  Uruguay 2024 direct:", total(["registered_grow", "club", "pharmacy"]),
          "shared from legal sources:", row["shared_legal"],
          "all sharing:", total(["shared_legal", "shared_unregistered", "shared_flower", "shared_pressed"]))
    print("B2  Canada social (origin unspecified):", [(y, r["social"]) for (_, y), r in ca.items()])


def age_groups():
    germany = annual("esa-germany-cannabis-use.csv")
    international = {int(r["year"]): r for r in rows(DATA / "unodc-cannabis-use.csv")
                     if r["country"] == "de" and r["year"] and r["ages"] == "18-64"}
    for (code, year), row in sorted(germany.items()):
        if code == "de":
            print("C4 ", year, "ESA 18–64, 18–24, 25–39, 40–59, 60–64:",
                  [row["past_year" + suffix] for suffix in ("", "_18_24", "_25_39", "_40_59", "_60_64")],
                  "UNODC 18–64:", international.get(year, {}).get("prevalence", "missing"))


def affordability():
    prices = annual("euda-cannabis-prices.csv")
    wages = annual("eurostat-minimum-wages.csv")
    potency = annual("euda-cannabis-potency.csv")
    for start in (2014, 2019):
        counts = Counter()
        for k, year in sorted(prices):
            if year != start:
                continue
            pair = [(k, start), (k, 2024)]
            a, b = [float(prices.get(key, {}).get("herb_eur") or 0) for key in pair]
            x, y = [float(wages.get(key, {}).get("monthly_eur") or 0) for key in pair]
            if min(a, b, x, y) <= 0:
                continue
            counts["matched"] += 1
            counts["price up"] += b > a
            counts["wage share down"] += b / y < a / x
            counts["both"] += b > a and b / y < a / x
            t, u = [float(potency.get(key, {}).get("herb_thc") or 0) for key in pair]
            if min(t, u) > 0:
                counts["also potency"] += 1
                counts["THC up"] += u > t
            print(f"E1  {k} {start}→2024  €{a}→€{b}  gross wage share {a/x:.3%}→{b/y:.3%}")
        print("E1 ", start, "to 2024:", dict(counts))


def schools():
    access = index(rows(DATA / "espad-2024-cannabis-availability.csv"), lambda r: r["country"])
    tried = annual("espad-cannabis-lifetime-trend.csv")
    cohort = {k: (float(r["easy"]), float(tried[k, 2024]["lifetime"])) for k, r in access.items()
              if (k, 2024) in tried and k != "de"}  # Bavaria only in the trend file
    pairs = [(abs(a[1] - b[1]), i, j) for (i, a), (j, b) in combinations(cohort.items(), 2)
             if abs(a[0] - b[0]) <= 1]
    gap, i, j = max(pairs)
    print("F1 ", len(cohort), "samples,", len(pairs), "close pairs. Largest gap:",
          round(gap, 2), i, cohort[i], j, cohort[j])


def wastewater():
    totals = annual("euda-wastewater-cannabis.csv")
    sites = index((r for r in rows(DATA / "euda-wastewater-cannabis-cities.csv") if r["country"] == "es"),
                  lambda r: (r["site"], int(r["year"])))
    years = (2023, 2024)
    common = {k for k, _ in sites if all((k, y) in sites for y in years)}
    for year in years:
        total = totals["es", year]
        weights = {k: int(sites[k, years[0]]["population"]) for k in common}
        fixed = sum(w * float(sites[k, year]["thc_cooh"]) for k, w in weights.items()) / sum(weights.values())
        omitted = [r["city"] for (k, y), r in sites.items() if y == year and k not in common]
        print("G1  Spain", year, total["cities"], "sites:", total["thc_cooh"],
              len(common), "common sites:", round(fixed, 2), "omitted:", omitted)


if __name__ == "__main__":
    countries()
    sourcing()
    age_groups()
    affordability()
    schools()
    wastewater()
