"""Recount CFI exports and, optionally, three downloaded timeline pages or files."""

import csv
import hashlib
import re
import sys
from collections import Counter
from pathlib import Path


def read_export(folder, name, *keys):
    path = folder / (name + ".csv")
    print(path.name, hashlib.sha256(path.read_bytes()).hexdigest())
    with path.open(encoding="utf-8-sig", newline="") as stream:
        rows = list(csv.DictReader(stream))
    ids = {tuple(row[key] for key in keys) for row in rows}
    if not rows or len(ids) != len(rows) or any(not all(key) for key in ids):
        raise ValueError(f"Check empty data, blank or duplicate {keys} in {path}")
    return rows


def report(folder):
    scores = read_export(folder, "scores", "id")
    history = read_export(folder, "history", "id")
    panel = read_export(folder, "panel", "id", "year")
    places = {r["id"] for r in scores}
    years = [int(r["year"]) for r in panel]
    if ({r["id"] for r in panel} != places
            or len(panel) != len(places) * (max(years) - min(years) + 1)):
        raise ValueError("Check missing places or years in the annual panel")
    if {r["country"] for r in history if r["country"]} - places:
        raise ValueError("History contains a place missing from scores")
    if {r["date_estimated"] for r in history} - {"true", "false"}:
        raise ValueError("Unknown date_estimated flag")
    dated = [r for r in history if r["date_estimated"] == "false"]
    if not dated or any(not r["date"] for r in dated):
        raise ValueError("Check dated history")
    print("Profiles", len(places), "ranked", sum(bool(r["rank"]) for r in scores))
    print("Place-years", min(years), max(years), len(panel), Counter(r["basis"] for r in panel))
    print("History", len(history), "estimated", len(history) - len(dated), "dated", len(dated))
    print("Dated entries by category", Counter(r["category"] for r in dated))
    print("Dated entries by confidence", Counter(r["confidence"] for r in dated))
    print("With source title", sum(bool(r["sources"].strip(" |")) for r in dated))
    print("With archived link", sum(bool(r["source_archive_urls"].strip(" |")) for r in dated))
    print("International without country", sum(not r["country"] for r in dated))
    print("With subunit", sum(bool(r["subunit"]) for r in dated))
    print("Distinct place, subunit, date and title combinations",
          len({(r["country"], r["subunit"], r["date"], r["title"]) for r in dated}))
    # These are sensitivity checks. Several entries can describe one reform.
    narrower = [r for r in dated if r["category"] not in {"culture", "debate", "enforcement"}]
    for label, rows in [
        ("Dated", dated),
        ("Excluding culture, debate and enforcement", narrower),
        ("Also excluding ratifications", [r for r in narrower if "ratification" not in r["tags"].split(" | ")]),
        ("Five categories", [r for r in dated if r["category"] in {"ban", "tightening", "easing", "legalisation", "other"}]),
        ("With before and after scores", [r for r in dated if r["score_before"] and r["score_after"]]),
    ]:
        print(label, len(rows), "entries in", len({r["country"] for r in rows if r["country"]}), "places")


def timelines(folder):
    """Use the December markup. Stop if a source changes shape."""
    wiki = (folder / "Timeline_of_cannabis_law").read_text(encoding="utf-8")
    sections = re.split(r'<h2 id="([^"]+)"', wiki)
    if sections[1:12:2] != ["1300s", "1700s", "1800s", "1900s", "2000s", "See_also"]:
        raise ValueError("Check Wikipedia headings before counting")
    bullets = [len(re.findall(r"<li\b", section)) for section in sections[2:12:2]]
    with (folder / "tni.csv").open(encoding="utf-8-sig", newline="") as stream:
        dates = sum(bool(r["Start Date"].strip()) for r in csv.DictReader(stream))
    html = (folder / "cannabis-history-atlas").read_text(encoding="utf-8")
    countries, events = html.split("window.ATLAS_EVENTS=")
    countries = countries.split("window.ATLAS_COUNTRIES=")[1]
    events = events.split("];")[0]
    pins = events.count("{y:")
    if not all(bullets) or not dates or not pins or pins != events.count(",yl:"):
        raise ValueError("Check the source markup before reporting totals")
    print("Wikipedia", bullets, sum(bullets))
    print("TNI dated rows", dates)
    print("PatientsCann pins", pins, "law", events.count("t:'law'"))
    print("Country histories", countries.count("{h:"), "points", len(re.findall(r"\[-?\d+,", countries)))


if __name__ == "__main__":
    report(Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[2] / ".cache/page-review/data")
    if len(sys.argv) > 2:
        timelines(Path(sys.argv[2]))
