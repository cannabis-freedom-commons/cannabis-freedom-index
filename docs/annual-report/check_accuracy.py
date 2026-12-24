"""Recount the published judgments. Run with Python 3, no network or dependencies."""

import csv
from datetime import date
from pathlib import Path

with Path(__file__).with_name("accuracy.csv").open(encoding="utf-8", newline="") as stream:
    rows = list(csv.DictReader(stream))

if len(rows) != 14 or len({r["id"] for r in rows}) != len(rows):
    raise ValueError("Expected 14 distinct places")

sites = ["cfi", "ganja_global", "wikipedia"]


def fields(answer):
    possession, plants, when = answer.split()
    if possession not in {"N", "A", "C", "X", "?"} or not (plants.isdigit() or plants == "?"):
        raise ValueError(answer)
    if len(when) == 10:
        date.fromisoformat(when)
    elif when != "?" and not (when.isdigit() and len(when) == 4):
        raise ValueError(when)
    return possession, plants, when[:4], when if len(when) == 10 else "?"


checks = []
for row in rows:
    for i, key in enumerate(fields(row["official"])):
        answers = [fields(row[s])[i] for s in sites]
        if key == "?" or any((a == "X") != (key == "X") for a in answers):
            raise ValueError(row)
        if key != "X":
            checks.append((row["id"], i, key, answers))

print("Each cell shows correct / wrong / missing")
print("Sample", *sites, sep=" | ")
core = [q for q in checks if q[1] < 3]
groups = [(name, [q for q in checks if q[1] == i])
          for i, name in enumerate(["Possession", "Plants", "Year", "Exact date (extra)"])]
groups += [("Main test", core), ("All answered", [q for q in core if "?" not in q[3]]),
           ("Replacing year with day", [q for q in checks if q[1] != 2])]
for name, group in groups:
    counts = []
    for j in range(len(sites)):
        correct = sum(a[j] == key for _, _, key, a in group)
        missing = sum(a[j] == "?" for _, _, _, a in group)
        counts.append(f"{correct}/{len(group) - correct - missing}/{missing}")
    print(name, *counts, sep=" | ")
