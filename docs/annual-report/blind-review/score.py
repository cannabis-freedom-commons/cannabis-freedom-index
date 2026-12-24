"""Recalculate the two readings of the 24 December comparison. No network required."""

import csv
from pathlib import Path

sites = ["cfi", "ganja", "qvapedia", "habit", "wiki"]
with Path(__file__).with_name("answers.csv").open(encoding="utf-8", newline="") as stream:
    rows = list(csv.DictReader(stream))

if len(rows) != 40 or len({(r["id"], r["round"]) for r in rows}) != 40:
    raise ValueError("Expected 30 basic and 10 additional observations with unique keys")


def expand(row, label):
    value = row[label]
    if row["round"] == "M" and (value.isdigit() or value == "?"):
        return [value]
    if row["round"] == "PGR" and len(value) == 3 and value[0] in "ACN?" and set(value[1:]) <= set("YN?"):
        return list(value)
    raise ValueError((row["id"], label, value))


def count(items):
    return [sum(x == y for x, y in items), sum(y != "?" and x != y for x, y in items),
            sum(y == "?" for x, y in items)]


for prefix in ["", "review_"]:
    checks = []
    for row in rows:
        key = expand(row, "key")
        answers = [expand(row, prefix + s) for s in sites]
        for j, k in enumerate(key):
            if k != "?":
                checks.append((row["id"], row["round"][j], k, [a[j] for a in answers]))
    print(prefix or "masked", "correct/wrong/unresolved", *sites)
    for group in ["P", "G", "R", "PGR", "M", "PGRM"]:
        sample = [(k, a) for _, q, k, a in checks if q in group]
        print(group, len(sample), *["/".join(map(str, count([(k, a[i]) for k, a in sample])))
                                    for i in range(len(sites))])
    for n in [5, 4]:
        common = [(k, a) for _, _, k, a in checks if "?" not in a[:n]]
        print("Shared by", n, len(common), "correct", *[sum(a[i] == k for k, a in common) for i in range(n)])
    for i, site in enumerate(sites):
        pairs = [(k, a) for _, _, k, a in checks if a[i] != "?" and a[0] != "?"]
        print("CFI vs", site, len(pairs), "correct", sum(k == a[0] for k, a in pairs),
              sum(k == a[i] for k, a in pairs))
        print("Disagreements with key", site, [(place, q) for place, q, k, a in checks if a[i] not in [k, "?"]])
