#import "../theme.typ": *
#let data = json("../data/report.json")
#let x = data.world
#let n = data.counts
#let big = data.weights.by_size.find(r => r.min == 2)

#opener(1)[Where the\ world stands][
  Five billion people live where one gram of cannabis can mean prison.

  The average country scores #one(x.mean) out of 100 for cannabis freedom. Ten years ago it scored #one(x.mean_decade_ago). The world is a little freer than it was, but reform has lost most of its speed.
]

#let living(k) = data.gram.living.find(g => g.group == k)
#let hundred = (
  ("full", living("prison").of_100, [can go to prison]),
  ("half", living("detention").of_100, [can be detained, although it is not a crime]),
  ("ring", living("civil").of_100 + living("criminal_no_prison").of_100, [can be fined, sent to treatment or punished in another way]),
  ("faint", living("varies").of_100 + living("unclear").of_100, [live where it depends on the state, or is not clear]),
  ("green-ring", living("tolerated").of_100, [are not punished, although it is not legal]),
  ("green", living("legal").of_100, [may carry it legally]),
)
#metadata(none)<finding>
#statement[Six in ten people live where\ one gram can mean prison.]
#v(8mm)
#chart(
  [If the world were 100 people, each with one gram in public],
  alt: "One hundred dots in six groups. " + str(hundred.at(0).at(1)) + " people can go to prison, " + str(hundred.at(1).at(1)) + " can be detained, " + str(hundred.at(2).at(1)) + " can be fined or punished in another way, for " + str(hundred.at(3).at(1)) + " it depends on the state, " + str(hundred.at(4).at(1)) + " are not punished and " + str(hundred.at(5).at(1)) + " may carry it legally.",
  note: [Adults, first offence, herbal cannabis. The chart shows the most the written law allows in the country where people live. Prison includes other custody under criminal law. All ages are counted in the population.],
  {
    let marks = hundred.map(((kind, k, _)) => range(k).map(_ => kind)).flatten()
    layout(s => grid(columns: (s.width / 20,) * 20, row-gutter: 2.4mm, ..marks.map(m => answer-dot(m, r: 2.9mm))))
    v(7mm)
    grid(columns: (8mm, 11mm, 1fr), row-gutter: 3.6mm, align: horizon,
      ..hundred.map(((kind, k, what)) => (answer-dot(kind, r: 1.6mm), serif(17pt)[#k], what)).flatten())
  },
)

#section[Five billion people][
  About #one(living("prison").people / 1e9) billion people live in the #living("prison").countries countries where a court can lock them up for one gram. Many would get less. In the Nordic countries, a case like this normally ends in a fine.

  Another #one(living("detention").people / 1e9) billion live in #w(living("detention").countries) countries where it is not a crime, but the state can still detain them, for days in some and for up to three months in others. Most of them live in China.
]

#section[The other end][
  About #calc.round(living("legal").people / 1e6) million people live where an adult may carry cannabis legally. That is roughly two in every hundred.
]

#pagebreak()

#statement[Only two of #n.ranked countries score above 50.]
#v(8mm)
#chart(
  [Cannabis freedom by country, December 2026],
  alt: "World map in five shades of green. The darkest countries are Canada, Uruguay, South Africa, Czechia, Germany and Malta. Most of Africa and Asia is in the lightest shade.",
  note: [Score out of 100 under national law. The number after each shade is how many of the #n.ranked ranked countries are in it. Where states set their own rules, as in the United States and Australia, the map shows an estimate for the whole country.],
  {
    image("../data/world.svg", width: 100%)
    v(5mm)
    small(x.bins.map(b => box[#box(width: 5mm, height: 2.4mm, radius: 0.6mm, fill: rgb(b.color))#h(1.5mm)#b.label#h(1.2mm)#text(fill: ink, weight: 600, str(b.n))]).join(h(6mm)))
  },
)

#section[What the score counts][
  Six freedoms make up the score: having cannabis, growing it, sharing it, using it, being able to get it legally, and being left alone by the police. A score of 100 would mean an adult can do all of it without fear.

  Canada comes closest, with 53, and Uruguay follows with 52. Below 10 there are #x.under_10 countries, and #w(x.zero) of them score zero.
]

#section[Where people live][
  The average person lives under a score of #one(x.by_people), lower than the #one(x.mean) of the average country. Many of the freest places are small.
]

#pagebreak()

#metadata(none)<finding>
#statement[In 2017–19, scores rose #x.early.up times.\ In 2024–26, #x.late.up times.]
#v(8mm)
#chart(
  [Countries whose score rose or fell each year],
  alt: "Columns from 1996 to 2026. Rises peak at 15 in 2018 and shrink to 3 in 2025 and 2026. Falls stay at zero to two for most years after 2005 and reach seven in 2025.",
  note: [Each country counts once a year, however large the change. Recent years are documented more closely, so small falls are easier to spot now than in the past.],
  layout(s => {
    let h1 = 2.3mm
    let col = s.width / x.years.len()
    let top = calc.max(..x.years.map(y => y.up)) * h1
    let low = calc.max(..x.years.map(y => y.down)) * h1
    box(width: 100%, height: top + low + 16mm, {
      let base = top + 5mm
      for (i, y) in x.years.enumerate() {
        let bx = i * col + 0.7mm
        let bw = col - 1.4mm
        if y.up > 0 { place(dx: bx, dy: base - y.up * h1, rect(width: bw, height: y.up * h1, radius: (top: 0.7mm), fill: green)) }
        if y.down > 0 { place(dx: bx, dy: base + 5.5mm, rect(width: bw, height: y.down * h1, radius: (bottom: 0.7mm), fill: ink)) }
        if y.year in (2018, 2026) { place(dx: bx - 2mm, dy: base - y.up * h1 - 3.6mm, box(width: bw + 4mm, align(center, text(size: 7.6pt, weight: 600, str(y.up))))) }
        if y.year in (2025,) { place(dx: bx - 2mm, dy: base + 6.6mm + y.down * h1, box(width: bw + 4mm, align(center, text(size: 7.6pt, weight: 600, str(y.down))))) }
        if calc.rem(y.year - 1996, 5) == 0 { place(dx: bx - 4mm, dy: base + 1.7mm, box(width: bw + 8mm, align(center, text(size: 7.4pt, fill: soft, str(y.year))))) }
      }
      place(dx: 0mm, dy: base - 12mm, text(size: 8.6pt, weight: 600)[Rose])
      place(dx: 0mm, dy: base + 19mm, text(size: 8.6pt, weight: 600)[Fell])
    })
  }),
)

#section[The wave slows][
  The busiest year was 2018, when #x.years.find(y => y.year == 2018).up scores rose. In 2026, #w(x.years.last().up) did. Falls have become more common: #w(x.early.down) in 2017–19, #w(x.late.down) in 2024–26.

  Many of these changes were small. Counting only those of two points or more, #big.early.up rises became #w(big.late.up), and #w(big.early.down) falls became #w(big.late.down).

  The years 2017 to 2019 were the peak. Take any three years in a row since then, and there were fewer rises each time: #x.windows.map(r => str(r.up)).slice(0, -1).join(", ") and #x.windows.last().up.

  In 2025 more scores fell than rose, for the first time since 2005.
]

#section[Who turned back][
  Thailand took cannabis #ev("thailand-decriminalisation-2022")[off its narcotics list] in 2022 and for three years scored higher than Canada. In 2025 it made the flower #ev("thailand-prescription-only-2025")[prescription-only], and its score fell from 63.5 to 34.

  The same year, Georgia #ev("georgia-prison-for-possession-2025")[brought back prison] for having more than five grams. Uganda started a law under which having any amount #ev("uganda-narcotics-commencement-2025")[can bring up to twenty years in prison].
]

#pagebreak()

#statement[Easier to have. Barely easier to share.]
#v(8mm)
#chart(
  [The six freedoms, world average, #data.decade.from and #data.year],
  alt: "Six rows. Each freedom rose over ten years. Enforcement went from 1.8 to 2.1, possession from 1.2 to 1.5, consumption from 1.2 to 1.3, cultivation from 0.9 to 1.1, access from 0.2 to 0.5, and sharing from 0.72 to 0.77.",
  note: [Average of #n.ranked countries, points out of 10. The scale stops at 3 so the changes can be seen.],
  before-after(
    x.freedoms.sorted(key: f => -f.to).map(f => ((possession: "Having it", cultivation: "Growing it", enforcement: "Light policing", sharing: "Sharing it", consumption: "Using it", access: "Getting it").at(f.name), f.from, f.to)),
    max: 3, digits: 2, from: str(data.decade.from), to: str(data.year)),
)

#section[What moved][
  All six freedoms grew over ten years, and all six are still low. Legal access, which includes medical cannabis, started lowest and more than doubled.

  Sharing moved the least. Laws that stopped punishing a person for having cannabis mostly kept punishing the person who hands it over.
]

#section[A map of regions][
  The Americas score highest and Asia lowest. North America, which here includes the Caribbean, averages #calc.round(x.regions.at(0).mean) points. Asia averages #calc.round(x.regions.last().mean).
]

#v(10mm)
#chart([Average score by region], alt: "North America 24, South America 22, Europe 18, Oceania 12, Africa 9, Asia 7.",
  bars(x.regions.map(r => (r.name, r.mean, one(r.mean))), max: 24, highlight: _ => false))
