#import "../theme.typ": *
#let data = json("../data/report.json")
#let (ca, se) = data.pair
#let s0 = data.spain.first()
#let s1 = data.spain.last()
#let m = data.malta
#let pct(v) = str(calc.round(v * 100)) + "%"

#opener(5)[Three surprising\ comparisons][
  Two countries with the same score for general freedom, until you ask about cannabis. A gram that costs more and takes less work. One shipment that turned a whole country’s statistics around.
]

#metadata(none)<finding>
#statement[Equally free, except on cannabis.]
#v(8mm)
#grid(columns: (1fr, 1fr), column-gutter: 12mm,
  ..data.pair.map(c => {
    line(length: 100%, stroke: 0.6pt + ink); v(3mm)
    text(size: 10.5pt, weight: 600, c.name)
    block(above: 7mm, below: 0mm, serif(96pt, fill: if c.name == "Canada" { green } else { ink }, leading: 0.1em)[#calc.round(c.score)])
    block(above: 5mm, below: 0mm, text(size: 9pt)[out of 100 for cannabis freedom])
    block(above: 3mm, below: 0mm, text(size: 9pt, fill: soft)[#c.freedom out of 10 for general freedom])
  }))
#v(12mm)
#chart(
  [The six cannabis freedoms, 2023],
  alt: "Canada scores 6, 4, 6, 5, 5, 6. Sweden scores 1, 1, 2, 1, 0, 1.",
  note: [Points out of 10. General freedom is the Human Freedom Index 2025, which covers 2023 and does not measure drug laws. We compare the same year for both.],
  before-after(("Having it", "Growing it", "Light policing", "Sharing it", "Using it", "Getting it").enumerate().map(((i, l)) => (l, se.segments.at(i), ca.segments.at(i))), from: "Sweden", to: "Canada"),
)

#section[The same grade][
  Canada and Sweden share a score of #ca.freedom in the Human Freedom Index 2025, whose newest figures are for 2023. It looks at courts, speech, religion, movement and trade. Their incomes per person are close too.
]

#section[Two different evenings][
  In Canada, an adult can buy cannabis in a shop and share it with a friend. In Sweden, having used it is itself a crime. Police who suspect someone can order a urine or blood test, and a positive result is enough for a conviction. Most cases end in a fine based on income.
]

#pagebreak()

#metadata(none)<finding>
#statement[A Spanish gram costs more euros\ and less work.]
#v(8mm)
#chart(
  [The price of a gram in Spain, measured three ways],
  alt: "Three lines starting at 100 in 2014. In euros the price reaches 135 in 2024, after inflation 110, and as a share of the minimum wage 77.",
  note: [2014 = 100. Average street price of herbal cannabis reported to the EU drugs agency, one study a year; the product may have changed. Prices are compared with Spain’s consumer prices and its gross monthly minimum wage in January.],
  layout(s => {
    let (wd, ht) = (s.width - 46mm, 58mm)
    let (lo, hi) = (60, 140)
    let px(i) = i / 10 * wd
    let py(v) = (hi - v) / (hi - lo) * ht
    let draw(key, color, name, value) = {
      let p = data.spain.map(r => r.at(key))
      place(curve(stroke: (paint: color, thickness: 1.6pt, join: "round", cap: "round"), curve.move((px(0), py(p.at(0)))), ..p.enumerate().slice(1).map(((i, v)) => curve.line((px(i), py(v))))))
      place(dx: px(10) - 1.2mm, dy: py(p.last()) - 1.2mm, circle(radius: 1.2mm, fill: color, stroke: 0.8pt + white))
      place(dx: px(10) + 3.5mm, dy: py(p.last()) - 1.4mm, text(size: 8.6pt, weight: 600)[#value])
      place(dx: px(10) + 3.5mm, dy: py(p.last()) + 2.4mm, text(size: 7.8pt, fill: soft, name))
    }
    box(width: 100%, height: ht + 6mm, {
      for v in (60, 80, 100, 120, 140) {
        place(dy: py(v), line(length: wd, stroke: if v == 100 { 0.5pt + soft } else { 0.4pt + faint }))
        place(dx: 0mm, dy: py(v) - 3.2mm, text(size: 7pt, fill: soft, str(v)))
      }
      draw("euros", ink, "In euros", "+" + str(calc.round(s1.euros - 100)) + "%")
      draw("real", rgb("#8d8b83"), "After inflation", "+" + str(calc.round(s1.real - 100)) + "%")
      draw("work", green, "Share of the minimum wage", "−" + str(calc.round(100 - s1.work)) + "%")
      for (i, y) in ((0, 2014), (5, 2019), (10, 2024)) { place(dx: px(i) - 6mm + if i == 0 { 6mm } else { 0mm }, dy: ht + 2.5mm, box(width: 12mm, align(if i == 0 { left } else { center }, text(size: 7.4pt, fill: soft, str(y))))) }
    })
  }),
)

#section[Three true answers][
  Between 2014 and 2024 the price of a gram rose from €#s0.price to €#s1.price. That is #calc.round(s1.euros - 100)% more in euros, and #calc.round(s1.real - 100)% more once inflation is taken out.

  Over the same ten years the minimum wage rose from €#s0.wage to €1,323 a month, much faster than the price.
]

#section[Counted in grams][
  In 2014 a month on the minimum wage was worth #calc.round(s0.grams) grams. In 2024 it was worth #calc.round(s1.grams). “Cannabis is getting more expensive” and “cannabis is getting cheaper” were both true.
]

#pagebreak()

#metadata(none)<finding>
#statement[One seizure turned Malta’s\ statistics around.]
#v(8mm)
#chart(
  [Cannabis seized in Malta in 2024, by weight],
  alt: "Three squares. One shipment of hashish at the Freeport weighed 4,300 kilograms, all herbal cannabis 214 kilograms, and all other hashish 16 kilograms.",
  note: [The area of each square shows the weight. Source: Malta’s national drug report, 2025.],
  {
    let side(kg) = 62mm * calc.sqrt(kg / m.port)
    let sq(kg, color, t, sub) = grid(columns: 1, row-gutter: 3mm,
      rect(width: side(kg), height: side(kg), fill: color),
      { text(size: 10.5pt, weight: 600, t); linebreak(); text(size: 8.2pt, fill: soft, sub) })
    grid(columns: (74mm, 46mm, 1fr), align: bottom,
      sq(m.port, ink, "4,300 kg", "hashish in one shipment"),
      sq(m.herb, green, str(calc.round(m.herb)) + " kg", "all herbal cannabis"),
      sq(m.rest, ink, str(calc.round(m.rest)) + " kg", "all other hashish"))
  },
)

#section[#pct(m.at("with")) or #pct(m.without)][
  Hashish made up #pct(m.at("with")) of the cannabis seized in Malta in 2024, by weight. Take away one shipment, found at the Freeport, and its share falls to #pct(m.without).
]

#section[A port and a country][
  Hashish was seized #m.seizures times that year. One of those seizures weighed more than two hundred times as much as all the others together. Weight tells you what passed through a port. It says little about what people in the country smoke.
]

#section[Why it matters][
  Seizure totals are often used to show that a market is growing, or that people are switching to another product. Before believing either, ask how many seizures there were and how big the largest one was.
]
