#import "../theme.typ": *
#let by = data.moved26.map(c => (c.id, c)).to-dict()
#let label-of = (possession: "Having it", cultivation: "Growing it", enforcement: "Light policing", sharing: "Sharing it", consumption: "Using it", access: "Getting it legally")
#let gains = data.moved26.filter(m => m.to > m.from).map(m => m.to - m.from)
#let top-two = by.GD.to - by.GD.from + by.CZ.to - by.CZ.from

// ---------- 10 · Two countries
#sheet("two", [2026], [Two countries made almost all the gains.], starts: 2,
  lead: [Czechia and Grenada gained #one(top-two) of the #one(gains.sum()) points added around the world in 2026. In both, the same four freedoms grew. Sharing and legal access stayed where they were.],
  sources: [Czechia: #out("https://www.zakonyprolidi.cz/cs/1998-167#p5-12")[Act 167/1998]. Grenada: Act 1 of 2026, listed with every other event under #see("sources", [Sources]).])[
  #chart([Six freedoms, at the end of 2025 and of 2026],
    alt: "Czechia: having 3 to 6, growing 2 to 4, light policing 5 to 6, using 4 to 5, sharing 1 and access 1 unchanged. Grenada: having 1 to 5, growing 1 to 4, light policing 2 to 6, using 1 to 3, sharing 1 and access 0 unchanged.",
    note: [Points out of 10. More points for policing mean that people are left alone more.],
    {
      small({ point(false, [2025]); h(5mm); point(true, [2026], color: green); h(5mm); point(true, [No change], color: grey) })
      v(4.5mm)
      grid(columns: (1fr, 1fr), column-gutter: 9mm,
        ..("CZ", "GD").map(id => {
          let c = by.at(id)
          text(size: 10pt, weight: 600)[#c.name] ; h(2mm); text(size: 9pt, fill: soft)[#one(c.from) → #one(c.to)]
          v(4mm)
          let order = ("possession", "cultivation", "enforcement", "consumption", "sharing", "access")
          before-after(order.map(k => { let f = c.freedoms.find(f => f.name == k); (label-of.at(k), f.from, f.to) }), label: 29mm, tail: 18mm)
        }))
    })
  #section[Grenada][
    Since #ev("grenada-decriminalisation-2026")[February], adults of 21 and over may have 56 grams, and a household may grow four plants. Some old convictions are cleared. Selling is still a crime, and there is no shop. The ministry says growers must register before they plant.
  ]
  #section[Czechia][
    Since #ev("czechia-home-grow-2026")[1 January], adults of 21 and over may keep 100 grams at home, carry 25 and grow three plants. In June the prime minister announced #ev("czechia-tightening-plan-2026")[18 stricter measures]. At the time, none of them had been adopted.
  ]
  #section[One point each][
    Ukraine went from #one(by.UA.from) to #one(by.UA.to) when #ev("ukraine-first-medical-dispensing-2026")[patients first received medical cannabis]. Moldova fell from #one(by.MD.from) to #one(by.MD.to) after #ev("moldova-drug-penalties-2026")[lengthening prison terms for supply], which includes giving. No other score moved.
  ]
]

// ---------- 11 · Zero points
#let st = data.still
#sheet("zero", [2026], [A fine more than doubled.\ The score did not move.],
  lead: [Our score moves when a country crosses from one step to the next. Laws can change people’s lives without taking them that far.],
  sources: [#out("https://www.interieur.gouv.fr/actualites/actualites-du-ministere/loi-ripost-avancee-majeure-pour-securite-des-francais")[French interior ministry] · #out("https://moz.gov.ua/en/in-ukraine-the-first-dispensing-of-medical-cannabis-products-has-been-carried-out")[Ukrainian health ministry] · All other sources are with the events under #see("sources", [Sources]).])[
  #chart([Six changes the score did not capture],
    alt: "France: on-the-spot fine from 200 to 500 euros, score 14. Indonesia: four-year minimum prison term removed, score 0. Vietnam: no more death penalty for selling, score 2.5. Ireland: some first cases go to health services, score 14. Germany: insurers stop paying for flower, score 43.5. United States: medical cannabis moved to a milder category, score 33.5.",
    note: [Score out of 100, the same at the end of 2025 and of 2026.],
    {
      let row(id, name, what, who) = (text(size: 9.6pt, weight: 600, name), text(size: 9.4pt, what), text(size: 9.4pt, fill: soft, who), serif(17pt, one(st.at(id))))
      let h(t) = text(size: 8.2pt, weight: 600, t)
      set par(leading: 0.55em)
      table(columns: (28mm, 1.25fr, 1fr, 11mm), inset: (x, y) => (left: 0mm, right: if x == 3 { 0mm } else { 5mm }, y: 2.7mm), align: (left + top, left + top, left + top, right + top),
        stroke: (x, y) => (bottom: 0.45pt + if y == 0 { ink } else { line-ink }),
        table.header(h[Country], h[What changed], h[What stayed], h[Score]),
        ..row("FR", [France], ev("france-fixed-fine-2026")[The on-the-spot fine went from €200 to €500], [Use is still a crime]),
        ..row("ID", [Indonesia], ev("indonesia-prison-minimums-removed-2026")[Judges no longer have to give at least four years for having or planting cannabis], [They may still give twelve]),
        ..row("VN", [Vietnam], ev("vietnam-drug-sales-death-penalty-2026")[Selling drugs no longer carries death], [Producing them still does]),
        ..row("IE", [Ireland], ev("ireland-health-referral-scheme-2026")[Some first cases can go to health services, not court], [Possession is still a crime]),
        ..row("DE", [Germany], ev("germany-flower-reimbursement-ended-2026")[Public health insurance stopped paying for cannabis flower], [Doctors can still prescribe it]),
        ..row("US", [United States], ev("us-medical-schedule-iii-2026")[State medical cannabis moved to a milder drug category], [All other cannabis stays in the strictest]))
    })
  #section[Three patients][
    On 11 June, in the city of Vinnytsia, a woman with multiple sclerosis and two war veterans became the first people in Ukraine to be given prescribed cannabis capsules. The law that allowed it was two years old. The ministry reported six working pharmacies in the whole country.

    That was worth one point in our score. It would be a mistake to take the point for the size of the change.
  ]
]

// ---------- 12 · The calendar
#sheet("calendar", [2026], [The year, month by month], gap-after: 5mm)[
  #let item(m, id, body) = (text(size: 8.6pt, fill: soft, m), { set par(leading: 0.55em); text(size: 9.2pt, ev(id, body)) })
  #let col(title, state, ..items) = {
    line(length: 100%, stroke: 0.6pt + ink); v(2.6mm)
    text(size: 10.5pt, weight: 600)[#if state != none { mark(state); h(2mm) }#title]; v(4mm)
    grid(columns: (9mm, 1fr), row-gutter: 4.3mm, ..items.pos().flatten())
  }
  #grid(columns: (1fr, 1fr), column-gutter: 12mm,
    {
      col([More freedom], "yes",
        item([Jan], "czechia-home-grow-2026")[Czechia legalises having and growing cannabis],
        item([Jan], "indonesia-prison-minimums-removed-2026")[Indonesia drops minimum prison terms for having or planting it],
        item([Feb], "grenada-decriminalisation-2026")[Grenada legalises having and growing it],
        item([Apr], "us-medical-schedule-iii-2026")[The United States moves state medical cannabis to a milder drug category],
        item([Jun], "us-alabama-medical-sales-open-2026")[Alabama’s first medical dispensary opens],
        item([Jun], "ukraine-first-medical-dispensing-2026")[Ukraine’s first patients get their medicine],
        item([Jun], "illinois-doubled-possession-limits-2026")[Illinois doubles the amount an adult may have],
        item([Jun], "georgia-tiny-resin-prison-ruling-2026")[Georgia’s top court rules out prison in a case over a trace of hashish],
        item([Sep], "ireland-health-referral-scheme-2026")[Ireland starts sending some first cases to health services],
        item([Dec], "vietnam-drug-sales-death-penalty-2026")[Vietnam ends the death penalty for selling drugs])
      v(8mm)
      col([Voters said no to going back], none,
        item([Nov], "massachusetts-question-8-rejected-2026")[Massachusetts keeps its cannabis shops],
        item([Nov], "idaho-hjr4-rejected-2026")[Idaho keeps the right to vote on legalisation])
    },
    {
      col([Less freedom], "no",
        item([Jan], "netherlands-hhc-banned-2026")[The Netherlands bans HHC, a hemp product explained on the next page],
        item([Mar], "maldives-third-amendment-commencement-2026")[The Maldives’ death penalty for importing drugs takes effect],
        item([May], "greece-hemp-flower-ban-2026")[Greece bans buying and using hemp flower],
        item([May], "armenia-penalty-increase-2026")[Armenia doubles fines for small amounts and for use],
        item([Jun], "uzbekistan-public-use-penalties-2026")[Uzbekistan allows detention for using drugs in public],
        item([Jul], "sweden-thca-banned-2026")[Sweden bans THCA, the raw form of THC],
        item([Jul], "germany-flower-reimbursement-ended-2026")[German health insurers stop paying for cannabis flower],
        item([Aug], "france-fixed-fine-2026")[France raises its on-the-spot fine to €500],
        item([Aug], "moldova-drug-penalties-2026")[Moldova raises fines and lengthens prison terms],
        item([Oct], "tanzania-seed-possession-law-2026")[Tanzania extends its ban to seeds],
        item([Dec], "us-hemp-ban-takes-effect-2026")[The United States caps THC in hemp products])
      v(8mm)
      col([Signed, but not started], none,
        item([Nov], "trinidad-cannabis-act-assented-2026")[Trinidad and Tobago would let only people over 25 have cannabis])
    })
  #v(1fr)
  #small[A selection from the #out(site + "/history/")[full history]. Each line links to its entry. The date is when the change took effect or, for votes, rulings and openings, when it happened.]
]

// ---------- 13 · Hemp
#sheet("hhc", [2026], [The hemp loophole is closing.],
  lead: [Hemp is cannabis with very little THC, the substance that makes people high. Many countries allow it. Manufacturers learned to turn legal hemp into products that make people high all the same.],
  sources: [All events on this page are listed with their sources under #see("sources", [Sources]).])[
  #chart(
    [Six countries and Macau put HHC on their drug lists in 2026],
    alt: "A line for the year 2026. The rule took effect in the Netherlands in January, Portugal and Kuwait in May and Macau in August. It was adopted in Kazakhstan in February, Czechia in March and Kyrgyzstan in August.",
    note: [Our history records the day a rule was adopted for some countries and the day it took effect for others. Czechia #ev("czechia-hhc-banned-2024")[first banned HHC in March 2024] and moved it back to its main drug list this year. We may have missed some countries.],
    layout(s => {
      let at(m, d) = (s.width - 4mm) * ((m - 1) * 30.4 + d) / 365
      let rows = (("Netherlands", 1, 28, 0, true, "netherlands-hhc-banned-2026"), ("Kazakhstan", 2, 24, 1, false, "kazakhstan-hhc-scheduled-2026"), ("Czechia", 3, 16, 0, false, "czechia-hhc-banned-2026"), ("Portugal", 5, 9, 1, true, "portugal-hhc-control-2026"), ("Kuwait", 5, 31, 0, true, "kuwait-hhc-scheduled-2026"), ("Kyrgyzstan", 8, 14, 1, false, "kyrgyzstan-hhc-controls-2026"), ("Macau", 8, 18, 0, true, "macau-hhc-control-2026"))
      small({ point(true, [Took effect]); h(5mm); point(false, [Adopted]) })
      v(2mm)
      box(width: 100%, height: 24mm, {
        place(dy: 12mm, line(length: 100%, stroke: 0.4pt + ink))
        for (name, m, d, side, force, id) in rows {
          let px = at(m, d)
          place(dx: px - 1.4mm, dy: 10.6mm, circle(radius: 1.4mm, fill: if force { ink } else { white }, stroke: 0.8pt + ink))
          place(dx: px - 15mm, dy: if side == 0 { 5mm } else { 16mm }, box(width: 30mm, align(center, text(size: 8.4pt, ev(id, name)))))
        }
        for (m, t) in ((1, "Jan"), (12, "Dec")) { place(dx: if m == 1 { 0mm } else { s.width - 8mm }, dy: 20.5mm, box(width: 8mm, align(if m == 1 { left } else { right }, text(size: 8pt, fill: soft, t)))) }
      })
    }))
  #section[What HHC is][
    HHC is usually made from hemp and acts much like THC. Shops could sell it because many drug laws did not name it. In 2022, 23 countries and territories had reported it. By 2025, 56 had.

    The United Nations #ev("un-hhc-scheduled-2025")[put it under control in December 2025], and countries in the drug treaty now have to do the same.
  ]
  #section[The American cap][
    A 2018 law had made hemp legal in the United States, and drinks, gummies and vapes that make people high grew into a market of their own. Since #ev("us-hemp-ban-takes-effect-2026")[11 December], a whole container may hold no more than 0.4 milligrams of THC and similar substances. Most of these products lost their legal status that day.
  ]
  #section[Two courts][
    On 2 December, an American appeals court #ev("us-fourth-circuit-hhc-rule-2026")[struck down the federal rule] that had listed HHC as an illegal drug. In April, Spain’s Supreme Court ruled that selling #ev("spain-supreme-court-cbd-flower-2026")[hemp flower with little THC] can be punished as drug trafficking.
  ]
]
