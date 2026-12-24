"""Read section 5 of the Parole Board's annual reports to Parliament.

Run python3 scripts/extract-canada-suspensions.py [folder]. An optional local
folder contains the downloaded HTML reports named pbc2019 through pbc2025.
"""
import csv
from html import unescape
from pathlib import Path
import re
import sys
import urllib.request

BASE = ("https://www.canada.ca/en/parole-board/corporate/transparency/reporting-to-canadians/"
        "record-suspension-program/record-suspension-report-to-parliament-")
OUTPUT = Path(__file__).resolve().parents[1] / "datasets" / "canada-cannabis-suspensions.csv"


def report(year, folder):
    url = f"{BASE}{year}-{year + 1}.html"
    if folder:
        html = (folder / f"pbc{year}").read_text(encoding="utf-8")
    else:
        with urllib.request.urlopen(url, timeout=40) as response:
            html = response.read().decode("utf-8")

    heading = re.search(r'<h3\b[^>]*id="([^"]+)"[^>]*>[^\n]*containing only simple\s+possession of cannabis', html, re.I)
    if not heading:
        raise ValueError(f"Check section 5 in {url}")
    section = html[heading.end():].split("</table>")[0]
    cells = [" ".join(unescape(re.sub("<[^>]+>", "", s)).split())
             for s in re.findall(r"<t[dh]\b[^>]*>(.*?)</t[dh]>", section, re.S | re.I)]
    labels = [v.lower() for v in cells if not v.isdecimal()]
    numbers = [int(v) for v in cells if v.isdecimal()]
    # The 2025–26 report transposes the table. The order of labels is unchanged.
    expected = ["received", "accepted", "ordered", "discontinued"]
    split = ["ineligible/no jurisdiction", "incomplete"]
    if labels not in [expected + ["ineligible/incomplete"], expected + split] or len(numbers) != len(labels):
        raise ValueError(f"Review categories in {url}: {cells}")
    received, accepted, ordered, stopped, *other = numbers
    if not 0 <= ordered <= accepted <= received or stopped + sum(other) + accepted > received:
        raise ValueError(f"Review counts in {url}")
    return ["ca", year + 1, f"{year}–{str(year + 1)[2:]}", received, accepted, ordered,
            stopped, sum(other), *(other if len(other) == 2 else ["", ""]), url + "#" + heading[1]]


if __name__ == "__main__":
    folder = Path(sys.argv[1]) if len(sys.argv) > 1 else None
    data = [report(y, folder) for y in range(2019, 2026)]
    with OUTPUT.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, lineterminator="\n")
        writer.writerow(["country", "year", "fiscal_year", "received", "accepted", "ordered",
                         "discontinued", "ineligible_or_incomplete", "ineligible_or_no_jurisdiction",
                         "incomplete", "source"])
        writer.writerows(data)
