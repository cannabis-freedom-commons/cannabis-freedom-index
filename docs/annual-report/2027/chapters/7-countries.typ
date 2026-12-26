#import "../theme.typ": *
#let by = data.countries.map(c => (c.id, c)).to-dict()
#let moved = data.moved26.map(m => (m.id, m.to - m.from)).to-dict()
#let per = calc.ceil(data.az.len() / 4)
#let pale = rgb("#77756c")

#let listing(ids) = {
  set text(size: 8.2pt)
  set par(leading: 0.4em)
  let head(t) = text(size: 7.8pt, weight: 600, t)
  table(
    columns: (49mm, 17mm, 8.6mm, 9mm, 9.4mm, 8.6mm, 8.6mm, 10.4mm, 1fr, 12mm), inset: (x: 0mm, y: 0.92mm),
    align: (x, y) => (if x in (0, 1, 8) { left } else { right }) + horizon,
    stroke: (x, y) => (bottom: if y == 0 { 0.5pt + ink } else { 0.3pt + faint }),
    table.header(head[Country], head[Score], head[Have], head[Grow], head[Share], head[Use], head[Get], head[Police], pad(left: 4mm, head[One gram in public]), head[10 years]),
    ..ids.map(id => {
      let c = by.at(id)
      let (have, grow, police, share, use, get) = c.freedoms
      let (label, style) = answers.at(c.gram)
      if id == "IR" { label = "Fine and lashes" }
      if id in data.gram.milder { label += "*" }
      (
        { link(site + "/country/" + lower(id) + "/", text(weight: if c.legal { 600 } else { 400 }, fill: if c.legal { green } else { ink }, c.name)); if id in moved { h(1.6mm); text(size: 7.2pt, weight: 600)[#signed(moved.at(id)) in 2026] } },
        grid(columns: (8mm, 1fr), align: horizon, text(weight: 600, one(c.score)), if c.score > 0 { rect(width: 9mm * c.score / 60, height: 1.4mm, radius: (right: 0.4mm), fill: if c.legal { green } else { ink }) }),
        ..(have, grow, share, use, get, police).map(v => text(fill: if v == 0 { pale } else { ink }, one(v))),
        pad(left: 4mm, { answer-dot(style, r: 0.95mm); h(1.4mm); label }),
        text(fill: if c.change > 0 { green } else if c.change < 0 { ink } else { pale }, weight: if c.change == 0 { 400 } else { 600 }, signed(c.change)),
      )
    }).flatten(),
  )
}
#let legend = small[Score out of 100. The six freedoms run from 0 to 10, and more points for police mean people are left alone more. #text(fill: green, weight: 600)[Green]: legal. “One gram in public” is the most the law allows for a first offence. \*In practice, normally a fine or no case. “10 years”: change in the score since the end of #data.decade.from.]

#sheet("countries", [Every country], [Every country, A to Z], lead: none, gap-after: 3mm)[
  #legend
  #v(1.5mm)
  #listing(data.az.slice(0, per))
]
#for k in range(1, 4) {
  let ids = data.az.slice(k * per, calc.min((k + 1) * per, data.az.len()))
  pagebreak()
  text(size: 8.6pt, weight: 600, fill: green)[Every country]
  h(3mm); text(size: 8.6pt, fill: soft)[#by.at(ids.first()).name to #by.at(ids.last()).name]
  rule(strong: true, above: 2.6mm, below: 4mm)
  legend
  v(1.5mm)
  listing(ids)
  if k == 3 { v(1fr); small[This report counts #data.counts.ranked countries. Territories and disputed places have #out(site + "/")[their own profiles]. Each name links to the full profile with its sources. We give no places in a ranking, because they depend on small judgements (#see("sure", [page #page-of("sure")])).] }
}
