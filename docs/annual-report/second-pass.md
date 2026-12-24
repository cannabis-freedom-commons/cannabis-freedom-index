# What a second measure changes

Research log for **The State of Cannabis Freedom 2027** · 24 December 2026

All 23 questions previously marked **Join** now have calculations. We also tested A4, B6,
C5 and L5 and revisited E1. The [question bank](questions.md) keeps the original wording.
These are working results. December is still open. Keep the 2026 endpoint provisional.

## Where to start

**Which country is freer?** Ask twice. Compare Canada and Sweden, which tie on general
freedom and differ by 42 points on cannabis. Then compare Colombia and Trinidad and Tobago,
which tie on cannabis and differ on what an adult may grow. The first comparison shows
what the Index contributes. The second shows where readers still need the country profiles.

**What could change the answer?** Three strong examples for further reporting are the
single seizure that reversed Malta's product mix, the influence of Amsterdam on a
seven-year comparison of Dutch surveys and wastewater, and the difference between a
Spanish price in euros, in constant euros and as a fraction of pay. Each has a second
calculation that readers can check for themselves.

**What can we actually observe after a reform?** Start with 64 increases in the possession
score. Only three pass the initial screen for a survey, a school series and police data
on both sides. One fails a check of the survey dates. This is worth reporting even if
we cannot estimate an effect.

- [Two kinds of tie and a population check](#two-kinds-of-tie)
- [Survey age, missing people and the denominator](#counting-people)
- [Evidence before and after reform](#both-sides-of-a-reform)
- [Prices, potency, seizures and receipts](#what-a-gram-costs)
- [Students and wastewater](#who-was-measured)
- [History, institutions, research, words and crops](#what-else-survived)
- [How to reproduce the work](#reproduction)

## Two kinds of tie

### I4 · Same general freedom, very different cannabis scores

**Keep the five pairs.** Among 160 ranked countries matched on 2023 data, require the
same published [Human Freedom Index](https://www.cato.org/human-freedom-index/2025)
score to two decimal places and GDP per person within a factor of 1.20. Use 2023 CFI
scores, even for countries whose law has since changed. GDP is at purchasing power
parity in constant 2021 international dollars. Each country pair appears once.

| Countries in pair order | HFI / 10 | GDP per person | Cannabis scores / 100 | Gap |
|---|---:|---:|---:|---:|
| Canada and Sweden | 8.74 | 58,088 and 62,123 | 53 and 11 | 42 |
| Guatemala and South Africa | 7.07 | 12,380 and 13,695 | 9 and 49 | 40 |
| United Kingdom and Japan | 8.60 | 53,423 and 47,387 | 15 and 3 | 12 |
| Bangladesh and Morocco | 5.44 | 8,242 and 8,915 | 3 and 13 | 10 |
| Guinea and Tajikistan | 5.26 | 3,905 and 4,472 | 9 and 13 | 4 |

For a broader check, allow a gap of up to 0.20 in the respective freedom measure
and keep the same income rule. Mean absolute differences in segment points out of ten
follow. Countries can recur, so these pairs are dependent.

| Match on | Pairs | Possession | Enforcement | Sharing |
|---|---:|---:|---:|---:|
| Overall freedom | 162 | 1.38 | 1.35 | 0.77 |
| Personal freedom | 137 | 1.41 | 1.41 | 0.79 |
| Economic freedom | 220 | 1.27 | 1.46 | 0.67 |

Possession and enforcement exchange places. There is little reason to declare one
the decisive distinction. Sharing may have less room to vary because so many scores
are low. Check the underlying rule-of-law indicators before interpreting the overlap.
[HFI data](../../datasets/hfi-2025.csv) · [GDP](../../datasets/wb-gdp-per-person.csv)

### B6 · Same cannabis score, different rules

**Keep a comparison of the written thresholds.** Among 1,019 pairs tied on the exact
current score, four have the largest sum of absolute differences across six components,
eight points. All pair Colombia with one of Dominica, Grenada, Saint Lucia and Trinidad
and Tobago. All five score **38.5** before display rounding. In segment order
(possession, cultivation, enforcement, sharing, consumption, access), Colombia has
4, 5, 4, 2, 5, 1. The four others each have 5, 4, 6, 1, 3, 0.

A fifth plant for exclusive personal use falls within Colombia's definition of
self-cultivation, which extends to 20 plants. It exceeds Trinidad and Tobago's
four-plant exemption. For possession of flower the ordinary written thresholds run
the other way, 20 g in Colombia's personal-dose definition and 30 g in Trinidad and
Tobago's exemption. [Colombia, Decree 811](https://www.funcionpublica.gov.co/eva/gestornormativo/norma.php?i=167086)
· [Law 30, article 2(j)](https://www.funcionpublica.gov.co/eva/gestornormativo/norma.php?i=2774)
· [Trinidad and Tobago, Customs notice quoting section 5(2)](https://customs.gov.tt/content/Notice%20To%20Importers_19_08_2025_01_05_26.pdf)

Do **not** say a person carrying 25 g in Colombia automatically commits an offence.
The [Supreme Court](https://cortesuprema.gov.co/corte/?p=12951) discusses personal
supply above that amount. Also check the setting-specific exceptions in
[Trinidad and Tobago](../../countries/tt.yaml). The comparison of ordinary thresholds
survives. A blanket yes-or-no claim for the second act does not.

### A3 and A4 · Which population counts?

**Keep both averages.** Give the same 196 ranked countries equal weight, then weight by
their fixed [2020 populations](../../datasets/population.csv). In 2016 the means were
10.88 and 10.89. By the working 2026 endpoint they were **13.33 and 12.47**. The
country median went from 10.25 to 11.00. Removing the US alone reduces the 2026
weighted mean by 0.95 points. Removing China alone raises it by 0.66. These are national
scores assigned to all residents, including the residents of states with different rules.

**A4 stays open for subnational work.** Use 2025 World Bank populations as a proxy for
where national scores moved. [A2](2027.md#a1-and-a2--movement-in-the-table) identifies
the underlying events. Czechia on 1 January and Grenada on 20 February gained on
possession, cultivation, enforcement and consumption. Together they had **11.03 million**
residents. Count them once, even though four components moved. Ukraine gained an access
point on 11 June (38.98 million residents). Moldova lost a sharing point on 28 August
(2.38 million). Residence counts include children and people ineligible for a medical
programme. Displacement and territorial coverage are particular concerns for Ukraine.
A count of individual beneficiaries would need eligibility, uptake and state-level data.

## Counting people

### C2 · Half the headcount rests on older data or a substitute

**Keep as a source audit.** Select the last row for each ranked country and check against
the exported count. The 195 populated counts sum to about 234.54 million. They apply
a variety of age bands and survey years to mostly recent population estimates. Their
sum is an inventory of our own estimates. UNODC estimates worldwide use separately.

| Latest observation | Countries | Sum of stored user counts, millions | Approximate age match |
|---|---:|---:|---:|
| 2020 onwards | 46 | 118.43 | 20 |
| 2015–19 | 35 | 76.84 | 13 |
| 2010–14 | 15 | 6.86 | 5 |
| Before 2010 | 57 | 22.77 | 36 |
| Regional substitute | 43 | 9.64 | 0 |

Taiwan has an observation in the oldest group and no count. Survey periods use the
ending year here. The last column counts rows flagged for a split or assumed age
band. The substitute group uses ages 15–64 by design, with no measured age band.

**49.5%** of the summed counts come from before 2020 or from regional substitution.
The 46 recent WDR rows cover places with only 1.55 billion of 7.87 billion residents
in the fixed 2020 population, leaving 6.32 billion outside that comparison.
Requiring a household survey, no adjustment flag and no approximate age match leaves
23 countries, 391 million residents and 23.45 million estimated users. The US alone
drops out with 58 million because its WDR row has an age adjustment. The difference
between these sums says more about geography and selection than about trends in use.

### C5 · Can a smaller percentage mean more people?

**Keep the arithmetic. Hold the trend claim.** In the [WDR table](../../datasets/unodc-cannabis-use.csv)
select single-year observations labelled 15–64. Multiply prevalence by the same year's
[population aged 15–64](../../datasets/wb-population-by-age.csv) and divide by 100.
Compare adjacent eligible readings in each country. The implied counts below are
rounded here to the nearest hundred. They are reconstructions using today's historical
population series. National statistical offices may have used different totals.

Of 186 intervals in 64 countries, prevalence fell in 71. The implied count rose in
five of those. Requiring household surveys with no adjustment code at both ends leaves
121 intervals, 43 falls and **two reversals**. Requiring blank source notes as well
leaves 95 intervals and the same two cases.

| Country | Years | Past-year percentage | Implied people | What matters |
|---|---|---:|---:|---|
| Austria | 2015–20 | 6.4 → 6.3 | 371,900 → 373,200 | The published ranges overlap substantially. |
| Switzerland | 2017–22 | 7.7 → 7.6 | 435,200 → 438,300 | Neither row provides bounds. |
| Latvia | 2011–15 | 4.0 → 4.2 | 55,400 → 54,300 | The reverse case. The population aged 15–64 shrank. |

The most dramatic apparent rise, Pakistan from 3.22 to 4.28 million in 2000–12,
fails the method check. The sources differ and neither row gives a method code.
The [2012 study](https://css.unodc.org/documents/data-and-analysis/statistics/Drugs/Drug%20use/Drug_use_in_Pakistan_2013.pdf#page=9)
itself estimated about four million. Egypt and Saint Lucia involve school-based
estimates. Even the two household cases turn on a tenth of a percentage point.
Obtain unrounded rates and survey uncertainty before claiming an actual increase.

### C6 · Who could answer the question?

**Partial.** The four rows behind the two surviving increases all say HHS. The
[national methods](../../datasets/cannabis-survey-coverage.csv) reveal differences
that code cannot show. These are survey-level comparisons matched by country and
year. The WDR source labels alone cannot prove identical questionnaires.

- Austria used interviews and online forms in [2015](https://jasmin.goeg.at/id/eprint/694/1/bev%C3%B6lkerungserhebung_substanzen_2015_forschungsbericht.pdf#page=5)
  and only an online panel in [2020](https://jasmin.goeg.at/id/eprint/1881/1/Repr%C3%A4sentativerhebung%20zu%20Konsum-%20und%20Verhaltensweisen%20mit%20Suchtpotenzial%202020.pdf#page=28).
  Both exclude people without fixed addresses and people unable to understand the
  questions. The 2020 report reverses its participation percentages between the
  summary and methods. Keep the 5,963 first-wave and 3,289 repeat respondents
  separate. The second group came from the first.
- The Swiss Health Survey drew 43,769 people in [2017](https://dam-api.bfs.admin.ch/hub/api/dam/assets/6426300/master#page=26)
  and 60,651 in [2022](https://dam-api.bfs.admin.ch/hub/api/dam/assets/28625352/master#page=26).
  Participation fell from 51% to 36%. The survey covered private households,
  using German, French and Italian. [Switzerland's national monitor](https://ind.obsan.admin.ch/en/indicator/monam/cannabis-consumption-age-15-64)
  considers cannabis use broadly stable. The full sample ages 15+ includes people
  older than those in this cannabis indicator.

We still lack matching 15–64 census counts outside the frames and evidence of use
among those excluded. Do not inflate estimates by the inverse of participation.

## Both sides of a reform

### C3, D3 and F3 · How many reforms have three distinct measures?

**Investigate Czechia and Croatia.** Both recorded more use or possession offences
in the following years. In Czechia both surveys moved down. In Croatia both moved up.
That is an interesting difference between the two histories. The reporting systems,
ages and timing prevent an estimate of what the laws caused.

| Possession score rose | Past-year use, ages 15–64 | Ever used, students aged 15–16 | Annual recorded offences, mean of three years each side |
|---|---|---|---|
| Czechia, 2010 | 15.2% in 2008 → 9.2% in 2012 | 45.1% in 2007 → 42.3% in 2011 | 123 → 394 |
| Croatia, 2013 | 5.0% in 2012 → 7.9% in 2015 | 17.5% in 2011 → 21.5% in 2015 | 3,728 → 4,876 |

The [Czech national report](https://www.euda.europa.eu/system/files/publications/939/CzechRepublic_2011.pdf#page=11)
dates the new code to 1 January 2010 and describes separate treatment for cannabis.
[Croatia's change](https://www.euda.europa.eu/node/2573_en) took effect on 1 January
2013. Small-quantity possession for personal use moved to the misdemeanour system.
The [Croatian national report](https://www.euda.europa.eu/system/files/publications/992/Croatian%20National%20Report%202014.pdf#page=142)
explicitly changes how it compares criminal offences. Check which administrative
records entered each EUDA series. Both general-population pairs also switch source
labels. Obtain the actual questionnaires and field dates before comparing prevalence.

**C3.** Start with 64 country-years since 1995 with a recorded increase in possession
from the previous year and a dated score event. Some reforms change several components.
Keep event IDs together. Exclude the two US state waves and the UK change because the
UK use survey covers England and Wales. This leaves 61 candidate years, including
changes too recent to observe afterwards.

Take the nearest same-age pair in the WDR past-year series, minimising elapsed time.
Require a single year on each row. Omit the change year and first year afterwards
so that past-year recall is less likely to cross the change. Allow up to three or
five years either side, inclusive. These are checks on year labels. Actual fieldwork
and question wording still need review.

| Window | Pairs among 61 | Both household, no adjustment | Events with the entire window inside 2000–24 | Pairs among those |
|---|---:|---:|---:|---:|
| Three years | 9 | 8 | 38 | 7 |
| Five years | 12 | 10 | 26 | 10 |

Only Czechia, Croatia and Italy also have complete three-year offence windows and
the required school waves. **Exclude Italy** from the comparison above. The row
labelled 2013 says the data refer to 2013–14. The change was in February 2014.
The five-year comparison also flags Georgia, where the earlier observation falls
in the year of a different possession gain. See `C3_D3_F3` for all three candidates.

**D3.** Seven possession gains fall within 2007–24 in countries in the
[EUDA offence series](../../datasets/euda-cannabis-use-offences.csv). Germany 2024
and Luxembourg 2023 have insufficient follow-up. Omit the event year. Require
continuous years and exclude known reporting breaks in Greece, Portugal and Slovenia.
Compare the means before and after. Rate changes use each year's all-age population.

| Country and year | Two years each side | Three years each side | Three years per 100,000 |
|---|---:|---:|---:|
| Czechia 2010 | +167% | +220% | +216% |
| Croatia 2013 | +17% | +31% | +35% |
| Italy 2014 | −5% | −0.3% | −0.2% |
| Malta 2015 | +70% | +99% | +82% |
| Malta 2021 | −89% | −94% | −95% |

Malta is the better question for D3 alone. Why did two changes in the same country
point in opposite directions? The [national report](https://familja.gov.mt/wp-content/uploads/2024/02/National-Report-Drugs-2023.pdf#page=12)
describes the move to an administrative channel in 2015. The
[2025 report, tables 2.9–2.10](https://familja.gov.mt/wp-content/uploads/2026/07/ndau-2025-National-Report-EN.pdf#page=35)
gives annual tribunal totals across drugs and a pooled substance breakdown. Neither
provides annual cannabis tribunal counts. Keep those totals separate from police data.

**F3.** Use actual [ESPAD years](../../datasets/espad-cannabis-lifetime-trend.csv),
including the three late 2008 observations. Exclude Bavaria, omit waves in a change
year, take the last two earlier waves and the first later one. Nine of 15 candidates
qualify. In four, lifetime use was already declining. It then rose in Croatia, Italy
and Malta around its 2015 change, and was flat in Malta around 2021. Neither of the
two cases with a subsequent decline, Czechia and North Macedonia, had a prior decline.
Gaps between waves differ. These students are successive samples and may have first
tried cannabis well before reform.

## What a gram costs

### E1 · The three prices of a Spanish gram

**Keep the currency check.** Of the [ten matched countries](2027.md#e1--the-price-rose-and-the-work-fell),
six used the euro throughout 2014–24. Restrict the inflation calculation to those six
to avoid exchange-rate changes. Compare the mean reported retail price of a gram of
herb, that price divided by national CPI and the price divided by the gross January
monthly minimum wage. All columns show relative change over the decade.

| Country | Euros | After inflation | Share of gross minimum wage |
|---|---:|---:|---:|
| Belgium | −2.1% | −25.6% | −26.2% |
| Malta | +2.2% | −16.8% | −20.7% |
| Netherlands | −5.7% | −28.1% | −32.3% |
| Portugal | −15.1% | −29.9% | −49.8% |
| Slovakia | +10.0% | −22.8% | −48.4% |
| Spain | +34.8% | +9.8% | −23.3% |

Spain alone saw the price outpace inflation, from €4.68 to €6.31 while the CPI rose
from 107.05 to 131.51. The monthly minimum rose from €753 to €1,323. Hold off on
claims about household budgets or actual hours worked. The price series can change
with the product and collection method. [ECB euro adoption dates](https://www.ecb.europa.eu/euro/intro/html/index.en.html)
· [EUDA](https://www.euda.europa.eu/data/stats2026/ppp_en)
· [National CPI](../../datasets/wb-consumer-prices.csv)
· [Gross minimum wages](../../datasets/eurostat-minimum-wages.csv)

### E2 and E4 · Which product changed places?

**Keep Croatia.** In 365 country-years across 26 countries with both prices, require
two consecutive years with herb cheaper and two immediately following years with resin
cheaper, or vice versa. Eight switches survive in six countries. Only four survive a
further €0.50 minimum absolute gap in all four years. Belgium's 2008 switch includes
a two-cent gap. Malta's 2009 herb price of €70 needs source verification.

Croatia's herb minus resin price per gram was +€5, +€4, −€3 and −€2.50 in 2018–21.
[Resin tested higher in THC](../../datasets/euda-cannabis-potency.csv) in all four
years. Herb accounted for at least 93% of combined reported seizure weight each year,
including when it was more expensive.

[UNODC weights](../../datasets/unodc-cannabis-seizures.csv) overlap both prices
in 143 country-years across 20 countries. In 90 of 136 untied observations, the
heavier haul was the cheaper product. With two positive weights this becomes 85
of 131. Just two price switches have all four years of seizure data. Croatia's
weight leader stayed the same. In Belgium herb overtook resin by weight in 2018,
a year after the price switch. That is too little evidence for a general sequence.
We can compare mass here. Frequency requires incident counts.

### L5 · One seizure reverses Malta's result

**Keep as a documented exception.** [National tables](../../datasets/malta-cannabis-seizures.csv)
give 13 resin seizures weighing 1.497 kg in 2023 and 20 weighing 4,315.655 kg in 2024.
One 2024 Freeport seizure accounted for **99.64% of the resin weight**. The other
19 weighed 15.655 kg together. Herb weighed 213.861 kg across 88 seizures. Resin's
share of the two weights goes from **95.3% to 6.8%** when that single seizure is
removed. The remainder still exceeded 2023. No assumption about destination is needed.

The EUDA mean THC reading for resin was 16% in both years, one study each.
These readings cannot establish local supply or consumption. Route totals and
counts reconcile with the national tables, and national weights round to the UNODC
figures. The exception is 2022, where the national table repeats 156.67889 kg for
both products and UNODC gives 157 kg and 0 kg. We keep the 42 and three seizures
respectively and withhold the questionable resin weight. Never add a tracker story
to the annual total.

[2023 report, table 2.1](https://familja.gov.mt/wp-content/uploads/2024/02/National-Report-Drugs-2023.pdf#page=18)
· [2024 report, table 2.2](https://familja.gov.mt/wp-content/uploads/2025/03/NDR-2024-Response-2025-EN.pdf)
· [2025 report, tables 2.4–2.5](https://familja.gov.mt/wp-content/uploads/2026/07/ndau-2025-National-Report-EN.pdf#page=30)

### E3 · A stable price can conceal a different product

**Investigate Italian resin.** Five years apart, look for a price within 5% of
the earlier value and mean tested THC at least three percentage points apart.
Repeat both rules with three-year means centred on each endpoint and require the
same direction of THC change. No missing years are allowed in either average.

| Product | Eligible intervals | Initial hits | Hits with both three-year means | Still qualify |
|---|---:|---:|---:|---:|
| Herb | 177 | 15 | 10 | 6 |
| Resin | 164 | 20 | 15 | 10 |

Italian resin went from €11.08 to €11.60 per gram between 2017 and 2022. Mean THC
rose from 15.5% to 28.95%. With smoothing, the price rose by 2.88% and THC by
12.74 percentage points. The source lists one price study at each endpoint and
one then two potency studies. Sample sizes and whether these were the same products
remain unknown. Intervals overlap. Count each country only once in any country tally.

### E6 · Canada collected more even when the survey levelled off

**Keep the two clocks visible.** In calendar years 2021–24 the share of past-year
consumers naming a legal purchase as their usual source was 64%, 69%, 73% and 72%.
For fiscal years starting each April, public revenue rose from C$1.613 billion in
2021/22 to C$2.486 billion in 2024/25. Taxes accounted for 80.5%, 78.5%, 78.9% and
79.2%. Provincial authorities' net income accounts for the rest. Excise is already
inside taxes. Revenue still rose about 12% in the final interval. Usual source says
nothing about how much each person bought. [Health Canada](https://health-infobase.canada.ca/cannabis/)
· [Statistics Canada table 10-10-0165-01](https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1010016501)

## Who was measured?

### F2 · Similar access, opposite answers by sex

**Investigate the gap.** In [ESPAD's 2024 availability table](../../datasets/espad-2024-cannabis-availability.csv)
boys more often reported easy access in 33 of 37 samples. The largest positive gap
was 9.62 percentage points in the German sample. The largest negative gap was 5.83
in Malta. Among pairs with overall responses within two points and opposite gaps,
the largest separation is Montenegro and Malta.

| Sample | All | Boys | Girls | Boys minus girls |
|---|---:|---:|---:|---:|
| Montenegro | 28.74% | 33.31% | 24.24% | +9.07 points |
| Malta | 30.26% | 27.40% | 33.23% | −5.83 points |

There were 23 such pairs. These are published group estimates. Check sample frames,
weights and standard errors before attaching importance to any extreme. Do not
reconstruct totals by averaging the two groups.

### F5 · A decline depends on where the comparison starts

**Keep both time horizons.** In the [ESPAD trend series](../../datasets/espad-cannabis-lifetime-trend.csv),
give each participating geography one vote. Group the 2008 responses of Moldova,
Montenegro and North Macedonia with the 2007 wave. The German trend series covers
Bavaria. Include the Faroe Islands as their own participating geography.

| First wave | All participants then | Same places every wave | Mean then → 2024, changing participants | Mean then → 2024, fixed places |
|---|---:|---:|---:|---:|
| 1995 | 13 | 12 | 11.49% → 11.69% | 9.43% → 12.48% |
| 2003 | 27 | 26 | 18.07% → 11.69% | 17.95% → 12.55% |
| 2011 | 33 | 29 | 17.02% → 11.69% | 18.18% → 12.37% |
| 2019 | 35 | 35 | 15.64% → 11.69% | 15.64% → 11.63% |

The recent decline survives holding places fixed. The 12 present throughout averaged
9.43% in 1995, 17.89% in 2003 and 12.48% in 2024. The last reading remains above
the first. Changing schools, response rates and coverage within a country can still
matter. This average describes participating places. It cannot stand for the share
of all European students. [ESPAD source tables, figure 32 and table 3b](https://www.espad.org/espad-report-2024)

### G2 and G3 · Does one site decide the result?

Use the [EUDA and SCORE site file](../../datasets/euda-wastewater-cannabis-cities.csv)
for 2011–24. The unit throughout is **mg of THC-COOH per day per 1,000 people served**.
A sampling week can differ from a year. A plant can serve multiple municipalities
or just one part of a city. [EUDA notes on sites and population-normalised loads](https://www.euda.europa.eu/data/repository/drugs-municipal-wastewater-europe-source-data-2025_en)

**G2. Hold the largest ratio.** Match different site names in the same country
in two consecutive years. Require four positive readings. Of 562 such comparisons
in 15 countries, 45 had the same site at least twice as high both years. These
involve 34 distinct pairs. Geneva recorded 217.04 and 188.27 in 2019 and 2020,
against 13.31 and 10.23 at St. Gallen Hofen. The resulting 16- and 18-fold gaps
warrant checks of catchment boundaries, sampling and lab recovery before use.
The St. Gallen reading represents one plant serving about 38,000 people.

**G3. Keep the sensitivity result.** The 439 observations reproduce the
[148 country-year summaries](../../datasets/euda-wastewater-cannabis.csv) to within
0.051 units. A single site accounts for 52 summaries, two sites for 33. In the 62
summaries with at least three sites and only positive readings, **24** move at least
25% when one site is left out. Count each summary once, however many sites matter.

Spain in 2018 had a weighted average of 105.58 and a simple average of 88.62.
Omitting Barcelona reduced the weighted average to 37.83, down 64%. In 2011 omitting
Valencia (3) instead raised it by 74%. The five reported 2018 plant populations
sum to 7.35% of the national population that year. This ratio can double-count people
and include commuters. Leave unique resident coverage unresolved until boundaries
are checked. See also [G1 on a changing set of sites](2027.md#g1--the-missing-city).

### G4 · Three Dutch sites over seven years

**Keep only with the omission check.** Match adjacent survey years that also have
wastewater records. Keep survey age labels fixed, omit the UK and retain positive
site readings at both ends. Freeze each site's weight at the start of the interval.
In 15 of 28 intervals across 11 countries the two measures moved in opposite
directions. Excluding the Netherlands reduces that to nine of 22. Some intervals
last several years and several observations reuse the same sites.

For 2018–24, only the Netherlands has an annual household series with one age band,
no adjustment codes and at least two continuously measured positive sites. Keep
Amsterdam, Eindhoven and Utrecht at their 2018 weights throughout.

| Year | Past-year use, ages 15–64 | Three-site load |
|---|---:|---:|
| 2018 | 9.6% | 188.11 |
| 2019 | 9.3% | 193.73 |
| 2020 | 10.1% | 191.83 |
| 2021 | 10.4% | 130.07 |
| 2022 | 10.2% | 133.04 |
| 2023 | 9.9% | 170.78 |
| 2024 | 8.9% | 218.75 |

All six year-to-year moves point in opposite directions. Omit Amsterdam and that
falls to **three**. Omit Utrecht and it becomes five. Omit Eindhoven and it stays
at six. Several moves are tiny. A national past-year question counts occasional and
frequent use alike. A local sample responds to quantity, timing, visitors and lab
conditions. The evidence cannot establish underreporting. Verify sampling weeks,
pandemic disruptions and uncertainty before pursuing the national comparison.
[Trimbos on the survey endpoint](https://www.trimbos.nl/actueel/nieuws/europees-drugsrapport-2026/)

## What else survived?

### H4 · Publishing about cannabis and hosting studies

Of 196 ranked countries, 100 have positive [OpenAlex counts](../../datasets/openalex-cannabis-papers.csv)
in all five complete years 2021–25. Only 47 have both those figures and five explicit
[ClinicalTrials.gov rows](../../datasets/clinicaltrials-cannabis.csv). Of the 23 with
at least 300 papers in that overlap, eight had two or fewer recorded study starts.

**Investigate Colombia, Japan and South Korea.** Each has five explicit zeroes for
starts, alongside 341, 334 and 352 papers respectively. Per million 2020 residents
these are 6.74, 2.64 and 6.79 papers over five years. India has 1,167 papers and two
starts, or 0.83 papers per million. Nigeria's 355 papers come with missing trial
rows, so leave it out. Count actual starts only, never cumulative totals. Check local
trial registers and the subjects of the papers before calling this a medical research gap.

### I1 · Disapproval hides two different answers

**Keep Pew's answer choices.** In [25 samples](../../datasets/pew-marijuana-morality-2026.csv)
fielded in early 2025, 18 pairs were within two points on disapproval. The largest gap
on “not a moral issue” among them was between Germany and the US.

| Sample | Unacceptable | Acceptable | Not a moral issue | Respondents | 2025 CFI |
|---|---:|---:|---:|---:|---:|
| Germany | 25% | 31% | 42% | 1,006 | 43.5 |
| United States | 23% | 24% | 52% | 3,605 | 33.5 |

Other answers account for the remainder. Neither national score changed during
fieldwork in our history. US states differ. These responses cannot stand in for
support for legalisation. Check survey design and sampling error before ranking gaps.
[Pew question 17g](https://www.pewresearch.org/wp-content/uploads/sites/20/2026/03/pr_2026.03.05_international-morality_topline.pdf)

### I3 · Opposite directions for a decade?

**Hold the decade claim.** Among 174 countries with [V-Dem](../../datasets/vdem-civil-liberties.csv)
and recorded CFI figures every year from 2015 through 2025, 46 had changes in
opposite directions. Require at least five CFI points and 0.05 civil liberties
points. Only Argentina (+6, −0.054), Mexico (+9.5, −0.064) and the US (+10, −0.127)
remain. Move the endpoint back to 2024 and only Mexico of these three still clears
both cutoffs. The CFI gains were discrete steps. None of the three civil liberties
series declines every year. These are size cutoffs only.
Retrieve V-Dem's uncertainty estimates before selecting cases.

### J1 and J5 · Would a birthday or a return to the same score tell the whole story?

**J1. Keep the same places.** Require recorded values at all four dates. This
retains 186 of 196 ranked countries. At the ends of the years when people born
in 1960, 1980 and 2000 turned 18, the means were 9.67, 9.85 and 11.80. The
same countries now average 13.56. Relative to 1978, 83 are higher, 32 lower
and 71 unchanged. Mean possession rose from 0.99 to 1.49 out of ten. Sharing
moved from 0.73 to 0.78. These are reconstructions for present-day territories.
They assume no migration and say nothing about the actual local age threshold.

**J5. Keep the British example.** Find the last year at a score and the first
return after at least one different year. Break at missing or modelled years.
There were 24 returns, five with changed components and nine that travelled
at least five points from the starting score. The UK returned to 15 after
52 years, from 1966 to 2018. Enforcement fell from four to three and access rose
from zero to two. Consumption was one at both ends. In 2004 the score reached
19.5, a 4.5-point detour. The [underlying history](../../changes.yaml) gives the
events. Use the panel's half points for this comparison because the history CSV
rounds that 2004 score to 20. The longest return with a swing of at least five
points is Estonia's 1973–2019 spell. Check the change in sovereignty and
historical coverage before selecting it.

### K2 · The limits of the book comparison

**Drop a league table of travelling words.** The 196 ranked profiles have 60
cited word records with an explicit atlas link, covering 24 entries across 27
countries. [Hashish](../../culture/language/hashish.md) has nine country links
and eight distinct language labels, several of which are varieties of Arabic.
Those labels cannot be counted as eight distinct languages.

Only six records match one of the 24 [corpus and term pairs](../../datasets/ngram-cannabis-words.csv)
by exact language label and spelling after Unicode normalisation and case folding.
They cover just three atlas entries. The Russian spelling гашиш appears in our
Kyrgyzstan profile and has 222.06 occurrences per billion words in the 2022 Russian
corpus. It tells us nothing specific about Kyrgyz readers. Exclude ambiguous plant
and fibre terms from claims about drug use. A better question for K1 is how a
single documented spelling changed in one language.

### K4 · A news peak and a publication peak

**Keep Canada as a case, drop a global lag.** In 2017–25, 42 countries have a
[news share](../../datasets/gdelt-cannabis-news.csv) and a positive paper count
every year with a unique maximum for each series. Nineteen have a dated
score-changing event. Eight have a news maximum in one of those years, two have
a publication maximum then. The groups overlap. Canada peaks in news in 2018 and
papers in 2021. Germany peaks in both in 2024.

Daily counts for 2017, 2023 and 2025 are 363, 364 and 348. Restricting to years
with at least 365 reported days leaves six years, 45 eligible countries and 18 with
an event. The counts again come to eight and two, with different members. GDELT
measures a country's coverage as a share of all indexed news worldwide. OpenAlex
uses author affiliations. Neither counts work about a particular reform.

### L2 · Fibre to seed, or a change in reporting?

**Hold the conversion claim.** [FAOSTAT](../../datasets/faostat-hemp.csv) gives
both area figures in 513 country-years across 16 countries. Require two consecutive
years on either side of a switch. Of six changes in which output had more hectares,
three went from fibre to seed. These were France in 1984, Romania in 2007 and Russia
in 2017. Every one involves an estimated or imputed area. No matching hemp event
appears in our dated national history within those four-year windows. The separate
tonnage comparison has eight switches. Romania and Russia switch to seed by weight
in 2009 and 2018 respectively. Those different dates and the source flags matter.
Areas can overlap, and tonnes of two different products do not measure profitability.

## Reproduction

The snapshot uses the working tree (including concurrent changes) at `cbd4cf7c`
on 24 December. The updated San Marino history adds a 2023 possession gain compared
with the early-morning calculation. This is a revision to the record. Use the
[input manifest](inputs-2026-12-24.json) to check the actual files. It contains
SHA-256 hashes for 29 CSVs and for the selected, ordered tuples of profile ID,
atlas link, language and word read by Node. The annual code uses Python's standard
library and the repository's existing Node dependencies. It reads local data only.

```sh
node scripts/build-pages.mjs data/scores.csv data/panel.csv data/history.csv
python3 -B docs/annual-report/check_joins.py .cache/page-review/data C3_D3_F3 G4_fixed L5
python3 -B docs/annual-report/check_joins.py .cache/page-review/data sha256 | diff -u docs/annual-report/inputs-2026-12-24.json -
python3 -B docs/annual-report/check_joins.py > .cache/annual-2027-joins.json
```

An existing full build works with `dist/data` as the first argument. With no question
IDs [the script](check_joins.py) writes all case tables and diagnostics to standard
output. A changed hash calls for comparing the inputs before reusing a result.
The [first checks](2027.md#reproduce-the-checks) have their own dated hashes.
Use the [data guide](data.md) and [catalogue](../../datasets/datasets.yaml) for source
files, extraction notes, definitions and reuse terms. No analysis here changes scores.

The thresholds in these notes are exploratory. Before choosing a headline, check
the source documents for the individual cases, repeat the comparison with the
final year-end export and record any changes in coverage or interpretation.
