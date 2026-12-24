"""Rebuild the all-drug tables from HRI's 2025 Global Overview with pdftotext -layout.

Usage: python3 scripts/extract-hri.py HRI-GO-Death-penalty-drugs-2025-FINAL.pdf
Source and table notes in docs/annual-report/driving-and-sentences.md.
"""
import csv
from hashlib import sha256
from pathlib import Path
import re
import subprocess
import sys

DATA = Path(__file__).resolve().parents[1] / "datasets"
DIGEST = "ffaa352b888bb180647202d00f1027d5fb62f7603609bc5942cbd3a3b63ef6ac"
# PDF page 8, legend in numbered order. Gaza is a subnational observation.
GROUPS = {
    "high": "cn id ir kw kp sa sg vn",
    "low": "bh bd eg iq la ly my pk lk sd th ae ye",
    "symbolic": "dz bn cu in jo mv mr mm om qa kr ss tw us",
    "insufficient": "gaza sy",
}
LABELS = """China|Indonesia|Iran|Kuwait|North Korea (DPRK)|Saudi Arabia|Singapore|Vietnam|
Bahrain|Bangladesh|Egypt|Iraq|Lao PDR|Libya|Malaysia|Pakistan|Sri Lanka|Sudan|Thailand|
United Arab Emirates|Yemen|Algeria|Brunei Darussalam|Cuba|India|Jordan|Maldives|Mauritania|
Myanmar|Oman|Qatar|South Korea|South Sudan|Taiwan|United States of America|State of Palestine (Gaza)|Syria"""
METRICS = ("executions", "sentences", "on_death_row")


def write(name, columns, rows):
    with (DATA / name).open("w", encoding="utf-8", newline="") as out:
        writer = csv.writer(out, lineterminator="\n")
        writer.writerow(columns)
        writer.writerows(rows)


def counts(page, label, category):
    # Printed pages 11–12. Drop percentage annotations, including the share
    # marked "(unknown)" next to a known minimum count. Pakistan has footnote 11.
    lines = [" ".join(s.split()) for s in page.splitlines()]
    label = "Pakistan11" if label == "Pakistan" else label
    line, = [s for s in lines if s.startswith(label + " ")]
    raw = re.sub(r"\([^)]*\)", " ", line[len(label):]).lower().split()
    if label == "Iran":
        # Both 1000+ values sit on the preceding line, above "(unknown)".
        prior = lines[lines.index(line) - 1].split()
        if prior != ["1000+", "1000+"]:
            raise ValueError("Check Iran's wrapped death row counts")
        raw.extend(prior)
    if category == "low":
        raw[:0] = ["omitted", "omitted"]  # no execution columns in this table
    if len(raw) != 6:
        raise ValueError(f"Check {label}: {raw}")
    result = []
    for value in raw:
        if value in ("unknown", "omitted"):
            result.append(("", value))
        elif re.fullmatch(r"[0-9]+\+?", value):
            result.append((int(value.rstrip("+")), "minimum" if value.endswith("+") else "reported"))
        else:
            raise ValueError(f"Check value {value} in {label}")
    return result


def extract(path):
    if sha256(path.read_bytes()).hexdigest() != DIGEST:
        raise ValueError("Different HRI edition or revision. Review the categories and tables first.")
    pages = subprocess.check_output(["pdftotext", "-layout", str(path), "-"], encoding="utf-8").split("\f")
    legend = " ".join(pages[7].split())
    labels = LABELS.replace("\n", "").split("|")
    scope, values = [], []
    for group, codes in GROUPS.items():
        for code in codes.split():
            label = labels[len(scope)]
            if f"{len(scope)+1}. {label.removesuffix(' America')}" not in legend:
                raise ValueError(f"Check the map legend for {code}")
            scope.append([code, label, 2025, group, "removed_2023" if code == "pk" else "retained"])
            if group not in ("high", "low"):
                continue
            cells = counts(pages[11 if group == "high" else 12], label, group)
            for i, year in enumerate((2025, 2024)):
                values.append([code, year, *(v for cell in cells[i::2] for v in cell)])
    if len(scope) != 37 or len(values) != 42:
        raise ValueError("Check table coverage")
    for year, total in ((2024, 615), (2025, 1212)):
        if sum(r[2] for r in values if r[1] == year and r[2] != "") != total:
            raise ValueError(f"Check the published execution minimum for {year}")
    if sum(r[4] for r in values if r[1] == 2025 and r[4] != "") != 331:
        raise ValueError("Check the 2025 sentence minimum")
    write("hri-drug-penalty-coverage.csv", ["country", "place", "year", "category", "law"], scope)
    fields = [name for metric in METRICS for name in (metric, metric + "_status")]
    write("hri-drug-penalty-counts.csv", ["country", "year", *fields], values)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    extract(Path(sys.argv[1]))
