#import "../theme.typ": *
#let data = json("../data/report.json")
#let moved = data.world.years.last().moved
#let gain = moved.filter(m => m.to > m.from)

#opener(2)[What changed\ in 2026][
  Czechia and Grenada legalised possession and home growing. No other country’s score rose by more than a point.

  Elsewhere, governments went after intoxicating hemp products, which shops could sell because many drug laws did not name them.
]

#metadata(none)<finding>
#statement[Four scores moved, two of them far.]
#v(8mm)
#chart(
  [Every national score that changed in 2026],
  alt: "Grenada from 11 to 38.5, Czechia from 28.5 to 44, Ukraine from 19 to 20, Moldova from 21.5 down to 20.5.",
  note: [Score out of 100 at the end of 2025 and of 2026. The other #(data.counts.ranked - moved.len()) countries kept the same score. Many of them changed rules that the score does not measure.],
  before-after(moved.map(m => (m.name, m.from, m.to)), max: 60, from: "2025", to: "2026"),
)

#section[Czechia][
  Since #ev("czechia-home-grow-2026")[1 January], an adult of 21 or over may grow three plants, keep 100 grams at home and carry 25 grams. There are still no shops or clubs.

  Stricter rules may follow. In June the prime minister #ev("czechia-tightening-plan-2026")[announced 18 measures] and said he would not run a liberal drug policy.
]

#section[Grenada][
  Since #ev("grenada-decriminalisation-2026")[February], an adult of 21 or over may have 56 grams, and a household may grow four plants. Certain old convictions are cleared. Selling is still a crime.
]

#section[One point each][
  Ukraine gained a point in June, when #ev("ukraine-first-medical-dispensing-2026")[its first three patients] received cannabis capsules, two years after the country’s medical law. Moldova lost a point in August, when it #ev("moldova-drug-penalties-2026")[raised fines] for small amounts and lengthened prison terms for supply.
]

#pagebreak()

#statement[The year, month by month]
#v(8mm)
#{
  let item(m, id, body) = (text(size: 8.8pt, fill: soft, m), { set par(leading: 0.62em); text(size: 9.6pt, ev(id, body)) })
  let col(title, state, ..items) = {
    line(length: 100%, stroke: 0.6pt + ink); v(3mm)
    text(size: 10.5pt, weight: 600)[#mark(state)#h(2mm)#title]; v(5mm)
    grid(columns: (10mm, 1fr), row-gutter: 5.6mm, ..items.pos().flatten())
  }
  grid(columns: (1fr, 1fr), column-gutter: 12mm,
    col([More freedom], "yes",
      item([Jan], "czechia-home-grow-2026")[Czechia legalises possession and home growing],
      item([Jan], "indonesia-prison-minimums-removed-2026")[Indonesia drops minimum prison terms for having or planting cannabis],
      item([Feb], "grenada-decriminalisation-2026")[Grenada legalises possession and home growing],
      item([Apr], "us-medical-schedule-iii-2026")[The United States moves state medical cannabis to a less strict category],
      item([Jun], "us-alabama-medical-sales-open-2026")[Alabama’s first medical dispensary opens],
      item([Jun], "ukraine-first-medical-dispensing-2026")[Ukraine’s first patients get their medicine],
      item([Jun], "illinois-doubled-possession-limits-2026")[Illinois doubles the amount an adult may have],
      item([Jun], "georgia-tiny-resin-prison-ruling-2026")[Georgia’s top court bars prison in a case over a tiny amount of resin],
      item([Sep], "ireland-health-referral-scheme-2026")[Ireland starts sending some first-time cases to health services],
      item([Nov], "massachusetts-question-8-rejected-2026")[Massachusetts voters keep their cannabis shops],
      item([Nov], "idaho-hjr4-rejected-2026")[Idaho voters keep the right to put legalisation on the ballot],
      item([Dec], "vietnam-drug-sales-death-penalty-2026")[Vietnam ends the death penalty for selling drugs],
    ),
    col([Less freedom], "no",
      item([Jan], "netherlands-hhc-banned-2026")[The Netherlands bans HHC, the first of six countries this year],
      item([Mar], "maldives-third-amendment-commencement-2026")[The Maldives’ death penalty for importing drugs takes effect],
      item([May], "greece-hemp-flower-ban-2026")[Greece bans buying and using hemp flower],
      item([May], "armenia-penalty-increase-2026")[Armenia doubles fines for small amounts and for use],
      item([Jun], "uzbekistan-public-use-penalties-2026")[Uzbekistan allows detention for using drugs in public],
      item([Jul], "sweden-thca-banned-2026")[Sweden bans THCA, the raw form of THC],
      item([Jul], "germany-flower-reimbursement-ended-2026")[German health insurers stop paying for cannabis flower],
      item([Aug], "france-fixed-fine-2026")[France raises its on-the-spot fine to €500],
      item([Aug], "moldova-drug-penalties-2026")[Moldova raises fines and prison terms],
      item([Oct], "tanzania-seed-possession-law-2026")[Tanzania extends its ban to seeds],
      item([Nov], "trinidad-cannabis-act-assented-2026")[Trinidad and Tobago signs a law that would raise the age to 25],
      item([Dec], "us-hemp-ban-takes-effect-2026")[The United States caps THC in hemp products],
    ))
}

#pagebreak()

#metadata(none)<finding>
#statement[The hemp loophole is closing.]
#v(8mm)
#chart(
  [Six countries and Macau banned HHC in 2026],
  alt: "A line for the year 2026 with dots at the Netherlands in January, Kazakhstan in February, Czechia in March, Portugal and Kuwait in May, and Kyrgyzstan and Macau in August.",
  note: [Date the ban was adopted, published or took effect, as recorded in our history. We may have missed some.],
  layout(s => {
    let day(m, d) = (s.width - 4mm) * ((m - 1) * 30.4 + d) / 365
    let rows = (("Netherlands", 1, 28, 0), ("Kazakhstan", 2, 24, 1), ("Czechia", 3, 16, 0), ("Portugal", 5, 9, 1), ("Kuwait", 5, 31, 0), ("Kyrgyzstan", 8, 14, 1), ("Macau", 8, 18, 0))
    box(width: 100%, height: 24mm, {
      place(dy: 12mm, line(length: 100%, stroke: 0.4pt + ink))
      for (name, m, d, side) in rows {
        let px = day(m, d)
        place(dx: px - 1.4mm, dy: 10.6mm, circle(radius: 1.4mm, fill: ink))
        place(dx: px - 15mm, dy: if side == 0 { 5mm } else { 16mm }, box(width: 30mm, align(center, text(size: 8.2pt, name))))
      }
      for (m, t) in ((1, "Jan"), (12, "Dec")) { place(dx: if m == 1 { 0mm } else { s.width - 8mm }, dy: 20.5mm, box(width: 8mm, align(if m == 1 { left } else { right }, text(size: 7.4pt, fill: soft, t)))) }
    })
  }),
)

#section[What HHC is][
  HHC is usually made from hemp and was sold as a legal alternative to THC, because many drug laws did not name it. In 2022, 23 countries and territories had reported it. By 2025, 56 had.

  At least ten European countries banned it in 2023. The United Nations #ev("un-hhc-scheduled-2025")[followed in December 2025], and countries in the drug treaty now have to do the same.
]

#section[The American cap][
  In the United States, hemp drinks, gummies and vapes had grown into a market of their own, because a 2018 law had made hemp legal.

  Since #ev("us-hemp-ban-takes-effect-2026")[11 December], a whole container may hold no more than 0.4 milligrams of THC and similar substances. Most intoxicating hemp products lost their legal status that day, and so did some CBD products.
]

#section[Two courts, two directions][
  On 2 December, an American appeals court #ev("us-fourth-circuit-hhc-rule-2026")[struck down the federal rule] that listed HHC as an illegal drug, because it conflicted with the 2018 hemp law. In Spain, the Supreme Court ruled in April that #ev("spain-supreme-court-cbd-flower-2026")[selling CBD flower] can be punished as drug trafficking.
]

#pagebreak()

#statement[America moved medical cannabis.\ The rest stayed where it was.]

#section[A milder category][
  In April the United States moved #ev("us-medical-schedule-iii-2026")[cannabis under a state medical licence] from its strictest drug category to a milder one. By the end of October the government had registered #ev("us-dea-first-dispensary-registrations-2026")[more than 900 dispensaries].
]

#section[Everything else][
  All other cannabis keeps its old category, even where a state has legalised it. In December a judge #ev("dea-judge-schedule-i-recommendation-2026")[advised leaving it there]. The head of the drug agency can accept or reject the advice.

  Our score follows national law, so it did not move. The United States still scores 33.5.
]

#section[Voters hold the line][
  Two votes in November could have set reform back. In Massachusetts, voters #ev("massachusetts-question-8-rejected-2026")[refused to close] the state’s cannabis shops. In Idaho, they #ev("idaho-hjr4-rejected-2026")[refused to give up] their right to vote on legalisation, by nearly two to one.
]

#section[Patients][
  Patients in Ukraine and Alabama got legal medicine for the first time. In Germany, public health insurance #ev("germany-flower-reimbursement-ended-2026")[stopped paying for cannabis flower]. In Ireland, #ev("ireland-medical-review-update-2026")[only three new patients] joined the national programme in 2026, up to early December.
]
