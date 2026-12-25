#import "../theme.typ": *
#let data = json("../data/report.json")
#let x = data.world
#page({
  serif(34pt)[The year in ten findings]
  v(5mm)
  text(size: 11pt)[In #data.counts.legal countries, an adult may legally have cannabis. In #w(data.counts.give_crime) of them, giving a friend a gram is a crime.]
  v(5mm)
  let rows = (
    (1, [Six in ten people live where one gram can mean prison.], [That is five billion people in #data.gram.counts.prison countries. Many cases end in a fine.]),
    (1, [Reform has slowed.], [Scores rose #x.early.up times and fell #x.early.down times in 2017–19, the peak. In 2024–26 they rose #x.late.up times and fell #x.late.down times.]),
    (2, [Two countries made nearly all of 2026’s gains.], [Czechia and Grenada legalised possession and home growing.]),
    (2, [The hemp loophole is closing.], [Six countries and Macau put HHC, a hemp-based stand-in for THC, on their drug lists. The United States capped THC in hemp products.]),
    (3, [Legal rarely means you can share it.], [Only Canada and Uruguay allow a gift. In Uruguay, sharing supplies more people than pharmacies, clubs and registered plants together.]),
    (4, [In Europe, police record a cannabis use offence every minute.], [16 European countries counted #thousand(data.caught.total) in #data.caught.year. More than half were in Spain.]),
    (4, [At least #data.executions.total people were executed in cannabis cases.], [#data.executions.saudi of them died in Saudi Arabia, most of them for smuggling hashish.]),
    (5, [Canada and Sweden are equally free, except on cannabis.], [They tied on general freedom in 2023. On cannabis they are #calc.round(data.pair.at(0).score - data.pair.at(1).score) points apart.]),
    (5, [A Spanish gram costs more euros and less work.], [Its price rose by #calc.round(data.spain.last().euros - 100)% between 2014 and 2024. The minimum wage rose faster.]),
    (5, [One seizure turned Malta’s statistics around.], [Without it, hashish falls from #calc.round(data.malta.at("with") * 100)% of the weight seized in 2024 to #calc.round(data.malta.without * 100)%.]),
  )
  context {
    let ch = query(<chapter>)
    grid(columns: (1fr, auto), column-gutter: 8mm,
      ..rows.enumerate().map(((i, (n, t, b))) => {
        let here = query(<finding>).at(i).location()
        (grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 2.9mm), link(here, { block(spacing: 0mm, serif(16pt, t)); block(above: 2.2mm, below: 0mm, text(size: 9pt, fill: soft, b)) })),
         grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 2.5mm), v(1mm) + text(size: 9pt, weight: 500, str(counter(page).at(here).first()))))
      }).flatten(),
      grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 2.9mm), link(ch.at(5).location(), serif(16pt)[What to watch in 2027])),
      grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 3.3mm), text(size: 9pt, weight: 500, str(counter(page).at(ch.at(5).location()).first()))),
      grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 2.9mm), link(query(<every>).first().location(), serif(16pt)[Every country, A to Z])),
      grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 3.3mm), text(size: 9pt, weight: 500, str(counter(page).at(query(<every>).first().location()).first()))),
      grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 2.9mm), link(query(<sure>).first().location(), serif(16pt)[How sure are we, and who made this?])),
      grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 3.3mm), text(size: 9pt, weight: 500, str(counter(page).at(query(<sure>).first().location()).first()))))
  }
})
