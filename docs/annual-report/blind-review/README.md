# How reliable are five cannabis law references?

**24 December 2026 · Follow-up to the [competitor audit](../competitor-audit.md)**

**The results do not support calling the Cannabis Freedom Index (CFI) the world's most reliable source.** In the blind reading, CFI and ganja.global agreed with the legal key on all 81 questions that both answered. Reading more of each source revealed two problems in CFI's own tables. The study covers current law in 30 jurisdictions. It says nothing about the accuracy of legal histories.

A claim the annual report can support is **“We compared five cannabis law references against legal sources across 30 jurisdictions and published the answers for every question.”**

[Country evidence and source links](evidence.md) · [Answer sheet](answers.csv) · [Scoring script](score.py)

**Correction on 25 December 2026.** We [corrected both penalty tables](https://github.com/cannabis-freedom-commons/cannabis-freedom-index/commit/e9d8a6e45433f4062c205347b68634abd4f294d3) and clarified the short answers in all five languages. The [Spain profile](https://cannabisfreedom.fyi/country/es/) now describes private personal growing as tolerated. The [Chile profile](https://cannabisfreedom.fyi/country/cl/) identifies public carrying for personal use as a minor criminal offence. We kept both disagreements in the original results. No second test has been conducted.

## What the readers found

We checked 88 questions about possession, growing and retail, then added 10 questions about maximum prison terms. Each row below accounts for all 98 questions. A match means agreement with our legal interpretation. An unresolved answer means the reader could not determine a single answer from the material provided. This can reflect missing context, ambiguity or a gap in coverage.

| Source | Blind matches | Disagreements | Unresolved | Longer review matches | Disagreements | Unresolved |
|---|---:|---:|---:|---:|---:|---:|
| CFI | 89 | 0 | 9 | 96 | 2 | 0 |
| ganja.global | 88 | 1 | 9 | 93 | 0 | 5 |
| QVapedia | 91 | 2 | 5 | 95 | 2 | 1 |
| Public Habit | 86 | 1 | 11 | 95 | 1 | 2 |
| English Wikipedia world table | 30 | 3 | 65 | 12 | 3 | 83 |

**Compare like with like.** On the 72 questions all four dedicated guides answered blind, CFI, ganja.global and QVapedia each matched 72 and Public Habit matched 71. On the 93 all four answered in the longer review, CFI and ganja.global both matched 93, QVapedia 91 and Public Habit 92. Only 14 questions had determinate answers from all five in that review. The common set leaves out difficult cases, including both CFI disagreements.

The extra round matters. In the first 88 blind checks, Public Habit had 84 matches, QVapedia 83, CFI 80 and ganja.global 79. The change in ordering after adding prison terms shows how much the result depends on the questions and the excerpts. Every retail answer in the key was “no”. A reader who always guessed “no” would get all 30 right.

## Where the scores changed

- **Spain.** CFI's [cultivation table](https://github.com/cannabis-freedom-commons/cannabis-freedom-index/blob/2e00b71222a26f1df13c0bfb19e0409365a2ec85/countries/es.yaml) labels private personal growing legal. The blind reader left this open. Our key requires affirmative permission. Private growing may escape punishment, but we found a general authorisation requirement and no recreational exception. Wikipedia also received a disagreement here. [Spanish Law 17/1967, arts 7–9](https://www.boe.es/eli/es/l/1967/04/08/17/con) · [Citizen Security Law, art 36.18](https://www.boe.es/buscar/act.php?id=BOE-A-2015-3442)
- **Chile.** CFI's [possession table](https://github.com/cannabis-freedom-commons/cannabis-freedom-index/blob/2e00b71222a26f1df13c0bfb19e0409365a2ec85/countries/cl.yaml) classifies public carrying for personal use as civil. We counted a *falta* as a minor criminal offence even where the penalty is a fine. The blind reader had left CFI unresolved. The [ganja.global page](https://ganja.global/laws/world/chile/) discusses public carrying in a separate section omitted from the excerpt. We withdrew that apparent disagreement and left the legal category unresolved. [Law 20,000, arts 50–54](https://www.bcn.cl/leychile/navegar?idNorma=235507&idVersion=2026-05-23) · [Penal Code, art 3](https://www.bcn.cl/leychile/navegar?idNorma=1984)
- **Maximum terms.** Reading more text resolved seven missing Public Habit answers. Its [Samoa](evidence.md#samoa-ws) figure was seven years against 14 for flower in the key. QVapedia yielded a fine only in [Mauritius](evidence.md#mauritius-mu) and five years in [Saudi Arabia](evidence.md#saudi-arabia-sa), against two years in each case. The Wikipedia table yielded four years in [Indonesia](evidence.md#indonesia-id) and three in [Taiwan](evidence.md#taiwan-tw), against 12 and two respectively. Distinguishing possession from consumption matters here.
- **Wikipedia.** The blind reader often inferred a retail ban from general illegality. The second reading required specific support for retail and left many more cells open. We assessed only the [summary table](https://en.wikipedia.org/w/index.php?oldid=1392989361), excluding the linked country articles. These counts cannot measure Wikipedia as a whole.

## How to read the answer sheet

We selected 30 jurisdictions outside the [14-jurisdiction pilot](../accuracy.md), in three groups of ten covering Europe, the Americas and Caribbean, and Asia, Africa and Samoa. This was a purposive sample weighted toward prohibitions. We used national defaults, mainland rules for Tanzania, and a 30-year-old resident acting alone with no prior record, prescription, religious exemption, intent to supply or aggravating circumstances.

Each PGR cell contains three codes in order.

1. **P** considers carrying one gram of high-THC dried flower for oneself on an ordinary public street without consuming it. C means criminal exposure, including possible diversion. A means only civil or administrative sanctions. N means no penalty, ignoring seizure alone. We treated Croatian and Estonian minor infractions as administrative and Lithuania's criminal misdemeanour as criminal. Local categories do not always translate cleanly.
2. **G** asks whether the resident may lawfully grow one high-THC plant at home for recreational use. Ordinary registration qualifies. Tolerance, an individual licence, a special permit or a court order does not. Y means yes and N means no.
3. **R** asks whether that person may lawfully buy recreational high-THC flower in a licensed shop under national rules. Clubs, medical sales, trials and tolerated markets do not qualify. Y means yes and N means no.

A question mark in the key excludes the question for every source. This happened for home growing in Chile and Grenada, where we could not resolve the scope of personal-use exceptions. That left 88 of 90 questions. A question mark in a source column counts as unresolved.

**M** records the statutory maximum in months for knowing private possession of one gram for personal use under the same personal assumptions. Zero means no imprisonment. We excluded consumption and assessed exposure before diversion or sentencing discretion. After seeing conflicting accounts for Samoa, we added this exploratory round for the entire third group. It was not preplanned.

## How blind was the test?

Seven separate AI agents worked in fresh contexts using the same model. Three prepared legal keys for ten jurisdictions apiece and a fourth checked maximum terms. They were instructed to use official sources independently of the guides, repository and each other. Each panel had one key researcher. We checked disputed references and corrected schedule descriptions for Samoa and Brunei without changing the scores. The key remains open to challenge.

The coordinator knew the sources and prepared English excerpts. The basic round used CFI profile sections, ganja.global status and law summaries, QVapedia topic fields, Public Habit tracker or country summaries and Wikipedia table rows. Selected lines were capped at 400 characters each. Text lengths varied. We removed identifying labels and citations where possible and shuffled the records. Country codes remained visible and writing style could reveal the source.

One agent read 150 masked records and another read 50 masked penalty records without the key. A seventh scored the first round with anonymous source columns. The coordinator separately reviewed longer material with source identities visible, partly after seeing the key. The review columns reflect that judgement, including explicit table labels. Neither reading constitutes independent human legal review. The two readings use overlapping material and must not be pooled.

Run `python3 docs/annual-report/blind-review/score.py` from the repository root to reproduce the counts, shared subsets and disagreements. The first five source columns contain masked readings and the `review_` columns contain the second reading. The sheet preserves the codes. It does not archive the excerpts. CFI and Wikipedia have pinned revisions. Other sites may change.

For a stronger test, publish the sample and rubric in advance, include legal retail markets and dated historical changes, preserve equivalent evidence for every source and have two independent legal reviewers resolve each disputed answer. A worldwide ranking would also need a defensible way to select competitors and measure update speed and corrections over time.
