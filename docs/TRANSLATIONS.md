# The essentials in other languages

`/es/`, `/fr/`, `/pt/` and `/de/` hold one page per translated country with its score, summary, quick
answers and the penalties for possession and growing. Everything else stays in English, and each page
links to the full profile.

- **What a profile says** is translated in `translations/<country id>.yaml`: a list of
  `{ en, es, fr, pt, de }` with the English text exactly as in the profile (line breaks do not matter).
  It covers the `summary`, the country's own `answers` (labels too) and the `label` of each penalty step
  of possession and cultivation. A step with a `group` or further amounts (`also`) is one text,
  `group: label; also`, with the same colon and semicolons in every language.
- **The fixed words** (questions, general answers, statuses, amounts, prison terms) are in
  `src/lib/i18n.js`. When a general answer in `src/lib/answers.js` changes, change it there as well.
- **A changed English text loses its translation.** The page then shows the English line, marked as
  such, never the outdated translation. `node scripts/data-status.cjs translations` lists these lines;
  put the new English in `en`, translate it again and remove the old entry.
- **Adding a country:** create its file; the pages, language links, sitemap and list follow by themselves.
  All four languages are needed.
- Translate the meaning in plain words (`docs/WRITING.md`), keep every figure and every limit
  ("can", "usually", "up to"), and never make a rule sound milder or stricter than the English.
- The translations are made with AI and say so on every page. When a native speaker corrects one, take
  the correction; the note stays until someone has read all pages of a language.

`scripts/translations.test.mjs` checks that nothing is missing and that every figure matches the English.
