# How accurately did three cannabis references answer the same questions?

[Back to the comparison](competitor-audit.md) · [Test design](accuracy-method.md) · [Answers as CSV](accuracy.csv)

**23 December 2026 · Cannabis Freedom Index self-audit.** We checked what three sites told
readers about possession, growing at home and legal history in 14 places. All three gave
the correct answer to **all 25 questions they all answered**. The biggest difference was how
often we could find an answer. One check at finer detail caught the same incorrect date on
two sites, including ours.

## Results

We set 42 questions and excluded one for all three sites. An unanswered question includes
one where the wording was too ambiguous to score. We count those gaps separately from errors.

| Reference | Answered / 41 | Correct among answers | Wrong | Unanswered | Correct / 41 |
|---|---:|---:|---:|---:|---:|
| Cannabis Freedom Index | 39 (95%) | 39/39 | 0 | 2 | 39 |
| ganja.global | 30 (73%) | 30/30 | 0 | 11 | 30 |
| English Wikipedia | 34 (83%) | 34/34 | 0 | 7 | 34 |

| Subject | Eligible | CFI correct | ganja.global correct | Wikipedia correct |
|---|---:|---:|---:|---:|
| Penalty for carrying 1 g | 13 | 13 | 12 | 10 |
| Home plant limit | 14 | 14 | 14 | 12 |
| Year of a named legal event | 14 | 12 | 4 | 12 |

**A harder check changed the picture.** After finding a discrepancy in Uruguay we checked
the exact day for all 14 events. Of the days the sites supplied, CFI got 11 of 12 right,
ganja.global 4 of 4 and Wikipedia 7 of 8. This was an additional test devised after seeing
answers. Replacing the year with the day gives 38 correct, one wrong and two unanswered for
CFI across the 41 questions. For ganja.global the counts are 30, zero and 11. For Wikipedia
they are 29, one and 11.

[Uruguay's official record](https://www.impo.com.uy/bases/leyes/19172-2013) dates promulgation
to **20 December 2013** and publication to 7 January 2014. Both the
[original CFI entry](https://github.com/cannabis-freedom-commons/cannabis-freedom-index/blob/68e0bd38e646716e639a0d41dfd9be0cbbeb55aa/changes.yaml)
and [Wikipedia](https://en.wikipedia.org/w/index.php?oldid=1387296619) gave 23 December.
CFI cited Wikipedia alongside the law. This illustrates why two agreeing websites can share
one error. We corrected CFI's date after scoring and retained the original answer here.

## What we compared

Read each cell in order. **C** means a criminal penalty is possible, **A** a non-criminal
sanction, **N** neither for possession alone. The number is the national home plant limit
for one eligible adult. The final field gives the best date found for the
[specified event](accuracy-method.md#what-goes-into-the-test). Only the year counts
in the main test. A year alone means we could not substantiate a full day from that site.
**?** marks an unanswered or ambiguous field and **X** an exclusion.

| Place | Official key | CFI | ganja.global | Wikipedia | Pages checked |
|---|---|---|---|---|---|
| Canada | N 4 2018-10-17 | N 4 2018-10-17 | N 4 ? | N 4 2018-10-17 | [CFI](https://cannabisfreedom.fyi/country/ca/) · [History](https://cannabisfreedom.fyi/history/canada-cannabis-act-2018/) · [G](https://ganja.global/laws/world/canada/) · [W](https://en.wikipedia.org/w/index.php?oldid=1388120920) |
| Czechia | N 3 2026-01-01 | N 3 2026-01-01 | N 3 2026-01-01 | N 3 2026-01-01 | [CFI](https://cannabisfreedom.fyi/country/cz/) · [History](https://cannabisfreedom.fyi/history/czechia-home-grow-2026/) · [G](https://ganja.global/laws/world/czechia/) · [W](https://en.wikipedia.org/w/index.php?oldid=1383988304) |
| Germany | N 3 2024-04-01 | N 3 2024-04-01 | N 3 2024-04-01 | N 3 2024-04-01 | [CFI](https://cannabisfreedom.fyi/country/de/) · [History](https://cannabisfreedom.fyi/history/germany-cannabis-act-2024/) · [G](https://ganja.global/laws/world/germany/) · [W](https://en.wikipedia.org/w/index.php?oldid=1372545389) |
| Luxembourg | C 4 2023-07-10 | C 4 2023-07-10 | ? 4 2023-07-10 | ? 4 2023 | [CFI](https://cannabisfreedom.fyi/country/lu/) · [History](https://cannabisfreedom.fyi/history/luxembourg-home-grow-2023/) · [G](https://ganja.global/laws/world/luxembourg/) · [W](https://en.wikipedia.org/w/index.php?oldid=1371320677) |
| Malta | N 4 2021-12-18 | N 4 2021-12-18 | N 4 ? | N 4 2021-12-18 | [CFI](https://cannabisfreedom.fyi/country/mt/) · [History](https://cannabisfreedom.fyi/history/malta-legalisation-2021/) · [G](https://ganja.global/laws/world/malta/) · [W](https://en.wikipedia.org/w/index.php?oldid=1322124798) |
| Uruguay | N 6 2013-12-20 | N 6 2013-12-23 | N 6 ? | N 6 2013-12-23 | [CFI](https://cannabisfreedom.fyi/country/uy/) · [History](https://cannabisfreedom.fyi/history/uruguay-legalisation-2013/) · [G](https://ganja.global/laws/world/uruguay/) · [W](https://en.wikipedia.org/w/index.php?oldid=1387296619) |
| Jamaica | A 5 2015-04-15 | A 5 2015-04-15 | A 5 ? | A 5 2015 | [CFI](https://cannabisfreedom.fyi/country/jm/) · [History](https://cannabisfreedom.fyi/history/jamaica-ganja-reform-2015/) · [G](https://ganja.global/laws/world/jamaica/) · [W](https://en.wikipedia.org/w/index.php?oldid=1374715700) |
| Portugal | A 0 2001-07-01 | A 0 2001-07-01 | A 0 ? | A 0 2001 | [CFI](https://cannabisfreedom.fyi/country/pt/) · [History](https://cannabisfreedom.fyi/history/portugal-decriminalisation-2001/) · [G](https://ganja.global/laws/world/portugal/) · [W](https://en.wikipedia.org/w/index.php?oldid=1363547293) |
| Switzerland | N 0 2017-09-06 | N 0 2017-09-06 | N 0 ? | N 0 2017 | [CFI](https://cannabisfreedom.fyi/country/ch/) · [History](https://cannabisfreedom.fyi/history/switzerland-ten-grams-2017/) · [G](https://ganja.global/laws/world/switzerland/) · [W](https://en.wikipedia.org/w/index.php?oldid=1386579061) |
| United Kingdom | C 0 2009-01-26 | C 0 2009-01-26 | C 0 ? | C 0 2009-01-26 | [CFI](https://cannabisfreedom.fyi/country/gb/) · [History](https://cannabisfreedom.fyi/history/uk-class-b-2009/) · [G](https://ganja.global/laws/world/united-kingdom/) · [W](https://en.wikipedia.org/w/index.php?oldid=1392713182) |
| France | X 0 2020-09-01 | X 0 2020-09-01 | X 0 ? | X ? 2020-09-01 | [CFI](https://cannabisfreedom.fyi/country/fr/) · [History](https://cannabisfreedom.fyi/history/france-fixed-fine-2020/) · [G](https://ganja.global/laws/world/france/) · [W](https://en.wikipedia.org/w/index.php?oldid=1348316727) |
| Philippines | C 0 2002-06-07 | C 0 ? | C 0 ? | ? 0 2002-06-07 | [CFI](https://cannabisfreedom.fyi/country/ph/) · [History](https://cannabisfreedom.fyi/history/philippines-drugs-act-2002/) · [G](https://ganja.global/laws/world/philippines/) · [W](https://en.wikipedia.org/w/index.php?oldid=1353911163) |
| Hong Kong | C 0 2023-02-01 | C 0 2023-02-01 | C 0 2023-02-01 | C 0 ? | [CFI](https://cannabisfreedom.fyi/country/hk/) · [History](https://cannabisfreedom.fyi/history/hong-kong-cbd-controlled-2023/) · [G](https://ganja.global/laws/world/hong-kong/) · [W](https://en.wikipedia.org/w/index.php?oldid=1373294032) |
| Zambia | C 0 2021-05-19 | C 0 ? | C 0 ? | ? ? ? | [CFI](https://cannabisfreedom.fyi/country/zm/) · [History](https://cannabisfreedom.fyi/history/zambia-cannabis-act-2021/) · [G](https://ganja.global/laws/world/zambia/) · [W](https://en.wikipedia.org/w/index.php?oldid=1339566522) |

CFI scores refer to [build 68e0bd3](https://github.com/cannabis-freedom-commons/cannabis-freedom-index/tree/68e0bd38e646716e639a0d41dfd9be0cbbeb55aa).
The CFI country and history links go to live pages. Zambia's linked history entry concerns
companion legislation. Its profile addresses Act 35. G links to the live ganja.global guides
read on 23 December. W links to the Wikipedia revisions read alongside the
[world table](https://en.wikipedia.org/w/index.php?oldid=1392989361).
We also checked the linked articles on [Portuguese policy](https://en.wikipedia.org/w/index.php?oldid=1380201594),
[UK classification](https://en.wikipedia.org/w/index.php?oldid=1378983718) and the
[Philippine statute](https://en.wikipedia.org/w/index.php?oldid=1368342665).

## Official evidence and judgment calls

We counted an explicit date of a law in a displayed source title. A year in a statute's
short name, number or URL alone cannot establish approval or commencement. We accepted
a stated change in the law in a particular year when the named event was clear.
We never filled a gap by opening a site's external source. The sources below establish
the comparison key.

| Place | Reference and interpretation |
|---|---|
| Canada | Health Canada gives [the launch date and 30 g limit](https://www.canada.ca/en/health-canada/news/2018/10/canada-legalizes-and-strictly-regulates-cannabis.html) and [four plants per household](https://www.canada.ca/en/health-canada/services/drugs-medication/cannabis/personal-use/growing-cannabis-home-safely.html). Provincial restrictions fall outside this question. |
| Czechia | The [Health Ministry report, p. 26](https://mzd.gov.cz/wp-content/uploads/2026/12/Zprava-o-nelegalnich-drogach-v-CR-2026_web261215.pdf#page=26) gives the January commencement, 25 g outside and three plants. We used the explicitly dated 2026 rule ahead of older Wikipedia prose. |
| Germany | The [Health Ministry FAQ](https://www.bundesgesundheitsministerium.de/en/themen/cannabis/faq-cannabis-act) allows 25 g and three plants. Its [implementation guide](https://www.bundesgesundheitsministerium.de/fileadmin/Dateien/3_Downloads/C/Cannabis/BMG_Cannabis_Infoflyer.pdf#page=2) distinguishes April home growing from July associations. |
| Luxembourg | [Law of 10 July](https://gouvernement.lu/fr/actualites/toutes_actualites/communiques/2023/07-juillet/18-loi-cannabis.html), effective 21 July. The [Justice Ministry, p. 3](https://mj.gouvernement.lu/dam-assets/dossiers/cannabis/flyer-fr.pdf#page=3) gives a €145 ticket **or** a criminal fine for up to 3 g. Both peers describe a fine and use decriminalisation language. We left the classification open because a police fine can itself be penal. CFI's current profile and history entry state both routes. Its longer article omits the second in its table. |
| Malta | [Act LXVI](https://legislation.mt/eli/act/2021/66/eng/pdf) and [the regulator](https://aruc.mt/harmreduction/) distinguish 7 g in public and four plants per household from conduct attracting a fine. Use signature, 18 December, after the parliamentary vote. |
| Uruguay | [Law 19.172, arts. 5 and 7](https://www.impo.com.uy/bases/leyes/19172-2013) covers personal possession and the six-plant route. The [original text](https://impo.com.uy/bases/leyes-originales/19172-2013) confirms the day. |
| Jamaica | The [government explanation](https://jis.gov.jm/features/dangerous-drugs-act-facts) and [Justice Ministry fact sheet](https://moj.gov.jm/sites/default/files/pdf/Dangerous%20Drugs%20Act%20Fact%20Sheet%20Booklet.pdf#page=3) describe a ticket without a criminal record and five plants. A dated amendment title alone does not establish when the reform took effect. |
| Portugal | [Law 30/2000, arts. 2 and 11](https://diariodarepublica.pt/dr/legislacao-consolidada/lei/2000-34545875), [art. 29](https://diariodarepublica.pt/dr/detalhe/lei/30-2000-599720-49122175) and [Law 55/2023](https://files.diariodarepublica.pt/1s/2023/09/17500/0000200003.pdf). We credited the administrative classification even where a first case is suspended. Personal cultivation remains criminal. |
| Switzerland | Federal guidance on [possession](https://www.bag.admin.ch/fr/addictions-et-sante-cannabis) and [growing](https://www.bag.admin.ch/de/geltende-rechtslage-von-hanf-und-cannabisprodukten), and [judgment 6B_1273/2016](https://www.bger.ch/ext/eurospider/live/de/php/aza/http/index.php?highlight_docid=aza%3A%2F%2Faza%3A%2F%2F06-09-2017-6B_1273-2016&lang=de&type=show_document&zoom=NO). Carrying 1 g alone differs from consuming it. |
| United Kingdom | [Class B penalties](https://www.gov.uk/penalties-drug-possession-dealing), [cultivation ban](https://www.legislation.gov.uk/ukpga/1971/38/section/6?view=extent) and [Home Office chronology, p. 22](https://assets.publishing.service.gov.uk/media/5a7ac2b3ed915d670dd7e637/hosb1710.pdf#page=22). A possible warning leaves criminal exposure. |
| France | **Possession excluded.** The [Court of Cassation](https://www.legifrance.gouv.fr/juri/id/JURITEXT000052266998) limits the possession offence when drugs are solely for personal use. The [use offence](https://www.legifrance.gouv.fr/codes/article_lc/LEGIARTI000054724736/2026-09-02) requires different facts. We could not settle every route to a penalty for carrying alone. [Cultivation](https://www.legifrance.gouv.fr/codes/article_lc/LEGIARTI000045186766/2026-09-11) and [national rollout](https://www.gendarmerie.interieur.gouv.fr/gendinfo/actualites/2020/usage-de-stupefiants-l-amende-forfaitaire-generalisee-a-l-ensemble-du-territoire) remain. Wikipedia describes permitted hemp varieties but gives no clear personal plant limit for THC cannabis. |
| Philippines | [RA 9165, §§11 and 16](https://lawphil.net/statutes/repacts/ra2002/ra_9165_2002.html) and [Supreme Court, note 2](https://lawphil.net/judjuris/juri2017/aug2017/pdf/gr_226679_2017.pdf#page=1). CFI reports effectivity and ganja.global names the Act. Neither establishes approval. Wikipedia's penalty summary did not specify exposure at 1 g. |
| Hong Kong | [Police penalties](https://www.police.gov.hk/ppp_en/04_crime_matters/drug/law_pen.html) and the [Narcotics Division CBD notice](https://www.nd.gov.hk/en/CBD.html). Wikipedia gives CBD's status without the change date. |
| Zambia | [Act 35, assent and §§18–19](https://www.parliament.gov.zm/sites/default/files/documents/acts/Act%20No.%2035%20OF%202021%2C%20THE%20NARCOTIC%20DRUGS%20AND%20PSYCHOTROPIC%20SUBSTANCE%20ACT%2C%202021.pdf#page=5). Admission of guilt is a criminal procedure. The Act's year in its name and a date of commencement do not expressly identify assent. Wikipedia mentions medical cultivation licensing without resolving either personal-use question. |

## How much turns on interpretation?

If both peers get credit for Luxembourg's police fine, each gains one correct answer.
Accepting the Philippine and Zambian statute years alone adds two to CFI and ganja.global.
Under both changes CFI has 41 correct answers, ganja.global 33 and Wikipedia 35.
The result on shared questions still gives no evidence that one site is more accurate.

This is a small, unblinded review by one AI assistant working on CFI. It favours
places covered by ganja.global and questions that fit CFI's structure. No outside reviewer
independently coded the answers. Links can change and a missing answer could reflect a
search miss. The test says little about penalties at other quantities, medical rules,
local exceptions, source quality, how quickly sites update or errors elsewhere on the same page.

Run `python3 docs/annual-report/check_accuracy.py` from the repository root.
It recomputes counts from [the coding sheet](accuracy.csv). The legal judgments require
reading the sources. Before making a comparative reliability claim, publish a sampling
plan in advance, sample across regions and less documented jurisdictions, separate current
law from historical questions, have two independent readers code anonymised answers and
resolve differences against primary law. Repeat after legal changes to measure update time.
