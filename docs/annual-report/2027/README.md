# The State of Cannabis Freedom 2027: working version

This folder holds the report from version 0.2 on. The site's page `/report/2027/` shows this version: its figures, cover, PDF and version number come from here, but its sentences are written in `src/pages/report/2027/index.astro` and have to be changed with the text. `../draft/` is version 0.1.

What changed in each version, what is still open and which review advice was declined: [VERSIONS.md](VERSIONS.md).

## Change it and look at it

From the repository root:

    node docs/annual-report/2027/report.mjs        # new figures from the site's data, then the PDF (about 15 seconds)
    node docs/annual-report/2027/report.mjs pdf    # only the PDF, after a change to the text or design

## Versions

`version.json` holds the number that is printed on the cover and in the footer. To finish a version and start the next:

1. Write what changed under `## <version> · <date>` in `VERSIONS.md`, with the to-dos and reasons. Put what matters to a reader (corrected figures, new and removed findings) at the top of `history.json`: it is printed on the last page of the PDF and on the web page.
2. `node docs/annual-report/2027/report.mjs save` freezes it in `versions/<version>/`: the PDF, its text, the figures, the two data files they came from and the commit. A saved version is never overwritten.
3. Raise the number in `version.json`.

`node docs/annual-report/2027/report.mjs diff 0.1` lists the figures that changed since a saved version and compares the text. `diff 0.1 0.2` compares two saved ones.

To release: set the version to `1.0` and `"final": true` (the word "draft" disappears, the version number stays), work through the release list in `VERSIONS.md`, and save. A correction after release becomes 1.1.

## Files

- `main.typ` lists the chapters, `theme.typ` holds the design and the page types, `chapters/` the text.
- `sheet("id", label, title, lead: …, sources: …)[…]` makes one page. The id is used for links and page numbers: `see("id")[words]`, `page-of("id")`. Pages 2 to 35 are planned as spreads, an even page and the odd one beside it, so a page that runs over shifts everything after it. The report has 40 pages.
- `ev("<history entry id>")[words]` links to a history entry and adds its sources to the sources pages.
- `data/legal-12.json` (rules in the legal countries) and `data/executions-2026.json` are kept by hand. `data/report.json` and `data/world.svg` are generated.
- `build-data.mjs` stops when a claim in the text no longer matches the data. It also runs `../check_one_gram.mjs` and `../check_weights.mjs`. Some chapters have an `assert` of their own.
- The fonts are in `../draft/fonts/`.
- `reviews/` keeps the outside reviews a version answered.
