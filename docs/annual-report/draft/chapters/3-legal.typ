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
  note: [For a resident adult without a prescription, under national rules. Amounts are dried flower. “No shop or club” means no organised legal supply for adults; growing at home may still be allowed. Fines are the usual ticket or the highest fine. Religious exemptions and special rules near schools are left out.],
  {
    key(("yes", "Allowed"), ("some", "Allowed for some, or in some places"), ("fine", "Fine"), ("no", "Crime"), ("none", "No shop or club"))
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
#statement[Only Canada and Uruguay have a legal way\ to do all five. Only Canada sells to visitors.]

#section[Five ordinary things][
  We followed one adult, without a prescription, through five things people do with cannabis: getting it, carrying it, growing it, giving some away and using it outside the home.

  Growing at home is the one thing all #n.legal countries accept, although Quebec forbids it inside Canada. It comes with conditions. Uruguay and Grenada want growers to register. Germany asks for six months of residence. South Africa sets no limit on plants, as long as they are private and for your own use.
]

#section[One way at a time][
  In Uruguay you have to choose. Whoever registers to grow at home cannot also use a pharmacy or join a club. The law treats up to 40 grams as meant for your own use.

  On sharing, two official texts differ. The drug law punishes unauthorised supply, even for free. The government’s evaluation of 2026 says sharing legally obtained cannabis is not penalised. The table follows the evaluation.
]

#section[In your pocket][
  #W(n.carry) of the #n.legal let an adult carry cannabis in public. The limit runs from 7 grams in Malta to 56 in Grenada.

  Luxembourg protects only the harvest you keep at home. Up to 3 grams in the street can bring a €145 ticket. South Africa protects what an adult does in private, which its Constitutional Court said can be outside the home too. Carrying cannabis in public is still a crime there. A law passed in 2024 would change that, but it has not started.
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

#v(10mm)
#{
  let rows = data.rows.filter(r => "max_years" in r).sorted(key: r => -r.max_years)
  let r = 1.35mm
  let top = 25
  chart(
    [The longest prison term for supplying cannabis],
    alt: "Written maximum for supply. Malta: life, or 10 years before a magistrate. Trinidad and Tobago: life, or 10. South Africa 25 years. Grenada 20, or 5. Dominica and Saint Lucia 14, or 3. Antigua and Barbuda 7, or 2. Luxembourg 5, Germany 3, Czechia 1.",
    note: [Written maximum in years. Life terms stand apart because they have no place on a scale of years. These laws use one offence for a dealer and for a gift between friends, so the chart shows how far that offence reaches. It does not show what a gift usually brings, and we found no counts of how often one is prosecuted. Higher terms for gangs, schools or large amounts are left out where the law lists them separately.],
    {
      small({ box(baseline: 0.3mm, circle(radius: 1.2mm, stroke: 0.7pt + ink)); h(1.3mm); [Tried by a magistrate, where the law sets a separate limit]; h(5mm); box(baseline: 0.3mm, circle(radius: 1.2mm, fill: ink)); h(1.3mm); [Highest court] })
      v(4mm)
      grid(columns: (38mm, 1fr, 16mm), row-gutter: 4.3mm, align: (left + horizon, left + horizon, right + horizon),
        ..rows.map(c => {
          let life = c.max_years == 99
          let low = c.at("max_lower", default: none)
          (text(size: 8.6pt, c.name),
          layout(s => {
            let x(v) = (s.width - 8mm) * v / top
            let val(v, side) = place(dx: x(v) + if side == left { -7.4mm } else { 2.4mm }, dy: 0.35mm, box(width: 5mm, align(if side == left { right } else { left }, text(size: 7.8pt, weight: 500, str(v)))))
            box(width: 100%, height: 3mm, {
              place(dy: 1.5mm, line(length: s.width - 8mm, stroke: 0.4pt + line-ink))
              if low != none and not life { place(dx: x(low), dy: 1.5mm, line(length: x(c.max_years) - x(low), stroke: 1.1pt + ink)) }
              if low != none { place(dx: x(low) - r, dy: 1.5mm - r, circle(radius: r, fill: white, stroke: 0.8pt + ink)); val(low, if life { right } else { left }) }
              if not life { place(dx: x(c.max_years) - r, dy: 1.5mm - r, circle(radius: r, fill: ink)); val(c.max_years, right) }
            })
          }),
          if life { text(size: 8.6pt, weight: 600)[Life] } else { [] })
        }).flatten())
    },
  )
}

#pagebreak()

// ---------- Uruguay and the decade
#let routes = data.uruguay.routes
#let shared = routes.at(0).at(1)
#let others = routes.slice(1).map(x => x.at(1)).sum()
#statement[In Uruguay, sharing supplies more people\ than pharmacies, clubs and registered\ plants together.]

#v(9mm)
#chart(
  [How people in Uruguay most often got legal cannabis, #data.uruguay.year],
  alt: "Share of adult past-year users by usual legal source in 2024: shared 20.9%, pharmacy 9.4%, club 4.2%, own registered plants 2.9%.",
  note: [Percent of adults who used cannabis in the past year, by the source they used most often. Together these four make up #data.uruguay.total%. The rest named an illegal source or gave no clear answer. The survey counts people, and shared cannabis may first have come from a pharmacy. Source: Observatorio Uruguayo de Drogas, second evaluation of the cannabis law, 2026, table 13.],
  bars(data.uruguay.routes.map(((a, b)) => (a, b, str(b) + "%")), max: 21, label: 50mm, highlight: a => a.starts-with("Shared")),
)

#section[Why sharing matters][
  Uruguay was the first country to legalise cannabis, and it asks people where they get it. Of the adults who had used it in the past year, #one(shared)% mostly got it from someone who shared legal cannabis. Pharmacies, clubs and registered plants came to #one(others)% together.

  In #w(n.give_crime) of the #n.legal countries where cannabis is legal, sharing it like that is a crime.
]

#section[Ten years of reform][
  We compared #data.decade.from with #data.year. In #data.decade.up countries the score for possession is higher now. In #data.decade.same of those, the score for sharing is the same as it was. Only #w(data.decade.both.len()) rose on both: #data.decade.both.slice(0, -1).join(", ") and #data.decade.both.last().

  Governments have mostly changed what one person may hold. They have rarely changed what two people may do.
]

#section[What could change][
  South Africa has already passed a law that would let one adult give cannabis to another in private. It is waiting for a start date. Saint Lucia’s parliament #ev("saint-lucia-cannabis-bills-passed-2026")[passed bills in December 2026] to license medicinal cannabis and protect growers who come forward. Grenada calls its #ev("grenada-decriminalisation-2026")[2026 reform] a first step and is drafting rules for growing and selling.

  Trinidad and Tobago is going the other way. A #ev("trinidad-cannabis-act-assented-2026")[law signed in November 2026] would keep the right to hold cannabis for people over 25. It still needs a start date.
]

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
      col([With a garden], n.grow, [countries let her grow cannabis at home.]),
      col([Without one], n.get, [countries have a shop, pharmacy or club for him.]))))
}

#section[Legal, if you have space][
  In Canada, the neighbour without a garden can walk into a shop. In Uruguay he can register with a pharmacy or join a club. Germany and Malta offer clubs only, and only to residents. In the other #w(n.legal - n.get), a person without room for a plant has no legal place to get cannabis without a prescription.
]

#section[The first seed][
  Even the neighbour with the garden has to start somewhere. Of the eight countries without a shop or club, only Czechia and Luxembourg let anyone sell her a seed. In Dominica, Saint Lucia and Trinidad and Tobago, our reading is that selling seeds is banned. In Antigua and Barbuda, Grenada and South Africa, the rules are unclear.

  Saint Lucia shows how odd this gets. Its rules let a grower obtain seeds, while its drug law restricts who may supply them.
]
