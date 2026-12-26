# The State of Cannabis Freedom 2027: Typst draft

- `main.typ` puts the report together, `theme.typ` holds the design, `chapters/` the text.
- `data/legal-12.json` (rules in the legal countries) and `data/executions-2026.json` are kept by hand. `data/report.json` is generated; don't edit it.

Update the figures and make the PDF, from the repository root:

    node scripts/build-pages.mjs data/scores.csv data/panel.csv data/history.csv
    node docs/annual-report/draft/build-data.mjs
    cd docs/annual-report/draft
    typst compile --root . --font-path fonts --ignore-system-fonts main.typ state-of-cannabis-freedom-2027.pdf
    typst compile --root . --font-path fonts --ignore-system-fonts --pages 1 --ppi 160 main.typ cover.png

This is version 0.1. The site's page `/report/2027/` shows the newer version in `../2027/`. `version.json` holds the version number printed on the page and in the PDF.

`build-data.mjs` stops when the list of legal countries, a carrying limit, a linked history entry or one of the claims it
checks no longer matches the data. It also draws the map. `ev("<entry id>")[words]` in a chapter links to that history
entry and adds its sources to the sources pages.
It also runs `../check_one_gram.mjs` (what one gram can bring in each country, with the hand-read cases and their laws) and `../check_weights.mjs`, which tests the findings and the ranking under other weights; `chapters/trust.typ` shows the result. `chapters/countries.typ` prints the table of every ranked country from the same data.
After 31 December, rerun it, reread the text against the new figures and change the date in `main.typ` and `chapters/cover.typ`.
Search once more for executions in the last days of the year and change the search date in `chapters/4-prohibition.typ`, `chapters/executions.typ` and the web page.
Keep a copy of the data the final edition was made from (the three CSV files and `report.json`), because later finds change past scores.

Fonts: Instrument Serif and Inter, SIL Open Font License, unpacked by `fonts/make-fonts.mjs` from the site's own copies.
`IntEx`, `IntGr` and `Instrument SerEx` are their extra letters (accented and Greek), used as fallbacks in `theme.typ`.
