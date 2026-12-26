#import "../theme.typ": *
#let x = data.world
#let n = data.counts
#let year(y) = x.years.find(r => r.year == y)

// ---------- 14 · The map
#sheet("map", [The world], [Only two of #n.ranked countries score above 50.], starts: 3,
  lead: [The average country scores #one(x.mean) out of 100 for cannabis freedom. Ten years ago it was #one(x.mean_decade_ago).],
  sources: [#out(site + "/data/")[Cannabis Freedom Index, scores and yearly panel]. Population: World Bank.], gap-after: 6mm)[
  #chart(
    [Cannabis freedom by country, #as-of],
    alt: "World map in five shades of green. The darkest countries are Canada, Uruguay, South Africa, Czechia, Germany and Malta. Most of Africa and Asia is in the lightest shade.",
    note: [Score out of 100 under national law. The number after each shade is how many countries are in it. Where states set their own rules, as in the United States and Australia, the map shows an estimate for the whole country.],
    {
      align(center, image("../data/world.svg", width: 94%))
      v(4mm)
      small(x.bins.map(b => box[#box(width: 5mm, height: 2.4mm, radius: 0.6mm, fill: rgb(b.color))#h(1.5mm)#b.label#h(1.2mm)#text(fill: ink, weight: 600, str(b.n))]).join(h(6mm)))
    })
  #section[How to read a score][
    We rate six freedoms from 0 to 10: having cannabis, growing it, sharing it, using it, getting it legally, and being left alone by the police. Having and growing count most. A score of 100 would mean an adult can do all of it without fear.

    Canada comes closest, with 53. Uruguay has 52. #x.under_10 countries are below 10, and #w(x.zero) score zero.
  ]
  #section[By region][
    #figure(kind: "chart", supplement: none, numbering: none, alt: x.regions.map(r => r.name + " " + one(r.mean)).join(", ") + ".",
      align(left, bars(x.regions.map(r => (r.name, r.mean, one(r.mean))), max: 24, highlight: _ => false, gutter: 2mm, thick: 2.4mm, label: 30mm)))
    #v(1mm)
    #small[Average score of the countries in each region. North America includes Central America and the Caribbean. Counted by people instead of countries, the world average is #one(x.by_people).]
  ]
]

// ---------- 15 · Sharing
#let up = data.sharing.filter(s => s.to > s.from)
#let down = data.sharing.filter(s => s.to < s.from)
#assert(calc.max(..up.map(s => s.year)) == 2022, message: "Sharing has improved somewhere since 2022: rewrite the page")
#let d = data.decade
#let f(k) = x.freedoms.find(r => r.name == k)
#sheet("sharing", [The world], [No country has made sharing\ safer since 2022.],
  lead: [Over ten years, #d.up countries raised their rating for having cannabis. In #d.never_moved of them, the rating for giving it to someone never moved.],
  sources: [#out(site + "/data/")[Cannabis Freedom Index, yearly panel, #d.from to #data.year]. The law behind each change is in the #out(site + "/history/")[history].])[
  #chart([Every change in the sharing rating since #d.from],
    alt: "Rises: " + up.map(s => s.name + " " + str(s.year) + ", " + str(s.from) + " to " + str(s.to)).join("; ") + ". Falls: " + down.map(s => s.name + " " + str(s.year) + ", " + str(s.from) + " to " + str(s.to)).join("; ") + ".",
    note: [Points out of 10. A 5 means an adult may legally give a limited amount. Low ratings differ in how harshly a gift can be punished.],
    layout(s => {
      let years = range(2017, 2027)
      let col = s.width / years.len()
      let cell(r) = block(width: col - 1.5mm, below: 2.6mm, { set par(leading: 0.4em); text(size: 8pt, weight: 600, if r.name == "Trinidad and Tobago" { [Trinidad\ and Tobago] } else if r.name == "South Africa" { [South\ Africa] } else { r.name }); linebreak(); text(size: 8.4pt, fill: if r.to > r.from { green } else { ink })[#r.from → #r.to] })
      let lane(list, al) = grid(columns: (col,) * years.len(), align: al, ..years.map(y => { for r in list.filter(r => r.year == y) { cell(r) } }))
      grid(columns: 1, row-gutter: 2.4mm,
        text(size: 8.6pt, weight: 600, fill: green)[Easier to give],
        lane(up, bottom + left),
        grid(columns: (col,) * years.len(), stroke: (top: 0.7pt + ink), inset: (y: 1.6mm), ..years.map(y => text(size: 8.4pt, fill: soft, str(y)))),
        lane(down, top + left),
        text(size: 8.6pt, weight: 600)[Harder to give])
    }))
  #section[How far they got][
    Among the #w(d.both.len()) countries where having and giving both became easier over the decade, only Canada made a gift clearly legal. Thailand raised its rating by three points in 2022 and took two of them back in 2025.
  ]
  #section[Why it matters][
    Most of these reforms were written for a person alone with their own cannabis. A shared joint has two people in it. Where the law still says “supply”, one of them can face the punishment meant for a dealer.
  ]
  #section[The other freedoms][
    All six ratings rose on average between #d.from and #data.year, and all six are still low. Sharing rose least, from #calc.round(f("sharing").from, digits: 2) to #calc.round(f("sharing").to, digits: 2) out of 10. Getting cannabis legally rose from #calc.round(f("access").from, digits: 2) to #calc.round(f("access").to, digits: 2), mostly because of medical laws.
  ]
]

// ---------- 16 · The slowdown
#let ae = data.access_rises.early
#let al = data.access_rises.late
#sheet("slowdown", [The world], [Reform slowed because a wave of medical laws ended.],
  lead: [Scores rose #x.early.up times in 2017–19 and #x.late.up times in 2024–26. Most of the difference is the end of one kind of reform: letting patients have cannabis.],
  sources: [#out(site + "/data/")[Cannabis Freedom Index, yearly panel]. We sorted each rise in legal access by reading its history entry.])[
  #chart([How often a country’s score rose or fell],
    alt: "Stacked columns for 2017 to 2026. " + x.years.filter(y => y.year >= 2017).map(y => str(y.year) + ": " + str(y.access) + " rises in legal access alone, " + str(y.up - y.access) + " other rises, " + str(y.down) + " falls").join(". ") + ".",
    note: [Each country counts once a year, however large the change. Recent years are documented more closely, so small changes are easier to spot now than they were.],
    layout(s => {
      let ys = x.years.filter(y => y.year >= 2017)
      let (left, u) = (0mm, 3mm)
      let col = (s.width - left) / ys.len()
      let top = calc.max(..ys.map(y => y.up)) * u
      let low = calc.max(..ys.map(y => y.down)) * u
      small({ swatch(mid, [Only legal access rose]); h(5mm); swatch(green, [Other rises]); h(5mm); swatch(ink, [Falls]) })
      v(3mm)
      box(width: 100%, height: top + low + 14mm, {
        let base = top + 4.5mm
        for (i, y) in ys.enumerate() {
          let bx = left + i * col + 2.2mm
          let bw = col - 4.4mm
          let other = y.up - y.access
          place(dx: bx, dy: base - other * u, rect(width: bw, height: other * u, fill: green))
          place(dx: bx, dy: base - y.up * u, rect(width: bw, height: y.access * u, fill: mid))
          place(dx: bx, dy: base - y.up * u - 4mm, box(width: bw, align(center, text(size: 8.6pt, weight: 600, str(y.up)))))
          place(dx: bx, dy: base + 1.7mm, box(width: bw, align(center, text(size: 8.4pt, fill: soft, str(y.year)))))
          if y.down > 0 {
            place(dx: bx, dy: base + 6mm, rect(width: bw, height: y.down * u, fill: ink))
            place(dx: bx, dy: base + 7mm + y.down * u, box(width: bw, align(center, text(size: 8.6pt, weight: 600, str(y.down)))))
          }
        }
      })
    }))
  #section[The medical wave][
    In 2017–19, legal access was the only thing that improved in #ae.len() of the #x.early.up rises. In #ae.filter(r => r.medical).len() of those it was a medical law or a medicine reaching patients. In 2024–26 there were #w(al.len()) such rises.

    By now #(data.medicine.Legal + data.medicine.Limited) of the #n.ranked countries have some legal way to get medical cannabis, though in #data.medicine.Limited of them it is a narrow one. Many of the countries that were ready to take this step have taken it.
  ]
  #section[Everything else][
    The other rises held up until about 2022 and then fell too, from #(x.early.up - ae.len()) in 2017–19 to #(x.late.up - al.len()) in 2024–26. Large reforms did not stop. They became rarer.
  ]
  #section[The other direction][
    In 2025, for the first time since 2005, more scores fell than rose.
  ]
]

// ---------- 17 · 2025
#let fell = data.fell25.map(c => (c.id, c)).to-dict()
#let m(y) = data.means.find(r => r.year == y).mean
#assert(data.fell25.all(c => c.now == c.to), message: "A country that fell in 2025 has moved since")
#sheet("fell", [The world], [The average recovered.\ The countries that fell did not.],
  lead: [The world average went from #one(m(2024)) to #one(m(2025)) in 2025 and back to #one(m(2026)) in 2026. All #w(data.fell25.len()) countries that fell are still where the fall left them.],
  sources: [#out(site + "/data/")[Cannabis Freedom Index, yearly panel]. For Georgia and Thailand we relied mainly on press reports and legal guides.])[
  #chart([The #w(data.fell25.len()) scores that fell in 2025, and where they are now],
    alt: data.fell25.map(c => c.name + " from " + one(c.from) + " to " + one(c.now)).join(", ") + ".",
    note: [Score out of 100 at the end of 2024 and today.],
    {
      let row(id, what) = { let c = fell.at(id); (text(size: 9.6pt, weight: 600, c.name), text(size: 9.6pt, one(c.from)), serif(17pt, one(c.now)), text(size: 9.4pt, what)) }
      let h(t) = text(size: 8.2pt, weight: 600, t)
      set par(leading: 0.55em)
      table(columns: (29mm, 15mm, 17mm, 1fr), inset: (x, y) => (left: if x == 3 { 7mm } else { 0mm }, right: 0mm, y: 2.9mm), align: (left + top, right + top, right + top, left + top),
        stroke: (x, y) => (bottom: 0.45pt + if y == 0 { ink } else { line-ink }),
        table.header(h[Country], h[2024], h[Now], h[What happened]),
        ..row("TH", ev("thailand-prescription-only-2025")[Flower now needs a prescription]),
        ..row("GE", ev("georgia-prison-for-possession-2025")[Prison is back for more than five grams]),
        ..row("UG", ev("uganda-narcotics-commencement-2025")[Having any amount can bring twenty years]),
        ..row("TV", ev("tuvalu-drug-amendment-2025")[At least two years in prison for five grams or less]),
        ..row("DZ", ev("algeria-law-25-03-2025")[The death penalty for some drug trafficking is back]),
        ..row("VN", ev("vietnam-repeat-use-crime-2025")[Using drugs during or soon after rehabilitation became a crime]),
        ..row("SL", ev("sierra-leone-thirty-year-minimum-2025")[Courts must give at least thirty years for dealing, and prison to everyone found guilty]))
    })
  #section[Thailand’s three years][
    Thailand #ev("thailand-decriminalisation-2022")[took cannabis off its narcotics list] in 2022. Thousands of shops opened within months, and for three years it scored higher than Canada. Parliament never passed a law to govern it. In 2025 a health ministry notice was enough to end open sales. Growing still needs no permit.
  ]
  #section[What an average hides][
    Czechia and Grenada pulled the average back up, and nothing changed for people in Uganda. When an average returns to its old level, ask whether the same people got back what they lost.
  ]
]
