#import "../theme.typ": *
#let data = json("../data/report.json")
#let e = data.executions
#let month = ("January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December")
#let day(d) = { let (_, m, n) = d.split("-"); str(int(n)) + " " + month.at(int(m) - 1) }

// ---------- Every execution counted in chapter 4, with what the source says it was for
#pagebreak(weak: true)
#block(above: 0mm, below: 6mm, serif(34pt)[The executions we counted])<cases>
#small[These are the #e.total people of chapter 4, in #e.cases.len() groups. Each case has a date and a source that names cannabis or hashish. The offence is what the authorities or a prisoners’ rights group reported. We searched up to 25 December 2026. Cases where the drug was not named are left out.]
#v(4mm)
#{
  set text(size: 8pt); set par(leading: 0.45em)
  let head(t) = text(size: 7.6pt, weight: 600, t)
  table(columns: (25mm, 25mm, 14mm, 22mm, 1fr, 36mm), inset: (x: 0mm, y: 1.75mm), column-gutter: 2mm,
    align: (x, y) => (if x == 2 { right } else { left }) + top,
    stroke: (x, y) => (bottom: if y == 0 { 0.5pt + ink } else { 0.3pt + faint }),
    table.header(head[Date], head[Country], head[People], pad(left: 4mm, head[From]), head[Offence], head[Source]),
    ..e.cases.map(c => (
      day(c.date), c.country, str(c.people),
      pad(left: 4mm, (Somali: "Somalia", Ethiopian: "Ethiopia", Saudi: "Saudi Arabia", Omani: "Oman").at(if c.nationality == none { "" } else { c.nationality }, default: "–")),
      c.offence,
      link(c.source, underline(offset: 2pt, stroke: 0.4pt + rgb("#b9b7ae"), c.outlet)))).flatten())
}
