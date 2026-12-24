"""Reproduce the D5/D6 case lists and checks. Pass the built data directory as argument."""

from collections import Counter
from datetime import date
from hashlib import sha256
import json
import subprocess

from check_access import ROUTES
from check_leads import DATA, EXPORT, ROOT, annual, index, rows


def driving(ranked):
    sample = {k: r for k, r in ranked.items() if r["recreational"] == "Legal"}
    if sample.keys() != ROUTES.keys():
        raise ValueError("Review the B3 routes for the new sample")
    selected = {k for k, r in sample.items() if r["driving"] in ("limit", "zero")}
    rules = index(rows(DATA / "thc-driving-rules.csv"), lambda r: r["country"].upper())
    if rules.keys() != selected:
        raise ValueError(f"Check laws for {selected ^ rules.keys()}")
    for k, r in rules.items():
        numeric = sample[k]["driving"] == "limit"
        if numeric:
            valid = (r["comparison"] in ("ge", "gt") and r["specimen"] in ("blood", "serum")
                     and float(r["threshold_ng_ml"]) > 0)
        else:
            valid = r["comparison"] == "detected" and not r["threshold_ng_ml"]
        if not valid or r["year"] != "2026":
            raise ValueError(f"Check rule for {k}")
    events = index(rows(EXPORT / "history.csv"), lambda r: r["id"])
    gaps = {}
    for k, reform, traffic in [
        ("DE", "germany-cannabis-act-2024", "germany-driving-limit-2024"),
        ("MT", "malta-legalisation-2021", "malta-drug-driving-law-2026"),
    ]:
        pair = [events[reform], events[traffic]]
        if any(r["country"] != k or r["date_estimated"] != "false" for r in pair):
            raise ValueError(f"Recheck dates for {k}")
        start, end = [date.fromisoformat(r["date"]) for r in pair]
        gaps[k] = [str(start), str(end), (end - start).days]
    return {
        "ranked": len(ranked),
        "trigger": Counter(r["driving"] or "missing" for r in ranked.values()),
        "legal": {k: [r["driving"], r["possession"], r["medical"], ROUTES[k]] for k, r in sample.items()},
        "selected": sorted(selected),
        "organised_source": sorted(k for k in sample if ROUTES[k]),
        "other_legal": sorted(sample.keys() - selected),
        "medical_labels_selected": Counter(sample[k]["medical"] for k in selected),
        "medical_labels_other": Counter(sample[k]["medical"] for k in sample.keys() - selected),
        "specimens": Counter(r["specimen"] for r in rules.values()),
        "two_ng_ml": {k: [r["comparison"], r["specimen"]] for k, r in rules.items() if r["threshold_ng_ml"] == "2"},
        "reform_and_traffic_dates": gaps,
    }


def sections():
    js = """
    const fs = require('node:fs'), yaml = require('js-yaml');
    const result = {};
    for (const name of fs.readdirSync('countries')) {
      const file = 'countries/' + name + (name.endsWith('.yaml') ? '' : '/index.yaml');
      if (!fs.existsSync(file)) continue;
      const c = yaml.load(fs.readFileSync(file, 'utf8'));
      if (!c.context?.death_penalty) continue;
      result[name.split('.')[0].toUpperCase()] = ['possession', 'cultivation', 'sharing']
        .filter(s => c.segments[s]?.penalties?.some(r => r.death));
    }
    console.log(JSON.stringify(result));
    """
    return json.loads(subprocess.check_output(["node", "-e", js], cwd=ROOT, text=True))


def sentences(ranked):
    scope = index(rows(DATA / "hri-drug-penalty-coverage.csv"), lambda r: r["country"].upper())
    counts = annual("hri-drug-penalty-counts.csv")
    detailed = {k.lower() for k, r in scope.items() if r["category"] in ("high", "low")}
    if set(counts) != {(k, y) for k in detailed for y in (2024, 2025)}:
        raise ValueError("Review coverage of the two HRI count tables")
    # Keep subnational coverage out of the national comparison.
    if scope.keys() - ranked.keys() != {"GAZA"}:
        raise ValueError("Check unmatched HRI geographies")
    retained = {k for k, r in scope.items() if r["law"] == "retained" and k in ranked}
    flags = {k for k, r in ranked.items() if r["recreational"] == "Death penalty"}
    profiles = {k: v for k, v in sections().items() if k in ranked}
    annual_results = {}
    for year in (2024, 2025):
        annual_results[year] = {}
        for metric in ("executions", "sentences", "on_death_row"):
            states, values = Counter(), {}
            for k in sorted(detailed):
                r = counts[k, year]
                status = r[metric + "_status"]
                states[status] += 1
                if status in ("minimum", "reported"):
                    values[k] = int(r[metric])
                elif status not in ("unknown", "omitted") or r[metric]:
                    raise ValueError(f"Review {year} {metric} in {k}")
            annual_results[year][metric] = {"states": states, "sum_of_printed_counts": sum(values.values()),
                                             "positive": [k for k, v in values.items() if v > 0]}
    evidence = rows(DATA / "drug-penalty-cannabis-evidence.csv")
    for r in evidence:
        field = "sentences" if r["measure"] == "death_sentences" else "executions"
        if r["drug_total"] != counts[r["country"], int(r["year"])][field]:
            raise ValueError("Check cannabis subset denominator")
    tracker = json.loads((ROOT / "src/data/tracker.json").read_text())
    return {
        "sections": len(profiles), "label": len(flags), "section_without_label": sorted(profiles.keys() - flags),
        "death_marked_in_any_possession_tier": sorted(k for k, v in profiles.items() if "possession" in v),
        "hri_categories": Counter(r["category"] for r in scope.values()),
        "retained_national": len(retained), "both": sorted(flags & retained),
        "only_index_label": sorted(flags - retained), "only_hri_retained": sorted(retained - flags),
        "reported_counts": annual_results,
        "cannabis_observations": [{k: v for k, v in r.items() if k not in ("locator", "source")} for r in evidence],
        "tracker_snapshot": tracker["synced"],
        "sg_execution_reports": [r["id"] for r in tracker["reports"] if r["country"] == "sg" and r["type"] == "execution"],
    }


if __name__ == "__main__":
    countries = index((r for r in rows(EXPORT / "scores.csv") if r["rank"]), lambda r: r["id"])
    files = [EXPORT / "scores.csv", EXPORT / "history.csv", ROOT / "src/data/tracker.json",
             DATA / "thc-driving-rules.csv", DATA / "hri-drug-penalty-coverage.csv",
             DATA / "hri-drug-penalty-counts.csv", DATA / "drug-penalty-cannabis-evidence.csv"]
    print(json.dumps({"D5": driving(countries), "D6": sentences(countries),
                      "sha256": {p.name: sha256(p.read_bytes()).hexdigest() for p in files}},
                     ensure_ascii=False, indent=2, sort_keys=True))
