# How the Cannabis Freedom Index compares

**23 December 2026 · Research for The State of Cannabis Freedom 2027**

[Accuracy results and primary sources](accuracy.md) · [Test design](accuracy-method.md) · [Answer sheet](accuracy.csv) · [Blind follow-up across 30 jurisdictions](blind-review/README.md)

The [expanded directory](law-resources.md) adds 12 resources on 25 December. The sample and counts below preserve the original comparison.

**Neither “world's largest” nor “most reliable” is established.** We reviewed 22 other
resources. The Cannabis Freedom Index (CFI) had the largest count among the four
international timelines we could count directly, including our own. Several other projects
publish no comparable total. A count of distinct laws would require a different study.

In a [separate comparison of three references](accuracy.md), CFI answered 39 of 41
questions, English Wikipedia 34 and ganja.global 30. All three answered the same 25
questions correctly. A further check found the same incorrect day in CFI and Wikipedia.
We [corrected our entry](https://github.com/cannabis-freedom-commons/cannabis-freedom-index/commit/4b6da12cd6dc1faece24c728aff81aaf28c42882)
and kept the original result in the comparison. The clearest difference in this sample
was how much each reference answered.

## Suggested wording for the annual report and site

> The Cannabis Freedom Index covers cannabis law in 227 countries and territories.
> Its searchable history includes more than 4,000 dated entries, each with a source.
> Anyone can download and reuse the scores and history with attribution.

For a short description, **“An open database of cannabis law and history across 227
countries and territories.”** Link to the [data and licence](https://cannabisfreedom.fyi/data/)
and [history](https://cannabisfreedom.fyi/history/). For a comparison, use
“Of the four international cannabis timelines we counted in December 2026, the Cannabis
Freedom Index had the most entries.” Keep the four names and units with this sentence.
Avoid turning an internal review into an independent endorsement.

## What counts as largest?

We first looked for collections covering both cannabis law today and dated legal events.
We also looked for counterexamples in local law, regulatory databases, broader drug
repositories and legislative archives. We kept national and regional collections in the
review because “world's largest” would include them.

- **Open** means the data can be obtained in bulk and used, changed and shared, including
  commercially, under an open licence or public-domain terms. This follows the
  [Open Definition](https://opendefinition.org/od/2.1/en/). We also checked references
  free to read. A missing licence or count stays unknown.
- **Size** depends on the unit. We compared geographic reach, dated entries and annual
  observations separately. A database of individual statutes would need a count of
  distinct legal instruments. A source link, translation or article about the same
  event earns no extra entry.
- **Reliability** requires checking answers against evidence. A review mark, citation
  count or archived copy alone cannot show accuracy. See the [pilot](accuracy.md).

## Four international timelines we could measure

| Resource | Count on 23 December | What we counted | Access and limits |
|---|---:|---|---|
| [CFI](https://cannabisfreedom.fyi/history/) | 4,130 | Dated history entries, including culture, debate and enforcement | CSV and JSON under CC BY 4.0. Separate from 51 assumed dates. |
| [English Wikipedia](https://en.wikipedia.org/w/index.php?oldid=1387493009) | 130 | List items in the five century sections of the cannabis law timeline | Reusable text under CC BY-SA. A bullet may describe several events. Excludes individual country articles. |
| [Transnational Institute and Global Drug Policy Observatory](https://cannabishistory.tni.org/) | 83 | Dated records in the full [timeline spreadsheet](https://docs.google.com/spreadsheets/d/1v7tdDJzw2CJ5rHMhkVYdz4ywX0O8R_aF3lcGfO0JDLg/pub?output=csv), excluding one title row | Focus on prohibition and UN conventions. Bulk sheet visible, reuse terms unconfirmed. |
| [PatientsCann UK](https://patientscann.org.uk/cannabis-history-atlas/) | 55 | Timeline pins, of which 24 carry the law tag | The map also embeds 66 status points in 42 country histories. These overlap conceptually with the pins. Reuse terms unconfirmed. |

These figures compare the size of the named timelines. They say little about the number
of distinct laws, the total contents of Wikipedia or the completeness of any country.

### How the CFI total changes with the definition

We used [the public build](https://github.com/cannabis-freedom-commons/cannabis-freedom-index/tree/68e0bd38e646716e639a0d41dfd9be0cbbeb55aa)
identified on the [download page](https://cannabisfreedom.fyi/data/) on 23 December.
The working files and later releases differ. This is an interim snapshot before year-end.

| Selection | Entries | Countries and territories represented |
|---|---:|---:|
| All history rows with an unestimated date | 4,130 | 220 |
| Exclude culture, debate and enforcement categories | 3,138 | 220 |
| Further exclude treaty ratifications | 2,638 | 220 |
| Independently restrict to bans, tightening, easing, legalisation and other law | 1,964 | 220 |
| Independently require before and after score fields | 560 | 186 |

The first row includes 49 international entries without a country and 114 entries with a
subdivision. We found 4,130 unique IDs and as many distinct combinations of country,
subdivision, date and title. A law can still appear at several stages or in several places.
Even the five-category selection includes enforcement actions. None of these filters
counts unique laws. All 4,130 entries list a source and carry CFI's checked flag.
3,690 have at least one recorded archive link. The [review rule](../DATA-MAINTENANCE.md)
asks whether the event and date were compared with a source someone read.

The [profiles](https://cannabisfreedom.fyi/about/) cover 196 ranked countries and 31
other places, plus 72 separately scored subdivisions. The annual series covers 1900–2026
and has 28,829 place-years. Of these, 20,933 follow dated changes, 6,387 use starting
conditions and 1,509 are interpolated. The series reconstructs scores using today's
geography. Adding the annual rows to the events would count the same evidence repeatedly.

## Other collections reviewed

Figures below are publisher descriptions unless a counting method is given. Links go to
the scope or methods we checked. An unresolved comparison is a reason to withhold a
global claim, even when the visible part looks small.

| International and regional resources | What we found | Why a ranking remains uncertain |
|---|---|---|
| [ganja.global](https://ganja.global/laws/world/) | 227 on the map, 90 marked verified. A separate [section](https://ganja.global/news/) had three explainers. | Map extent matches CFI. Unverified places have no guide. No equivalent history export identified. |
| [Public Habit](https://www.publichabit.co.uk/news/legalisation) | 200 places, 198 with verified possession status | Its reuse notice restricts republication and creating datasets. |
| [Lexi-Cann](https://lexi-cann.com/) | Advertises over 195 countries and territories and a document archive | No count or open terms for the archive established. |
| [CannabisRegulations.ai](https://www.cannabisregulations.ai/cannabis-hemp-laws-by-country) | Advertises more than 200 countries, also covers US states | No exact comparable count of jurisdictions or timeline events established. |
| [QVapedia](https://qvape.se/qvapedia/en/lander/) | Six legal dimensions combined into a score out of 18 | Similar scoring concept. No comparable open event total located. |
| [Historia del Cannabis](https://historiadelcannabis.lasagradamaria.org/linea-tiempo/) | Spanish-language history timeline and a separate world map | The spreadsheet behind the timeline required access. Count unresolved. |
| [PSA Global Drug Policy Tracker](https://psychedelicamericas.org/policy-tracker/timelines) | Country timelines and subnational policies across drugs | Free sign-in required. Cannabis count and reuse rights unresolved. |
| [UNODC Drug Control Repository](https://sherloc.unodc.org/cld/en/v3/drugcontrolrepository/about-us.html) | Legislation implementing international drug conventions, searchable by country and topic | A serious alternative for primary law. No deduplicated cannabis-only document total established. |
| [EU Drugs Agency](https://www.euda.europa.eu/publications/topic-overviews/content/drug-law-penalties-at-a-glance_en) | National penalty comparisons, downloadable data and [cannabis questions](https://www.euda.europa.eu/publications/faqs/cannabis-laws-in-europe-faq_en) | Covers several drugs. Penalty and offence tables use different units. |
| [TalkingDrugs](https://decriminalisation-map.talkingdrugs.org.uk/) | Describes decriminalisation models in 30 countries | Includes subnational policies and other drugs. |
| [SSDP International Policy Lab](https://ssdp-intl.org/policy-lab) | Separates personal possession and cultivation, gives source and review dates | A review process worth comparing. No cannabis history total established. |
| [Global Drug Policy Index](https://globaldrugpolicyindex.net/about/) | First edition scored 30 countries for 2020 | Broader policy indicators, including implementation. |
| [Illicit Drugs Policy Index](https://ciencia.ucp.pt/ws/portalfiles/portal/115920553/115920479.pdf) | Seven countries, 1996–2016, separate cannabis measures | Closely related historical method. Its annual indices measure consumption, possession and trafficking. |

| US resources | What we found | Why the unit matters |
|---|---|---|
| [California Local Laws Database](https://www.gettingitrightfromthestart.org/california-local-law-database/) | Reports 539 cities and counties with over 170 variables per jurisdiction | More jurisdictions than CFI by a broad definition. Research collaboration offered, open bulk terms unconfirmed. |
| [US State Cannabis Policy Bundles](https://pmc.ncbi.nlm.nih.gov/articles/PMC12152162/) | [Public data](https://doi.org/10.7910/DVN/2SB7ZF) with 1,500 state-years, 36 components, 1994–2023 | Distinguishes adoption from implementation and describes cross-checks. One row can capture many provisions. |
| [NCSL](https://www.ncsl.org/health/state-cannabis-legislation-database) | Enacted cannabis legislation since May 2022 | A direct comparison for enactments. A reproducible total and open reuse rights remain unresolved. |
| [LawAtlas](https://lawatlas.org/datasets/recreational-marijuana-laws) | Recreational laws in five early jurisdictions, updates directed to PDAPS | Original dataset and later editions cannot simply be summed. |
| [LegiScan](https://legiscan.com/datasets) | Legislative datasets under CC BY 4.0 with free registration | All topics. A search for cannabis would include incidental mentions, proposals, version changes and votes. |
| [Dan K Reports](https://tracker.dankreports.com/) | 665 tracked bills in the 10 December 2026 snapshot | Bill status and legislative activity include unenacted proposals. |

## How to repeat the review

Search date **23 December 2026**. We looked for cannabis-specific projects and broader
collections with identifiable cannabis material. We followed direct project pages,
documentation, papers and downloadable tables. We grouped related editions and pages
under one project. We excluded strain catalogues, clinical libraries, sales directories
and stand-alone news items. This is a targeted web review, without a complete registry
of databases. Search ranking, language and access limits can hide competitors.

Repeat these search families and record any additions, the date, unit, access and licence.

- Global maps and comparison sites — `global cannabis legislation database`,
  `cannabis laws countries territories 249`, `global drug policy tracker timelines`.
- Longitudinal data — `cannabis legalization worldwide panel dataset`,
  `cross country drug policy evolution`, `cannabis law timeline history atlas`.
  Repeat with GitHub, Kaggle, Harvard Dataverse, Zenodo, OSF, Figshare and Mendeley Data.
- Institutions and local law — `UNODC drug legislation database`, `EUDA cannabis source data`,
  `state cannabis legislation enactments`, `local cannabis ordinances database`.
- Other languages — `mapa regulación cannabis línea del tiempo`,
  `législation cannabis chronologie pays`, `Cannabis Gesetze weltweit Zeitstrahl`
  and `mapa mundial legislação cannabis linha do tempo`.

For Wikipedia count HTML list items under the five century headings up to “See also”
(1 + 1 + 11 + 47 + 70). For TNI count nonempty Start Date values using a CSV reader.
For PatientsCann count entries in the page's ATLAS_EVENTS array and the law tags,
then count the separate ATLAS_COUNTRIES keys and their history points.
For CFI run [check_coverage.py](check_coverage.py) against one directory containing
[scores.csv](https://cannabisfreedom.fyi/data/scores.csv),
[history.csv](https://cannabisfreedom.fyi/data/history.csv) and
[panel.csv](https://cannabisfreedom.fyi/data/panel.csv).

```sh
python3 docs/annual-report/check_coverage.py .cache/page-review/data
python3 docs/annual-report/check_accuracy.py
```

The first command reads a local export. To regenerate it, run
`node scripts/build-pages.mjs data` at the revision under review.
To repeat the peer counts, add a second directory argument to the first command.
Save the English timeline HTML there as `Timeline_of_cannabis_law`, the full TNI CSV
as `tni.csv` and the PatientsCann page HTML as `cannabis-history-atlas`. Use the links
in the timeline table. Live pages can change. Inspect any changed markup before comparing.
The second recomputes the [accuracy pilot](accuracy.md) from saved judgments.

| File at the December snapshot | SHA-256 |
|---|---|
| scores.csv | `c4d151c7fe8ccd40199fbd0219c5ea60ec54420cb41d8644e7ba1744012eb8e2` |
| history.csv | `7a5ed688ecaf93e41a0b6dc7ca20af5e49a5229a72284ea5ba500228bd7de925` |
| panel.csv | `2cebe960332a3e7c2ec79e00e0448bdea0bc2db35165b274bf1350d9cd3e2574` |

Before the annual release, pin the year-end build and refresh the counts. Keep this
dated comparison intact. A stronger size claim would require a published unit such as
distinct enacted laws, a consistent rule for amendments and treaty accessions, a count
using that rule for CFI and peers, and a resolution of the closest unknowns above.
