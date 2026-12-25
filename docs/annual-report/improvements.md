# How to make the report better and more usable

Research of 25 December 2026. It compares the draft (33 pages, about 8,000 words) with how other
indexes are built, checked and used. Ranked by what each step adds before the January release.

## What we tested on our own data

**Done on 25 December:** numbers 1 to 4 are in the draft and on the web page. The draft also has a table of every ranked country, and it now opens with people: six in ten live where one gram can mean prison. The one-gram count was read again from the laws and went from 124 to 130 countries.

Run `node docs/annual-report/check_weights.mjs` after a site build. It rescores the 196 countries under
1,000 random sets of weights per setting.

| Question | Result |
|---|---|
| Does the order survive other weights? | Yes. With each weight moved by up to half, the rank correlation is 0.995 (median). |
| Do Canada and Uruguay stay on top? | With weights moved by up to half, both stay in the top three every time, and Canada is first in 85% of the sets. With completely random weights, neither falls below fifth. |
| Are middle ranks safe to quote? | No. 171 of 196 countries share their score with another. Two more points move a typical country up 7 places, and one country up 39. China, 109th, lands between 82nd and 142nd in 90% of the sets when weights move by up to half. |
| Does "reform has slowed" depend on the weights? | No. It held in all 2,000 sets. |
| Does it depend on small changes? | Partly. See below. |

| Changes counted | 2017–19 | 2024–26 |
|---|---|---|
| All | 40 up, 4 down | 11 up, 10 down |
| 2 points or more | 20 up, 4 down | 8 up, 7 down |
| 5 points or more | 8 up, 2 down | 4 up, 3 down |
| 10 points or more | 6 up, 0 down | 3 up, 1 down |

The direction holds at every size. The gap gets smaller, and the large changes are few.

## Before release

1. **Say who made it and how.** The PDF had no authors, funding, contact, licence, suggested citation or
   correction policy. It also didn't mention AI, although [the about page](../../src/pages/about.astro)
   promises that machine help is disclosed. One page fixes all of this.
2. **Print the test above in the method chapter.** The OECD and JRC handbook asks for a robustness check of
   an index's weights and choices. The authors of a 2025 study of the Global Drug Policy Index did one with
   random weights. Few readers will run ours, but a critic will ask for it.
3. **Give the slowdown its second number.** Add "counting only changes of two points or more, 20 rises
   became 8, and 4 falls became 7". It answers the obvious objection.
4. **Stop at the top of the ranking.** Name ranks for about the first 15 countries. Below that, give the
   score and a band ("under 10"), never "109th". Say how many countries share a score.
5. **Add one page that stands alone.** Eight findings, one chart, the citation and a link. Reviews of policy
   briefs recommend one or two pages with a way to the detail behind them.
6. **Put the whole text on the web.** The new page has the findings but not the full chapters. Nielsen Norman
   Group and the UK government's digital service both advise web pages first and PDF second. Give each
   finding its own address, so an article can link to the claim it quotes.
7. **Offer each chart as a picture and as data.** A download link for PNG, SVG and CSV under every chart, with
   the source printed in the picture. Our World in Data works this way.
8. **Freeze the data behind the edition.** Keep `scores-2027.csv`, `panel-2027.csv` and the one-gram and
   execution tables unchanged next to the report. The live files will move on, and then nobody can check it.
   A Zenodo deposit adds a DOI for each edition and one for the series. That needs the owner's account.

## For the launch

9. **Give journalists the data early.** In Cision's 2026 survey of 1,899 journalists, 47% wanted more data or
   research from press contacts, 45% early or embargoed access and 42% experts to talk to. Press releases got
   22%. So: a data file, a contact who answers, and a date.
10. **Make a page per country.** The World Justice Project writes a press release for every country it covers.
    We can generate one from the data: score, what changed in 2026, what one gram can bring, three neighbours
    and the sources. For most reporters, that is the story.
11. **Translate the one-page summary** into the site's four other languages. Start with Spanish, Portuguese,
    French and German, and have a speaker read each before release.
12. **Release in the second half of January.** The Corruption Perceptions Index came out on 10 February this
    year. The UN drug commission met on 9–13 March this year. Its 2027 dates were not found, so check them
    and use the country pages again then.

## What the text still lacks

13. **What happens after reform.** The report shows what prohibition costs and says nothing about health. A
    sceptical reader will notice. A review in The Lancet Psychiatry (June 2026) reports little sign of more
    use after decriminalisation or tightly controlled legalisation, and more use and addiction with
    large commercial markets in the US and Canada. Read the paper itself before citing it; only the
    university's summary was read for this note.
14. **What a reader can do.** Three short lists at the end: questions for a reporter, a law checklist for a
    campaigner (possess, grow, share, get, use), and files for a researcher.
15. **One finding too many.** Malta's seizure is the weakest link to freedom. It could move to the website and
    make room for number 13.

## For the 2028 edition

16. **Score a sample twice.** The Global Drug Policy Index study found that trained experts scored the same
    description differently. We have never measured this for our scores. Take 30 countries, have a second
    person score them from the law without seeing ours, and print how often they agree. This would do more
    for trust than any other step.
17. **Outside reviewers.** Freedom House used 134 analysts and 28 advisers for its 2026 edition. Two or three
    named legal readers for the legal countries and the execution chapter would be a start.
18. **Keep a public list of revisions.** Say which past scores changed because the law changed, and which
    because we found a mistake. The World Bank ended *Doing Business* in 2021 after changes to its data
    that did not follow its published method.
19. **Return to the 2027 predictions.** Mark each item in "What to watch" as happened, late or dropped.

## Where the gap is

The other publications found are market reports or cover all drugs. Prohibition Partners sells a review of
14 medical markets. The UN's World Drug Report covers use, supply and trafficking of every drug. The Global
Drug Policy Index scored 30 countries in its first edition. The Cannabis Policy Scale covers US states from
1999 to 2019. We found no free yearly report on cannabis law in every country. This was a short search,
so don't claim "the only one".

## Sources

- OECD and JRC, [Handbook on Constructing Composite Indicators](https://www.unescap.org/sites/default/files/JRC-OECD_Handbook%20Composite%20Indicators.pdf) (2008)
- Bewley-Taylor and others, [validity and reliability of the Global Drug Policy Index](https://idpc.net/publications/2025/07/comparing-drug-policies-an-assessment-of-the-validity-and-reliability-of-the-global-drug-policy) (2025), abstract
- Doemeland and Trevino, [Which World Bank Reports Are Widely Read?](https://ideas.repec.org/p/wbk/wbrwps/6851.html) (2014), abstract: more than 31% of the policy reports were never downloaded
- Cision, [2026 State of the Media Report](https://www.prnewswire.com/content/dam/prnewswire/resources/white-papers/Cision_2026_State_of_the_Media_Report.pdf)
- Human Rights Measurement Initiative, [media kit](https://humanrightsmeasurement.org/media-kit-2024/)
- World Justice Project, [country press releases](https://worldjusticeproject.org/news/wjp-rule-law-index-2025-press-releases)
- Nielsen Norman Group, [PDF: Still Unfit for Human Consumption](https://www.nngroup.com/articles/pdf-unfit-for-human-consumption/)
- Government Digital Service, [Why GOV.UK content should be published in HTML and not PDF](https://gds.blog.gov.uk/2018/07/16/why-gov-uk-content-should-be-published-in-html-and-not-pdf/)
- Our World in Data, [how to use our work](https://ourworldindata.org/how-to-use-our-world-in-data), search extract
- Policy briefs: [scoping review](https://umontreal.scholaris.ca/server/api/core/bitstreams/80480862-1604-4370-ba1b-e3a1a98cfac0/content), search extract
- Zenodo, [DOI versioning](https://support.zenodo.org/help/en-gb/1-upload-deposit/97-what-is-doi-versioning)
- Freedom House, [methodology](https://freedomhouse.org/reports/freedom-world/freedom-world-research-methodology)
- Transparency International, [CPI 2025](https://www.transparency.org/en/press/corruption-perceptions-index-2025-decline-leadership-undermining-global-fight), search extract
- World Bank, [data irregularities statement](https://www.worldbank.org/en/news/statement/2020/08/27/doing-business-data-irregularities-statement), search extract
- University of Bath, [summary of the Lancet Psychiatry review](https://www.eurekalert.org/news-releases/1132109)
- Blanchette and others, [The Cannabis Policy Scale](https://pmc.ncbi.nlm.nih.gov/articles/PMC9756403) (2022), abstract
- Prohibition Partners, [Global Medical Cannabis Market Review 2026](https://prohibitionpartners.com/reports/global-medical-cannabis-market-review-2026), search extract
