#import "../theme.typ": *
#let data = json("../data/report.json")
#let by = data.countries.map(c => (c.id, c)).to-dict()
#let signed(v) = if v > 0 { "+" + one(v) } else if v < 0 { "−" + one(-v) } else { "0" }

// ---------- Every ranked country, from A to Z
#set page(margin: (x: 22mm, top: 17mm, bottom: 20mm))
#block(above: 0mm, below: 6mm, serif(34pt)[Every country, A to Z])<every>
#small[The score is out of 100, and each freedom runs from 0 to 10. A higher number under “Police” means lighter policing. Green: cannabis is legal. “One gram in public” is the most the written law allows for an adult’s first offence; the usual outcome can be much milder. The last column shows how the score changed since the end of #data.decade.from. Territories and disputed places are left out here and have their own pages on the site. Each name links to the full profile.]
#v(1mm)
#{
  set text(size: 7.2pt); set par(leading: 0.4em)
  let head(t) = text(size: 6.9pt, weight: 600, t)
  let top = 0.5pt + ink
  table(
    columns: (39mm, 22mm, 9.6mm, 9.6mm, 9.6mm, 9.6mm, 9.6mm, 10mm, 1fr, 15mm), inset: (x: 0mm, y: 0.76mm),
    align: (x, y) => if x in (0, 8) { left } else if x == 1 { left } else { right } + horizon,
    stroke: (x, y) => (bottom: if y == 0 { top } else { 0.3pt + faint }),
    table.header(head[Country], head[Score], head[Have], head[Grow], head[Share], head[Use], head[Get], head[Police], pad(left: 6mm, head[One gram in public]), head[Since #data.decade.from]),
    ..data.az.map(id => {
      let c = by.at(id)
      let (have, grow, police, share, use, get) = c.freedoms
      let (label, mark) = answers.at(c.gram)
      if id == "IR" { label = "Fine and lashes" }
      (
        link(site + "/country/" + lower(id) + "/", text(weight: if c.legal { 600 } else { 400 }, fill: if c.legal { green } else { ink }, c.name)),
        grid(columns: (7mm, 1fr), align: horizon, text(weight: 600, one(c.score)), if c.score > 0 { rect(width: 15mm * c.score / 60, height: 1.3mm, radius: (right: 0.4mm), fill: if c.legal { green } else { ink }) }),
        ..(have, grow, share, use, get, police).map(v => text(fill: if v == 0 { rgb("#8b897f") } else { ink }, one(v))),
        pad(left: 6mm, { answer-dot(mark, r: 0.85mm); h(1.4mm); label }),
        text(fill: if c.change > 0 { green } else if c.change < 0 { ink } else { rgb("#8b897f") }, weight: if c.change == 0 { 400 } else { 600 }, signed(c.change)),
      )
    }).flatten(),
  )
}
#set page(margin: (x: 22mm, top: 24mm, bottom: 24mm))
