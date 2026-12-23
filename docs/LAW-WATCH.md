# The weekly law watch

Laws change while nobody is looking at the profile. Every Monday
`.github/workflows/law-watch.yml` runs `scripts/law-watch.mjs`, which reads news searches in some
twenty languages and editions and opens one issue, labelled `law-watch`, with:

- headlines that sound like a law, ruling or rule has **changed**, by country;
- proposals, debates and the rest, by country;
- headlines whose country it did not recognise;
- the ten profiles reviewed longest ago.

It changes no data. A week with nothing new opens no issue, and a story already in one of the last
four lists is left out.

```bash
node scripts/law-watch.mjs              # print the list for the last 7 days
node scripts/law-watch.mjs --days 21    # after a longer break
```

## Working through a list

1. `git status` first; leave files with someone else's changes alone.
2. Take "The law may have changed" first. For each headline, find the law, judgment or official page
   and read it. **A headline is a lead, not a source.** Never cite the news search itself.
3. Decide what it is:
   - **The law changed:** update the profile (text, statuses, penalty table, quick answers, score if
     freedom really changed) and add a history entry, as in `docs/DATA-MAINTENANCE.md`.
   - **A bill, a plan or a consultation:** a history entry only if it is a real step; the profile says
     "proposed", never "is".
   - **A raid, seizure, arrest or sentence:** the Cannabis Enforcement Tracker, not this repository.
   - **Nothing new, or not true:** tick it off.
4. For each section you compared with its source, set `checked:` to today (DATA-MAINTENANCE.md, "When
   a section was last checked").
5. Tick the headline in the issue. Close the issue when every line is ticked or moved to its own issue.

## Its limits

It reads headlines only, and only what the news search returns: a quiet decree in an official gazette
can be missed, and so can a country whose press is not covered. Profiles still need checking on their
own schedule, which is what the last part of the list is for. The Library of Congress Global Legal
Monitor blocks automated reading; look at it by hand now and then.

A new language or edition is one line in `FEEDS`. `scripts/law-watch.test.mjs` covers the sorting and
runs with `npm test`.
