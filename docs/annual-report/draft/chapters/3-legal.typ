#import "../theme.typ": *
#let data = json("../data/report.json")
#let n = data.counts

#opener(3)[What does “legal”\ actually mean?][
  Cannabis is legal in #n.legal of the world’s #n.ranked countries. About #calc.round(data.legal_people_millions) million people live there, one in every #calc.round(1 / data.legal_people_share).

  In most of them you may own cannabis and grow it, but there is no shop or club to get it from, and giving a friend a gram is a crime.
]

// ---------- The table
#chart(
  [What an adult may do in the #n.legal countries where cannabis is legal],
  alt: "Table of 12 countries and five acts: get, carry in public, grow at home, give away, use in public. Canada and Uruguay allow all five in some form. Ten countries make giving cannabis away a crime.",
  note: [For a resident adult without a prescription, under national rules. Amounts are dried flower. “No source” means no organised legal supply for adults. Fines are the usual ticket or the highest fine. Religious exemptions, prescriptions and special rules near schools are left out. Uruguay’s drug law punishes unauthorised supply even when free; its official 2026 evaluation says sharing legally obtained cannabis is not penalised.],
  {
    key(("yes", "Allowed"), ("some", "Allowed for some, or in some places"), ("fine", "Fine"), ("no", "Crime"), ("none", "No legal source"))
    v(4mm)
    let cell(c) = grid(columns: (3.5mm, 1fr), column-gutter: 1.9mm, mark(c.at(0)), { set par(leading: 0.42em); text(size: 7.5pt, fill: if c.at(0) in ("yes", "some") { ink } else { soft }, c.at(1)) })
    let head(t) = text(size: 7.8pt, weight: 600, t)
    table(
      columns: (27mm, 1fr, 1fr, 1fr, 1fr, 1fr), column-gutter: 2.2mm, inset: (x: 0mm, y: 4.1mm), align: left + top,
      stroke: (x, y) => (bottom: 0.4pt + if y == 0 { ink } else { line-ink }),
      table.header(head[], head[Get it], head[Carry it in public], head[Grow it at home], head[Give it away], head[Use it in public]),
      ..data.rows.map(r => (text(size: 8.6pt, weight: 500, r.name), cell(r.get), cell(r.carry), cell(r.grow), cell(r.give), cell(r.use))).flatten(),
    )
  },
)

#pagebreak()

// ---------- Text
#statement[Only Canada and Uruguay allow all five.\ Only Canada sells cannabis to visitors.]

#section[Five ordinary things][
  We followed one adult, without a prescription, through five things people do with cannabis: getting it, carrying it, growing it, giving some away and using it outside the home.

  Growing at home is the one thing all #n.legal countries accept, although Quebec forbids it inside Canada. It comes with conditions. Uruguay and Grenada want growers to register. Germany asks for six months of residence. South Africa sets no limit on plants, as long as they are private and for your own use.
]

#section[In your pocket][
  #W(n.carry) of the #n.legal let an adult carry cannabis in public. The limit runs from 7 grams in Malta to 56 in Grenada.

  Luxembourg and South Africa protect only what happens at home. In Luxembourg, up to 3 grams in the street can bring a €145 ticket. In South Africa, carrying it in public is still a crime under a law from 1992. A law passed in 2024 would change that, but it has not started.
]

#section[In the street][
  Using cannabis in public brings a fine in #w(n.use_fine) of the #n.legal and is a crime in South Africa. Uruguay allows it wherever tobacco is allowed. Germany keeps it away from children, schools and, by day, pedestrian zones.
]

#section[Behind the wheel][
  In #w(6) of the #n.legal, a THC test alone can bring a penalty, even if nobody saw you drive badly: Canada, Czechia, Germany, Luxembourg, Malta and Uruguay. THC can stay in the blood after the effect has gone. The limits also measure different things: Czechia, Germany and Luxembourg test blood serum; Canada and Malta test whole blood; Uruguay punishes any trace.
]

#pagebreak()

// ---------- Sharing
#metadata(none)<finding>
#grid(columns: (auto, 1fr), column-gutter: 9mm, align: bottom,
  serif(118pt, fill: green, leading: 0.1em)[#n.give_crime],
  pad(bottom: 5mm, statement[of the #n.legal make it a crime\ to give a friend a gram.]))

#section[The missing gift][
  Two adults may each own cannabis and sit side by side. In #w(n.give_crime) of these countries, the moment one hands some to the other, the law sees a supplier.

  Germany’s law spells it out. Handing over cannabis, even for someone to use on the spot, can bring a fine or up to three years in prison. Read literally, that covers passing a joint.

  Canada draws the line at money. An adult may give another adult up to 30 grams, and any payment turns it into illegal sale.
]

#v(12mm)
#{
  let rows = data.rows.filter(r => "max_years" in r).sorted(key: r => -r.max_years)
  chart(
    [The longest prison term for supplying cannabis],
    alt: "Bars of maximum prison terms for supply. Malta and Trinidad and Tobago: life. South Africa 25 years, Grenada 20, Dominica and Saint Lucia 14, Antigua and Barbuda 7, Luxembourg 5, Germany 3, Czechia 1.",
    note: [Written maximum in years. A life term is drawn at the full width of the chart. These laws use the same offence for a dealer and for a gift between friends, so the figure is not the usual sentence. We found no counts of how often anyone is prosecuted for a gift. Higher terms for gangs, schools or large amounts are left out where the law lists them separately.],
    bars(rows.map(r => (r.name, calc.min(r.max_years, 30), if r.max_years == 99 { "Life" } else if r.max_years == 1 { "1 year" } else { str(r.max_years) })), max: 30, highlight: _ => false),
  )
}

#pagebreak()

// ---------- Two neighbours
#statement[Two neighbours. One has a garden.]

#v(9mm)
#{
  let dots(k, total) = box(width: 100%, {
    for i in range(total) {
      box(circle(radius: 2.3mm, fill: if i < k { green } else { none }, stroke: 0.7pt + if i < k { green } else { line-ink.darken(12%) }))
      h(1.5mm)
    }
  })
  let col(title, k, body) = {
    line(length: 100%, stroke: 0.6pt + ink); v(3mm)
    block(below: 7mm, text(size: 10.5pt, weight: 600, title))
    block(spacing: 0mm, serif(96pt, fill: green, leading: 0.1em)[#k])
    block(above: 8mm, below: 0mm, dots(k, n.legal))
    block(above: 5mm, below: 0mm, text(size: 9pt, body))
  }
  figure(kind: "chart", supplement: none, numbering: none,
    alt: "With a garden, an adult can grow legally in 12 of 12 countries. Without one, an adult has an organised legal source in 4 of 12.",
    align(left, grid(columns: (1fr, 1fr), column-gutter: 12mm,
      col([She can grow], n.grow, [countries let her grow cannabis at home.]),
      col([He cannot], n.get, [countries give him an organised legal source.]))))
}

#section[Legal, if you have space][
  In Canada, the neighbour without a garden can walk into a shop. In Uruguay he can register with a pharmacy or join a club. Germany and Malta offer clubs only, and only to residents. In the other #w(n.legal - n.get), a person without room for a plant has no legal place to get cannabis without a prescription.
]

#section[The first seed][
  Even the neighbour with the garden has to start somewhere. Of the eight countries without an organised source, only Czechia and Luxembourg let anyone sell her a seed. In Dominica, Saint Lucia and Trinidad and Tobago, our reading is that selling seeds is banned. In Antigua and Barbuda, Grenada and South Africa, the rules are unclear.

  Saint Lucia shows how odd this gets. Its rules let a grower obtain seeds, while its drug law restricts who may supply them.
]

#pagebreak()

// ---------- Uruguay and the decade
#statement[In Uruguay, more people rely on sharing\ than on the pharmacy.]

#v(9mm)
#chart(
  [How people in Uruguay most often got legal cannabis, #data.uruguay.year],
  alt: "Share of past-year users by usual legal source in 2024: shared 20.9%, pharmacy 9.4%, club 4.2%, own registered plants 2.9%.",
  note: [Percent of people who used cannabis in the past year. Together these sources make up #data.uruguay.total%. The rest named an illegal source or gave no clear answer. Source: Observatorio Uruguayo de Drogas, second evaluation of the cannabis law, 2026.],
  bars(data.uruguay.routes.map(((a, b)) => (a, b, str(b) + "%")), max: 21, label: 50mm, highlight: a => a.starts-with("Shared")),
)

#section[Why sharing matters][
  Uruguay was the first country to legalise cannabis, and it asks people where they get it. Among the legal ways, sharing came first, more than twice as common as the pharmacy.

  In #w(n.give_crime) of the #n.legal countries where cannabis is legal, sharing it like that is a crime.
]

#section[Ten years of reform][
  Since #data.decade.from, #data.decade.up countries have raised their score for possession. Of those, #data.decade.same have the same score for sharing as before. Only #w(data.decade.both.len()) raised both: #data.decade.both.slice(0, -1).join(", ") and #data.decade.both.last().

  Governments have mostly changed what one person may hold. They have rarely changed what two people may do.
]

#section[What could change][
  South Africa has already passed a law that would let one adult give cannabis to another in private. It is waiting for a start date. Saint Lucia’s parliament #ev("saint-lucia-cannabis-bills-passed-2026")[passed bills in December 2026] to license medicinal cannabis and protect growers who come forward. Grenada calls its #ev("grenada-decriminalisation-2026")[2026 reform] a first step and is drafting rules for growing and selling.

  Trinidad and Tobago is going the other way. A #ev("trinidad-cannabis-act-assented-2026")[law signed in November 2026] would keep the right to hold cannabis for people over 25. It still needs a start date.
]
