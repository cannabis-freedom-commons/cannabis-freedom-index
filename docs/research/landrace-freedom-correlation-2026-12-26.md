# Freedom scores and landrace loss (issue 119), 26 December 2026

**Question:** do countries with stricter cannabis law lose more of their local cannabis plants?
**Answer:** the data on [Landrace.wiki](https://landrace.wiki/) cannot show it either way. No result goes
on the site.

Read through the wiki's query API on 26 December 2026, matched to the index's six segment scores
added together.

| Status field | Records | Values | Countries with 5 or more known |
|---|---|---|---|
| `Has cultivation status` | 858 | Unknown 469, Active 357, Inactive 22, Eradicated 10 | 5 |
| `Has growing status` | 431 | Active 378, Historical 44, No longer grown 9 | 19 |

- **No "Threatened" value** is used in either field, and `Has conservation status` is empty, so the share
  the issue asks for cannot be worked out.
- **All 10 "Eradicated" records are in Cambodia.** One country cannot give a correlation.
- **The records follow the fieldwork, not the plants.** India has 252 of the 389 known cultivation
  statuses.
- **The two fields disagree.** Thailand has 20 of 97 inactive in one and 2 of 30 lost in the other.
- **Trying it anyway:** with "Historical" and "No longer grown" counted as lost, the rank correlation
  between score and share lost is +0.11 across 18 countries with 5 or more records, and −0.41 across the
  6 with 20 or more. The sign changes with the cut-off, and neither sample is large enough to mean
  anything. Turkey has records but did not match a profile by name and is left out.
- **A better test** would need the same places surveyed twice, before and after a ban or an eradication
  campaign.

## Issue 120

The "Genetics and heritage" section carries what the issue asked for: local plants, their names, who
keeps them and what bans did. Thailand, one of its two examples, was missing and now has one, from two
papers read in full text. A count of wiki records is not shown: it measures how much has been recorded
there, not how much a country has.

Not read: the 'Hang Kra Rog Phu Phan' genome paper (Biodiversitas 2025) and the northern Thai hemp study,
both behind bot checks.
