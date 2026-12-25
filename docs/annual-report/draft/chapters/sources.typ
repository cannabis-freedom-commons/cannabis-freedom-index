#import "../theme.typ": *
#let data = json("../data/report.json")
#serif(34pt)[Method]
#v(7mm)
#{
  let q(t, body) = grid.cell[#text(weight: 600, t)\ #body]
  set par(leading: 0.72em, spacing: 0.9em); set text(size: 9.2pt)
  grid(columns: (1fr, 1fr), column-gutter: 10mm, row-gutter: 9mm,
    q([The score], [Each country gets 0 to 10 points for six freedoms. They count towards a total of 100: possession 25, growing 25, enforcement 20, sharing 10, use 10 and access 10. We score national law for an adult and what we know of how it is applied.]),
    q([Which countries], [This report counts #data.counts.ranked countries. Territories and disputed places have their own profiles on the site and are left out of the counts here.]),
    q([What counts as legal], [We call a country Legal when adults may legally possess cannabis, within limits. The United States is missing because federal law still bans it, whatever a state allows.]),
    q([Past years], [Scores for earlier years are worked out from the dated changes in our history, so they describe today’s countries looking back. A new find in the archives can change them.]),
    q([One gram], [The case is an adult with one gram of herbal cannabis in public, on a first offence. We took the most the written law allows, from each country’s penalty table. Where the table did not answer the question, we read the law or profile by hand.]),
    q([Executions], [We counted cases with a date and a source that names cannabis, and list them all after the country table. #data.world.death countries in our data have a law that allows death for a cannabis offence. Harm Reduction International keeps its own list for all drugs. The two lists share 27 countries.]),
    q([What is missing], [Rules of single states, regions and cities, the price of legal cannabis, and how often police act. Three of the recent falls in chapter 1, in Ecuador, Georgia and Thailand, rest mainly on press reports and legal guides.]),
    q([Check it yourself], [Every score, change and source is at #link(site + "/data/")[cannabisfreedom.fyi/data]. If you find a mistake, please tell us. Figures in this draft are provisional and will be run again after 31 December.]),
  )
}

#pagebreak()
#serif(34pt)[Sources]
#v(6mm)
#columns(2, gutter: 10mm, {
  set par(leading: 0.5em, spacing: 0.62em); set text(size: 7.2pt)
  let head(t) = block(above: 6mm, below: 2.5mm, breakable: false, sticky: true, serif(14pt, t))
  let entry(t, ..links) = block(breakable: false, above: 1.05em, { text(weight: 600, t); for (title, url) in links.pos() { block(above: 0.55em, link(url, text(fill: soft, title))) } })
  let events(ch) = context {
    let seen = ()
    for m in query(<ev>) { let (c, id) = m.value; if c == ch and id not in seen { seen.push(id) } }
    for id in seen.sorted(key: i => data.events.at(i).date) { let e = data.events.at(id); entry(e.title, ..e.sources.map(s => (s.title, s.url))) }
  }
  let set-(f) = "https://cannabisfreedom.fyi/datasets/" + f + "/"
  head[1 · Where the world stands]
  entry([Scores, averages and yearly changes], ("Cannabis Freedom Index, scores and yearly panel", site + "/data/"))
  entry([How many people live in each country], ("World Bank, total population, mostly 2025", "https://data.worldbank.org/indicator/SP.POP.TOTL"))
  events(1)
  head[2 · What changed in 2026]
  events(2)
  head[3 · What does “legal” mean?]
  for r in data.rows { entry(r.name, ..r.sources.map(s => (s.title, s.url))) }
  entry([Driving limits],
    ("Canada: Blood Drug Concentration Regulations", "https://laws-lois.justice.gc.ca/eng/regulations/SOR-2018-148/section-1.html"),
    ("Czechia: regulation 41/2014", "https://www.zakonyprolidi.cz/cs/2014-41"),
    ("Germany: Road Traffic Act, section 24a", "https://www.gesetze-im-internet.de/stvg/__24a.html"),
    ("Luxembourg: health ministry guidance", "https://santesecu.public.lu/en/support/faq/cannabis.html"),
    ("Malta: Act II of 2026", "https://legislation.mt/eli/act/2026/2/eng/pdf"),
    ("Uruguay: decree 120/014, article 41", "https://impo.com.uy/bases/decretos-originales/120-2014/41"))
  events(3)
  head[4 · What prohibition costs people]
  entry([One gram in #data.counts.ranked countries], ("Penalty tables of the Cannabis Freedom Index country profiles", site + "/data/"))
  entry([Cannabis use offences in Europe], ("EU Drugs Agency, Statistical Bulletin 2026, drug law offences, table DLO-03-2-0", "https://www.euda.europa.eu/data/stats2026/dlo_en#displayTable:DLO-03-2-0"))
  entry([Hashish and herbal cannabis in Bangladesh], ("Narcotics Control Act 2018", "https://bdlaws.minlaw.gov.bd/act-print-1276.html"))
  entry([Tickets and minimum wages],
    ("Jamaica: Dangerous Drugs Act fact sheet, Ministry of Justice", "https://moj.gov.jm/sites/default/files/pdf/Dangerous%20Drugs%20Act%20Fact%20Sheet%20Booklet.pdf#page=3"),
    ("Jamaica: minimum wage of J$17,000 a week", "https://jis.gov.jm/minimum-wage-moves-to-17000-up-from-16000/"),
    ("Barbados: police explanation of the cannabis notice", "https://gisbarbados.gov.bb/blog/police-official-clarifies-cannabis-legislation/"),
    ("Barbados: minimum wage from January 2026", "https://gisbarbados.gov.bb/blog/minimum-wage-increases-in-effect-from-january-21-2026/"),
    ("Palau: National Code, title 34", "https://palaulaw.gov.pw/pnc/34"),
    ("Palau: ILO employment guide, 2026", "https://www.ilo.org/sites/default/files/2026-05/ilo%20-%20Employment%20Guide%20%20for%20Migrant%20Workers%20and%20Employers%20Republic%20of%20Palau%20A4%202026-05-13.pdf#page=24"))
  entry([Death penalty laws for all drugs], ("Harm Reduction International, The Death Penalty for Drug Offences 2025", "https://hri.global/wp-content/uploads/2026/03/HRI-GO-Death-penalty-drugs-2025-FINAL.pdf"))
  events(4)
  head[5 · Three surprising comparisons]
  entry([General freedom and income], ("Cato Institute and Fraser Institute, Human Freedom Index 2025", "https://www.cato.org/human-freedom-index/2025"), ("World Bank, GDP per person", "https://data.worldbank.org/indicator/NY.GDP.PCAP.PP.KD"))
  entry([Swedish rules on use], ("Our profile of Sweden, with sources", site + "/country/se/"))
  entry([Prices and wages in Spain], ("EU Drugs Agency, Statistical Bulletin 2026, retail prices", "https://www.euda.europa.eu/data/stats2026/ppp_en"), ("Eurostat, monthly minimum wages", "https://ec.europa.eu/eurostat/databrowser/view/earn_mw_cur/default/table"), ("World Bank, consumer price index", "https://data.worldbank.org/indicator/FP.CPI.TOTL"))
  entry([Seizures in Malta], ("National Report on the Drug Situation 2025", "https://familja.gov.mt/wp-content/uploads/2026/07/ndau-2025-National-Report-EN.pdf#page=30"))
  head[6 · What to watch in 2027]
  events(6)
})
