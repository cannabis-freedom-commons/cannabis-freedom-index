"""Rebuild Uruguay's two annual snapshots and companion tables from the IRCCA PDFs.

Run python3 scripts/extract-ircca.py report-2024.pdf report-2025.pdf with Poppler's
pdftotext installed. See docs/annual-report/access.md for the two URLs and hashes.
"""
import csv
from pathlib import Path
import re
import subprocess
import sys

DATA = Path(__file__).resolve().parents[1] / "datasets"
MONTHS = "ene feb mar abr may jun jul ago set oct nov dic".split()
COLUMNS = ["adults_2023", "pharmacy_registered", "home_growers", "clubs", "club_members",
           "registered", "registered_per_1000", "pharmacies"]


def write(name, columns, records):
    with (DATA / f"ircca-uruguay-{name}.csv").open("w", encoding="utf-8", newline="") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerow(["country", "year", *columns])
        writer.writerows(records)


def departments(text):
    table = text.split("Tabla 2. Personas")[1].split("*Según")[0]
    # The 2025 PDF splits this name and places its total on the first line.
    table = re.sub(r"Treinta y\s+(\d+)\s+Tres\s+((?:\d+\s+){5})", r"Treinta y Tres \2\1 ", table)
    result = {}
    for line in table.splitlines():
        match = re.fullmatch(r"\s*([^0-9]+?)\s+([0-9][0-9., ]*)", line)
        if not match:
            continue
        name = match[1].strip()
        values = match[2].replace(".", "").replace(",", ".").split()
        if name in result or not 6 <= len(values) <= 8:
            raise ValueError(f"Check department row {line}")
        values += [""] * (8 - len(values))
        if sum(int(values[i]) for i in [1, 2, 4]) != int(values[5]):
            raise ValueError(f"Registration categories disagree for {name}")
        result[name] = values
    total = result.pop("TOTAL")
    if len(result) != 20 or "sin dato" not in result:
        raise ValueError("Expected 19 departments plus unknown residence")
    for i in (0, 1, 2, 3, 4, 5, 7):
        if sum(int(row[i] or 0) for row in result.values()) != int(total[i]):
            raise ValueError(f"Check national total for {COLUMNS[i]}")
    return result, total


def extract(paths):
    annual, places, monthly = [], [], {}
    for year, path in zip((2024, 2025), paths):
        text = subprocess.check_output(["pdftotext", "-layout", path, "-"], encoding="utf-8")
        rows, total = departments(text)
        places.extend(["uy", year, name, *row] for name, row in rows.items())
        buyers = re.search(fr"En el año {year} fueron ([0-9.]+) los adquirentes", text)
        sales = re.search(r"año se efectuaron ([0-9.]+) transacciones, que implicaron la comercialización de ([0-9.]+) gramos", text)
        buyers, packs, grams = (int(x.replace(".", "")) for x in (buyers[1], sales[1], sales[2]))
        if packs * 5 != grams:
            raise ValueError("Check annual pack count and mass")
        annual.append(["uy", year, *total[1:6], total[7], buyers, packs, grams])

        table = text.split("Cantidad de adquirentes que compraron por lo menos una vez y Estimación del")[1].split("Base:")[0]
        seen = set()
        for line in table.splitlines():
            m = re.fullmatch(r"\s*(\w+)[ -](?:20)?(2\d)\s+(\d+,?\d*)\s+(\d+)\s*", line)
            if not m:
                continue
            key = (2000 + int(m[2]), MONTHS.index(m[1].lower()[:3]) + 1)
            row = [int(m[4]), float(m[3].replace(",", "."))]
            if key in seen or monthly.get(key, row) != row:
                raise ValueError(f"Check overlapping months for {key}")
            seen.add(key)
            monthly[key] = row
        if seen != {(y, m) for y in (year - 1, year) for m in range(1, 13)}:
            raise ValueError(f"Check monthly coverage for {year}")
        current = [monthly[year, m] for m in range(1, 13)]
        # The published monthly means are rounded to tenths of a gram.
        estimated = sum(count * mean for count, mean in current)
        if abs(estimated - grams) > sum(count for count, _ in current) * 0.05:
            raise ValueError(f"Monthly estimates inconsistent with annual sales for {year}")

    write("access", [*COLUMNS[1:6], "pharmacies", "buyers", "transactions", "grams_sold"], annual)
    write("departments", ["department", *COLUMNS], places)
    write("monthly", ["month", "buyers", "mean_grams_per_buyer"],
          [["uy", *k, *row] for k, row in sorted(monthly.items())])


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    extract(sys.argv[1:])
