#import "../theme.typ": *
#page(footer: none, margin: (x: 22mm, top: 22mm, bottom: 18mm), {
  grid(columns: (1fr, auto), align: (left + top, right + top),
    serif(50pt, leading: 0.16em)[The State of\ Cannabis Freedom], serif(50pt, fill: green)[2027])
  v(4mm)
  text(size: 11pt)[2026 in review]
  v(1fr)
  let cell = 166mm / 14
  figure(kind: "cover", supplement: none, numbering: none,
    alt: str(data.counts.ranked) + " dots, one for each country, ordered by score. A larger dot means more freedom. The " + str(data.counts.legal) + " countries where cannabis is legal are green; most dots are small.",
    box(width: 166mm, height: cell * 14, {
      for (i, c) in data.countries.enumerate() {
        let r = calc.max(0.5mm, cell * 0.62 * calc.sqrt(c.score / 100))
        place(dx: calc.rem(i, 14) * cell + cell / 2 - r, dy: calc.quo(i, 14) * cell + cell / 2 - r,
          circle(radius: r, fill: if c.legal { green } else { ink }))
      }
    }))
  v(1fr)
  // the seventh dot must be the black one the caption asks about
  let seventh = data.countries.at(6)
  assert(seventh.id == "CO" and not seventh.legal and data.countries.slice(0, 6).all(c => c.legal), message: "The seventh dot on the cover is no longer Colombia")
  grid(columns: (1fr, auto), align: bottom, column-gutter: 10mm,
    small[Each dot is a country. The larger the dot, the more freedom.\
      #text(fill: green, weight: 600)[Green]: cannabis is legal for adults, within limits. Why is the seventh dot black? #see("half", [Page #page-of("half")]).],
    { set par(leading: 0.55em); align(right, text(size: 8.6pt)[#strong[Version #edition.version#if not edition.final [ (draft)]]\
      Data of #as-of]) })
})
