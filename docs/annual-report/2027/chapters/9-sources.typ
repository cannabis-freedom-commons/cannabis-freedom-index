#import "../theme.typ": *
#sheet("sources", [Sources], [Sources], gap-after: 2mm)[
  #columns(2, gutter: 10mm, {
    set par(leading: 0.5em, spacing: 0.62em)
    set text(size: 7.8pt)
    let head(t) = block(above: 6mm, below: 2.5mm, breakable: false, sticky: true, serif(14pt, t))
    let entry(t, ..links) = block(breakable: false, above: 1.05em, { text(weight: 600, t); for (title, url) in links.pos() { block(above: 0.55em, link(url, text(fill: soft, title))) } })
    let events(ch) = context {
      let seen = ()
      for m in query(<ev>) { let (c, id) = m.value; if c == ch and id not in seen { seen.push(id) } }
      for id in seen.sorted(key: i => data.events.at(i).date) { let e = data.events.at(id); entry(e.title, ..e.sources.map(s => (s.title, s.url))) }
    }
    head[The question, and where it is legal]
    small[Shown on the pages: the surveys in Canada, Germany and Uruguay, and the laws of Belize, Colombia, Jamaica, the Netherlands, Switzerland and Thailand.]
    for r in data.rows { entry(r.name, ..r.sources.map(s => (s.title, s.url))) }
    entry([Driving limits],
      ("Canada: Blood Drug Concentration Regulations", "https://laws-lois.justice.gc.ca/eng/regulations/SOR-2018-148/section-1.html"),
      ("Czechia: regulation 41/2014", "https://www.zakonyprolidi.cz/cs/2014-41"),
      ("Germany: Road Traffic Act, section 24a", "https://www.gesetze-im-internet.de/stvg/__24a.html"),
      ("Luxembourg: health ministry guidance", "https://santesecu.public.lu/en/support/faq/cannabis.html"),
      ("Malta: Act II of 2026", "https://legislation.mt/eli/act/2026/2/eng/pdf"),
      ("Uruguay: decree 120/014, article 41", "https://impo.com.uy/bases/decretos-originales/120-2014/41"))
    events(1)
    head[2026]
    events(2)
    head[The world]
    entry([Scores, averages and yearly changes], ("Cannabis Freedom Index, scores and yearly panel", site + "/data/"))
    entry([How many people live in each country], ("World Bank, total population, mostly 2025", "https://data.worldbank.org/indicator/SP.POP.TOTL"))
    entry([Changes in sharing and in legal access], ("Dated entries of the history, by country", site + "/history/"))
    events(3)
    head[Punishment]
    entry([One gram in #data.counts.ranked countries], ("Penalty tables of the country profiles", site + "/data/"))
    entry([Death penalty laws for all drugs], ("Harm Reduction International, The Death Penalty for Drug Offences 2025", "https://hri.global/wp-content/uploads/2026/03/HRI-GO-Death-penalty-drugs-2025-FINAL.pdf"))
    events(4)
    head[2027]
    events(6)
  })
]
