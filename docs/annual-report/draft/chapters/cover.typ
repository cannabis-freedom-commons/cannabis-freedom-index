#import "../theme.typ": *
#let data = json("../data/report.json")
#page(footer: none, margin: (x: 22mm, top: 22mm, bottom: 20mm), {
  serif(50pt, leading: 0.16em)[The State of\ Cannabis Freedom]
  v(1fr)
  let cell = 166mm / 14
  figure(kind: "cover", supplement: none, numbering: none,
    alt: "196 dots, one for each country, ordered by score. A larger dot means more freedom. The 12 countries where cannabis is legal are green; most dots are small.",
    box(width: 166mm, height: cell * 14, {
      for (i, c) in data.countries.enumerate() {
        let r = calc.max(0.5mm, cell * 0.62 * calc.sqrt(c.score / 100))
        place(dx: calc.rem(i, 14) * cell + cell / 2 - r, dy: calc.quo(i, 14) * cell + cell / 2 - r,
          circle(radius: r, fill: if c.legal { green } else { ink }))
      }
    }))
  v(1fr)
  grid(columns: (1fr, auto), align: bottom,
    small[One dot for each of #data.counts.ranked countries. The larger the dot, the more freedom.\
      #text(fill: green, weight: 600)[Green]: countries where adults may legally have cannabis, within limits.\
      Version #json("../version.json").version (draft), data of 25 December 2026],
    serif(34pt)[2027])
})
