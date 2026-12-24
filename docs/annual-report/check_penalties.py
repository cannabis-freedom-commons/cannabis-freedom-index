"""Reproduce the D1, D2 and D4 comparisons in penalties.md. Run from the repo root."""
from decimal import Decimal
import json
import subprocess

from check_leads import ROOT, annual


def profiles():
    # Keep manual legal screening separate from the profile consistency check.
    # PW has a text label instead of a numeric upper bound.
    source = """
    const fs = require('node:fs'), yaml = require('js-yaml');
    const result = {};
    for (const id of ['jm', 'bb', 'pw']) {
      const c = yaml.load(fs.readFileSync('countries/' + id + '.yaml', 'utf8'));
      const {currency, penalties} = c.segments.possession;
      result[id] = {currency, score:c.scores.possession, ...penalties[0]};
    }
    console.log(JSON.stringify(result));
    """
    return json.loads(subprocess.check_output(["node", "-e", source], cwd=ROOT, text=True))


def pct(a, b):
    return round(float(100 * (b / a - 1)), 2)


def notices():
    cases = profiles()
    fines = annual("possession-fine-hours.csv")
    cpi = annual("wb-consumer-prices.csv")
    prices = annual("euda-cannabis-prices.csv")
    years = (2024, 2025, 2026)
    if set(fines) != {(k, y) for k in cases for y in years}:
        raise ValueError("Recheck countries and periods")
    results, latest = {}, {}
    for k, profile in cases.items():
        limit = profile.get("upto")
        if k == "pw" and profile.get("label") == "Two ounces or less":
            limit = "2 oz"
        hours, amounts, real = {}, {}, {}
        for y in years:
            row = fines[k, y]
            if (row["date"] != f"{y}-12-01" or row["currency"] != profile["currency"]
                    or row["threshold"] != limit or row["payment_days"] != "30"
                    or not all(row[s].startswith("https://") for s in ("fine_source", "wage_source"))):
                raise ValueError(f"Check source, date and conditions for {k} in {y}")
            amount, wage, period = (Decimal(row[f]) for f in ("fine", "wage", "wage_hours"))
            if min(amount, wage, period) <= 0:
                raise ValueError(f"Check amounts for {k} in {y}")
            amounts[y] = amount
            hours[y] = amount * period / wage
            if round(hours[y], 2) != Decimal(row["hours"]):
                raise ValueError(f"Recalculate hours for {k} in {y}")
            if y in (2024, 2025):
                real[y] = amount / Decimal(cpi[k, y]["cpi"])
        if profile["fine"] != amounts[2026] or profile["treatment"] != "civil":
            raise ValueError(f"Review latest notice against {k} profile")
        latest[k] = hours[2026]
        results[k] = {
            "possession_score": profile["score"],
            "hours": {y: round(float(h), 2) for y, h in hours.items()},
            "minutes_2026": round(hours[2026] * 60),
            "hours_change_pct_2024_26": pct(hours[2024], hours[2026]),
            "hours_change_pct_2024_25": pct(hours[2024], hours[2025]),
            "real_fine_change_pct_2024_25": pct(real[2024], real[2025]),
        }
    results["hours_relative_to_jamaica"] = {k: round(float(v / latest["jm"]), 2) for k, v in latest.items()}
    results["matched_herb_prices"] = [key for key in fines if prices.get(key, {}).get("herb_eur")]
    return results


def records():
    table = annual("canada-cannabis-suspensions.csv")
    report = {}
    for year in range(2020, 2027):
        row = table["ca", year]
        received, accepted, ordered = (int(row[k]) for k in ("received", "accepted", "ordered"))
        if not (0 <= ordered <= accepted <= received and row["fiscal_year"] == f"{year-1}–{year%100:02d}"):
            raise ValueError(f"Check section 5 of report ending {year}")
        report[row["fiscal_year"]] = {"received": received, "accepted": accepted, "ordered": ordered}
    # Prior applications explicitly excluded by the last two reports' section 5 notes.
    for year, earlier in (("2024–25", 3), ("2025–26", 2)):
        report[year]["orders_including_previous_applications"] = report[year]["ordered"] + earlier
    return {"reports": report, "received_change_pct": pct(report["2023–24"]["received"], report["2025–26"]["received"])}


if __name__ == "__main__":
    print(json.dumps({"notices": notices(), "canada": records()}, indent=2, ensure_ascii=False))
