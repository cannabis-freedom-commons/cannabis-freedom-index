# What we can combine

Working guide for the [question bank](questions.md). The [catalogue](../../datasets/datasets.yaml)
maps each dataset ID below to the file, columns, publisher, source URL and extraction notes.
Check the CSV itself for observation dates, non-empty fields and actual coverage. A publication
year in a filename can differ from the survey year by several years.

## Start with the Index

| Input | Unit | Join and interpretation |
|---|---|---|
| [scores.csv](../../src/pages/data/scores.csv.js) | One current place | Use `id`. Non-empty `rank` selects 196 countries in the December working data. The other 31 profiles include dependencies and disputed territories. Use all 227 for a question about places and label the difference. |
| [panel.csv](../../src/pages/data/panel.csv.js) | Place and year, 1900–2026 | Join by `id` and `year`. Prefer `basis=recorded`. Count baseline and interpolated rows separately. The six segments describe year-end conditions reconstructed today. Use the unrounded current `score_exact` for ties. |
| [history.csv](../../src/pages/data/history.csv.js) | One event | `id` identifies an event. Join `country` to a place, retain `subunit`, inspect dates, confidence and sources. Group by reform before counting. Exclude estimated dates from wait times. Read [changes.yaml](../../changes.yaml) for segment values before a change. |
| [Profiles](../../countries/) | National, territory or subunit | Use [status definitions](../../src/lib/segment-ids.js), [answer overrides](../../src/lib/answers.js), cited prose and penalty tables for specific acts. A score band can hold different legal arrangements. Blank context fields mean unknown. |
| [Borders](../../src/lib/borders.js) and federations | Land neighbour pair or state/province | Deduplicate unordered pairs. Geography is contemporary. Subunits have current profiles and selected history, without a complete annual panel. Keep them out of totals already counting the parent. |
| [Prices](../../prices.yaml) | Sourced quote | Keep date, market, unit, product, comparison flag and original currency. Check [selection rules](../../src/lib/price-selection.js) before using a quote as a benchmark. |
| [Tracker copy](../../src/data/tracker.json) | Selected report | Check `synced`, match country or parent/subunit and deduplicate events across sources. Use to find cases. Official totals may already include them. |
| [Atlas](../../culture/) and [articles](../../articles/) | Documented term, tradition, person or event | Prefer explicit entry IDs, history cards, linked words and named sources. Differences in editorial coverage can look like cultural differences. |

Use the [export code](../../src/lib/exports.js) to interpret generated fields. Most external
files use lower-case `country`, while exports use upper-case IDs. Apply catalogue aliases
and check unmatched keys. Do not join HFI names, former states, language editions or a
list of colonisers as if each were an ordinary country ID.

## Outside datasets by research use

| Catalogue IDs | Useful comparison | Main limit |
|---|---|---|
| `population`, `development`, `gdp` | Weight freedom scores, compare similar-sized places or match by income | Population is mainly decennial plus recent observations. Show the benchmark year. GDP is a purchasing-power measure, unsuitable as a wage. |
| `population_by_age` | Annual all-age and 0–14, 15–64 and 65+ denominators, plus the World Bank three-letter code for aligning HFI | Match the observation year and age definition. Keep the existing benchmark for the 196-country comparisons. Taiwan is missing from this series. |
| `consumer_prices` | Compare price changes within a country in constant local currency | Match currency and years. A higher index does not establish a higher absolute cost of living. |
| `cannabis_use`, `youth_use` | Survey timing against reforms, repeated observations within age bands | Inspect ages, coverage, period, recalled interval, source and estimates. The latest user counts often apply older rates to a newer population. |
| `survey_coverage` | Audit survey mode, eligibility and participation against age-specific rates | Full survey participants can outnumber eligible respondents to the cannabis item. Separate follow-up waves. |
| `germany_use_by_age` | Five ESA waves with four age bands, lifetime, past-year and past-month responses | Use the harmonised table consistently. The 2024 past-year question reaches back before April. Keep the German series separate from the international one. |
| `espad_availability`, `espad_lifetime` | Perceived access and experimentation in 2024, earlier lifetime-use waves | Check geographic scope and wave dates. Some UNODC youth rows also draw on ESPAD. |
| `uruguay_sourcing`, `canada_sourcing`, `canada_revenue` | Social access, purchase routes and fiscal receipts | Compare definitions before comparing years. Uruguay separates origin and intermediary. Canadian fiscal years start in April. |
| `uruguay_access` | [Pharmacy purchases and local registrations](access.md#who-actually-buys) in 2024–25, monthly buyers from 2023 | Join by country and year after aggregating departments or months separately. Summing monthly buyers counts active months across buyers. Keep year-end registrations separate from people buying during the year. |
| `prices_europe`, `potency_europe`, `minimum_wage` | Product-specific price, strength and gross wage fraction | Require a positive value in the same year for every ratio. Inspect study counts and collection methods. |
| `thc_driving` | [Six national rules](driving-and-sentences.md) for ordinary drivers in the B3 sample | Match the specimen, comparison operator and legal consequence. |
| `drug_death_penalty` | [37 jurisdictions, 42 jurisdiction-years and three cannabis observations](driving-and-sentences.md) | Preserve the drug scope, stage of proceedings and missing-value codes. |
| `possession_fine_hours` | [Nine matches of tickets and local wages](penalties.md) for a first offence, 1 December 2024–26 | The wage covers either one or 40 hours. Calculate from the original amounts. Eurostat and the European price file cover different countries. |
| `canada_suspensions` | [Applications for cannabis record suspensions](penalties.md#who-still-needs-to-apply-to-clear-a-record) in seven reports | Year ends in March. Orders in section 5 differ from all orders made in the year. Automatic sealing is separate. |
| `cannabis_offences`, `police_possession`, `treatment` | Within-country changes, differences in definitions and referral systems | EUDA's series is cannabis-specific. UNODC police contacts include all drugs. Croatia counts clients in treatment, unlike annual entrant figures elsewhere. |
| `seizures`, `wastewater` | Check whether a trend survives removing a single shipment or a single site | Use herb and resin separately. Read [site records](../../datasets/euda-wastewater-cannabis-cities.csv) for changing coverage. These measures have different units and geographic reach. |
| `malta_seizures` | Match national counts and weights by product in 2022–24 to UNODC, inspect individual routes in 2024 | Convert grams to kg. Exclude the conflicting 2022 resin mass. Each route is already in its product total. |
| `research_papers`, `clinical_trials` | Research before and after reform, domestic trial sites versus publications | Count actual starts using `trials`, never sum `to_date`. Papers and trials can each appear in several countries. 2026 trial coverage is partial. |
| `hemp`, `gbif_plant`, `osm_shops` | Licensed crops, dated observations and visibility of retail | Fibre and seed hectares can overlap. GBIF counts records. The OpenStreetMap tag can include CBD stores and heavily reflects mapper effort. |
| `pew_marijuana`, `gallup_us`, `cannabis_parties` | Public opinion, party life and policy milestones | Pew fieldwork was in 2025. Gallup asks a different question and sometimes ran several polls in a year. Keep full dates and party identifiers. |
| `hfi`, `civil_liberties`, `corruption`, `government_effectiveness` | Compare cases with similar institutions or diverging trajectories | Use observation years and the same country set. Check whether indicators overlap. A correlation cannot explain the cause of reform. |
| `colonial_links`, `religion`, `alcohol` | Select cases for research on inherited rules, exemptions and different legal treatment of substances | Check original dates and law. Avoid assigning national majority beliefs to individuals or comparing litres with prevalence as equivalents. |
| `book_words`, `wikipedia_views`, `news` | Term by corpus and year, article by language and month, outlet origin by year | These are three different audiences. GDELT uses a global denominator. Language does not locate a reader. |

## New sources and fields, 23–24 December

| Input | What changed | How to refresh |
|---|---|---|
| [Annual population](../../datasets/wb-population-by-age.csv) | 14,094 country-years in 214 places, 1960–2025. All three groups plus published total. The counts can differ by up to nine people when summed. | `python3 scripts/fetch-open-data.py ages` |
| [Consumer prices](../../datasets/wb-consumer-prices.csv) | 9,284 country-years in 192 places, 1960–2025. Annual IMF CPI, 2010 = 100. Preserve precision for calculating ratios. | `python3 scripts/fetch-open-data.py prices` |
| [UNODC use](../../datasets/unodc-cannabis-use.csv) | Eight new columns for 448 WDR observations. Method supplied in 403, low and high in 94, male and female percentages in 245. The original 16 columns of all 551 rows are unchanged. | `python3 scripts/extract-unodc.py methods` refreshes these columns offline from the [stored workbook](../../datasets/unodc-wdr2026-1.2-prevalence-national.xlsx). The full `use` task also emits them. |
| [Malta](../../datasets/malta-cannabis-seizures.csv) | Three years transcribed from [three reports](../../datasets/intros/malta_seizures.md). Products have separate counts, grams and route fields. | Read the annual national tables. Check routes against published totals and product weights against UNODC before adding a year. See [L5](second-pass.md#what-a-gram-costs). |
| [Survey coverage](../../datasets/cannabis-survey-coverage.csv) | Austrian and Swiss methods for four observation years. Austria's 2020 participation percentage conflicts within the report. | Follow the source URL and locator in each row. Check sample ages, fieldwork, exclusions and whether the same people responded twice. |
| [Possession notices](../../datasets/possession-fine-hours.csv) | Barbados, Jamaica and Palau. Sources for the fine and wage in every row. | Recheck the conditions of each notice and the general minimum wage before adding a December snapshot. Run `python3 -B docs/annual-report/check_penalties.py`. |
| [Canadian applications](../../datasets/canada-cannabis-suspensions.csv) | Parole Board section 5 tables from 2019–20 through 2025–26. | `python3 -B scripts/extract-canada-suspensions.py`. Check the heading, category definitions and reporting date before extending the year range. |

Both World Development Indicators extracts use the 16 December 2026 update. The World
Bank publishes the [age counts](https://data.worldbank.org/indicator/SP.POP.1564.TO)
and [consumer prices](https://data.worldbank.org/indicator/FP.CPI.TOTL) under CC BY 4.0.
The importer excludes aggregate regions before matching codes and checks that every
page was received. Refreshes can revise earlier years. Keep the dated inputs for each
published comparison and compare the [December hashes](inputs-2026-12-24.json).

For `cannabis_use`, `source` tells how the Index obtained the row. `survey_source`
names the underlying provider in WDR. `method`, `adjustments` and `survey_notes`
are the workbook's own fields. The [UNODC key](https://css.unodc.org/documents/data-and-analysis/WDR2011/World_Drug_Report_2011_spanish.pdf#page=228)
explains the historical HHS and SS abbreviations. Keep raw codes and check the edition's
notes. A blank method provides no evidence of a household survey. The low and high
estimates can be sensitivity bounds. For example, Israel 2009 has 8.88% as the best
estimate and 8.9% at both ends. Preserve the published values and exclude this range
from uncertainty calculations. The columns `male` and `female` are within-group
rates, so adding them or taking their unweighted mean would misstate overall use.

## Checks worth repeating

- Write down what **one row** represents. Check for duplicate keys before joining.
  Aggregate events, studies or sites first when appropriate. Keep the unmatched rows
  and report the before and after sample sizes.
- For a trend, check whether the result survives holding countries, products,
  respondents' age bands and measurement sites constant where relevant. Report which
  conclusions change. See [existing comparison rules](../../src/lib/chart-semantics.js).
- Keep absence, a reported zero, a legal prohibition and an unverified route distinct.
  Preserve a table's unknown category. Avoid adding subtotals to their components.
- If an answer needs a missing dataset, look for the original public table and its
  methods. Preserve all comparable years, source date, units and exclusions. Follow
  [Outside datasets](../DATA-MAINTENANCE.md#outside-datasets) for additions. Keep raw
  observations separate from annual-report calculations and out of the freedom score.
- Keep a dated release copy of our own exports and a manifest of third-party file
  versions, checksums and terms. Check the right to redistribute each file separately.
