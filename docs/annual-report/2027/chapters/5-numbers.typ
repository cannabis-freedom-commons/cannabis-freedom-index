#import "../theme.typ": *
#let s0 = data.spain.first()
#let s1 = data.spain.last()
#let m = data.malta
#let pct(v) = str(calc.round(v * 100)) + "%"

// ---------- 24 · Spain
#sheet("price", [Reading the numbers], [A Spanish gram: more euros, less work], starts: 5,
  lead: [Between 2014 and 2024 the street price of a gram went up by a third. Someone on the minimum wage worked less to buy one.],
  sources: [#out("https://www.euda.europa.eu/data/stats2026/ppp_en")[EU Drugs Agency, retail prices] · #out("https://ec.europa.eu/eurostat/databrowser/view/earn_mw_cur/default/table")[Eurostat, minimum wages] · #out("https://data.worldbank.org/indicator/FP.CPI.TOTL")[World Bank, consumer prices]])[
  #chart(
    [The price of a gram in Spain, measured three ways],
    alt: "Three lines starting at 100 in 2014. In euros the price reaches " + str(calc.round(s1.euros)) + " in 2024, after inflation " + str(calc.round(s1.real)) + ", and as a share of the minimum wage " + str(calc.round(s1.work)) + ".",
    note: [2014 = 100. Average street price of herbal cannabis reported to the EU drugs agency, one study a year; the product may have changed. The wage is Spain’s gross monthly minimum wage in January.],
    layout(s => {
      let (left, wd, ht) = (8mm, s.width - 56mm, 62mm)
      let (lo, hi) = (60, 140)
      let px(i) = left + i / 10 * wd
      let py(v) = (hi - v) / (hi - lo) * ht
      let draw(key, color, name, value) = {
        let p = data.spain.map(r => r.at(key))
        place(curve(stroke: (paint: color, thickness: 1.8pt, join: "round", cap: "round"), curve.move((px(0), py(p.at(0)))), ..p.enumerate().slice(1).map(((i, v)) => curve.line((px(i), py(v))))))
        place(dx: px(10) - 1.3mm, dy: py(p.last()) - 1.3mm, circle(radius: 1.3mm, fill: color, stroke: 0.8pt + white))
        place(dx: px(10) + 3.5mm, dy: py(p.last()) - 1.6mm, text(size: 9.4pt, weight: 600, value))
        place(dx: px(10) + 3.5mm, dy: py(p.last()) + 2.8mm, text(size: 8.4pt, fill: soft, name))
      }
      box(width: 100%, height: ht + 6mm, {
        for v in (60, 80, 100, 120, 140) {
          place(dx: left, dy: py(v), line(length: wd, stroke: if v == 100 { 0.5pt + soft } else { 0.4pt + faint }))
          place(dy: py(v) - 1.2mm, text(size: 7.6pt, fill: soft, str(v)))
        }
        draw("euros", ink, "In euros", "+" + str(calc.round(s1.euros - 100)) + "%")
        draw("real", grey.darken(15%), "After inflation", "+" + str(calc.round(s1.real - 100)) + "%")
        draw("work", green, "In work at minimum wage", "−" + str(calc.round(100 - s1.work)) + "%")
        for (i, y) in ((0, 2014), (5, 2019), (10, 2024)) { place(dx: px(i) - 6mm, dy: ht + 2.5mm, box(width: 12mm, align(center, text(size: 8pt, fill: soft, str(y))))) }
      })
    }))
  #section[Three true answers][
    The price rose from €#s0.price to €#s1.price. That is #calc.round(s1.euros - 100)% more in euros, and #calc.round(s1.real - 100)% more once inflation is taken out. Over the same ten years the minimum wage rose from €#s0.wage to €#thousand(s1.wage) a month, much faster than the price.
  ]
  #section[Counted in grams][
    In 2014 a month on the minimum wage was worth #calc.round(s0.grams) grams. In 2024 it was worth #calc.round(s1.grams). “Cannabis is getting more expensive” and “cannabis is getting cheaper” were both true.
  ]
]

// ---------- 25 · Malta
#sheet("seizure", [Reading the numbers], [One seizure turned\ Malta’s statistics around.],
  lead: [By weight, hashish made up #pct(m.at("with")) of the cannabis seized in Malta in 2024. Take away one shipment and it was #pct(m.without).],
  sources: [#out("https://familja.gov.mt/wp-content/uploads/2026/07/ndau-2025-National-Report-EN.pdf#page=30")[National Report on the Drug Situation in Malta, 2025]])[
  #chart(
    [Cannabis seized in Malta in 2024],
    alt: "Three squares. One shipment of hashish at the Freeport weighed 4,300 kilograms, all herbal cannabis 214 kilograms, and all other hashish 16 kilograms.",
    note: [The area of each square shows the weight.],
    {
      let side(kg) = 62mm * calc.sqrt(kg / m.port)
      let sq(kg, color, t, sub) = grid(columns: 1, row-gutter: 3mm,
        rect(width: side(kg), height: side(kg), fill: color),
        { text(size: 10.5pt, weight: 600, t); linebreak(); text(size: 8.6pt, fill: soft, sub) })
      grid(columns: (74mm, 46mm, 1fr), align: bottom,
        sq(m.port, ink, "4,300 kg", "hashish in one shipment"),
        sq(m.herb, green, str(calc.round(m.herb)) + " kg", "all herbal cannabis"),
        sq(m.rest, ink, str(calc.round(m.rest)) + " kg", "all other hashish"))
    })
  #section[A port and a country][
    The shipment was found at the Freeport, where containers change ships. Hashish was seized #m.seizures times that year, and this one seizure weighed more than two hundred times as much as all the others together. Weight shows what passed through a port. It says little about what people in Malta smoke.
  ]
  #section[Before you believe a trend][
    Seizure totals are often used to show that a market is growing, or that people are switching to another product. Ask how many seizures there were and how big the largest one was.
  ]
]
