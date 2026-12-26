#import "../theme.typ": *
#let n = data.counts
#let by = data.beside.map(c => (c.id, c)).to-dict()

// ---------- 2 · The question
#pagebreak(weak: true)
#part.update(1)
#text(size: 8.6pt, weight: 600, fill: green)[The question]
#rule(strong: true, above: 2.6mm, below: 9mm)
#[#show heading: it => serif(44pt, it.body, leading: 0.16em)
#heading(level: 1)[Your neighbour can grow cannabis. You have nowhere to~grow~it. Can~they~give you~a~gram?]<question>]
#v(9mm)
#block(width: 92%, { set par(leading: 0.6em); text(size: 13pt)[In #w(n.give_crime) of the #w(n.legal) countries where cannabis is legal, the answer is no. Handing it over is a crime, even for free.] })
#v(9mm)
#chart(
  [An adult gives another adult a gram, for nothing],
  alt: "Twelve countries. A gift is allowed in Canada and, if the cannabis was legally obtained, in Uruguay. It is a crime in the other ten: " + data.rows.filter(r => r.give.at(0) == "no").map(r => r.name).join(", ") + ".",
  note: [National rules for adults in the countries the Index calls legal. #see("half", [Page #page-of("half")]) explains where we draw that line.],
  {
    let cell(r) = grid(columns: (7mm, 1fr), align: horizon, mark(r.give.at(0), r: 2.5mm), text(size: 10pt, weight: if r.give.at(0) == "no" { 400 } else { 600 }, r.name))
    grid(columns: (1fr, 1fr, 1fr), column-gutter: 4mm, row-gutter: 4.6mm, ..data.rows.map(cell))
    v(4mm)
    key(("yes", "Allowed"), ("some", "Allowed if legally obtained"), ("no", "A crime"))
  },
)
#section(above: 9mm)[In Czechia][
  Since #ev("czechia-home-grow-2026")[January 2026], adults aged 21 or more may grow three plants and carry 25 grams. Picture two neighbours who both qualify. One has a balcony. The other has a dark flat.

  If the first gives the second one gram, the giver risks up to a year in prison. The other may carry that gram home legally, because the law only asks how much you hold and whether it is for you.
]
#v(1fr)
#rule(below: 2.6mm)
#small[Czech #out("https://www.zakonyprolidi.cz/cs/1998-167#p5-12")[Act 167/1998, section 5(12) and (13)], and #out("https://www.zakonyprolidi.cz/cs/2009-40#p283a")[Criminal Code, section 283a(1)]. The last sentence is our reading of the text. We looked for counts of people prosecuted for a gift like this and found none.]

// ---------- 3 · What the report found, and where to find it
#sheet("findings", [This edition], [Reforms changed what one person may have, and rarely what two may do.],
  lead: [We follow that gap through the laws of #n.ranked countries, and through surveys that ask people where their cannabis comes from.], gap-after: 6mm)[
  #let item(name, title, body) = (
    grid.cell(stroke: (top: 0.45pt + line-ink), inset: (y: 4.1mm), context link(query(label(name)).first().location(), { block(spacing: 0mm, serif(16.5pt, title)); block(above: 2mm, below: 0mm, text(size: 9.2pt, fill: soft, body)) })),
    grid.cell(stroke: (top: 0.45pt + line-ink), inset: (y: 4.6mm), align: right, text(size: 9.4pt, weight: 600, page-of(name))))
  #grid(columns: (1fr, 14mm),
    ..item("shops", [When shops opened, friends stopped being the main source.], [In Canada, friends and family went from 60% to 15% as people’s usual source.]),
    ..item("half", [You can pass a joint in Switzerland, but not in Germany.], [Cannabis is illegal in the first and legal in the second. The law often comes in pieces.]),
    ..item("two", [Two countries made nearly all of the year’s gains.], [Czechia and Grenada legalised having and growing it. Sharing and buying stayed as they were.]),
    ..item("sharing", [No country has made sharing safer since 2022.], [The last one to do it was Thailand, which took most of it back.]),
    ..item("slowdown", [Reform slowed because a wave of medical laws ended.], [Scores rose #data.world.early.up times in 2017–19 and #data.world.late.up times in 2024–26.]),
    ..item("six", [Six in ten people live where one gram can mean prison.], [That is five billion people. Many cases end in a fine, and the law still allows a cell.]),
    ..item("executions", [At least #data.executions.total people were executed in cannabis cases.], [#data.executions.saudi of them died in Saudi Arabia, most for smuggling hashish.]),
  )
  #rule(strong: true, below: 3.4mm)
  #let go(name, body) = context link(query(label(name)).first().location(), [#body #h(1fr) #text(weight: 600, page-of(name))])
  #set text(size: 9.2pt)
  #grid(columns: (1fr, 1fr), column-gutter: 10mm, row-gutter: 3.6mm,
    go("twelve")[What may I do where it is legal?], go("countries")[Find my country],
    go("calendar")[What changed in 2026?], go("sure")[How sure are you?],
    go("dates")[What comes next?], go("about")[Who made this, and how?])
]

// ---------- 4 · Czechia and Germany
#sheet("nowhere", [Nowhere to grow], [Across the border, you could join a club.],
  lead: [In Czechia, the neighbour in the dark flat has no legal way to get cannabis without a prescription. In Germany, there are growing clubs. The Index still puts Czechia half a point ahead.],
  sources: [Czech #out("https://www.zakonyprolidi.cz/cs/1998-167#p5-12")[Act 167/1998] and #out("https://www.zakonyprolidi.cz/cs/2009-40#p283a")[Criminal Code] · #out("https://www.gesetze-im-internet.de/kcang/BJNR06D0B0024.html")[German Cannabis Act], sections 2, 3, 9, 16, 19 and 34 · #out("https://www.fdr.uni-hamburg.de/record/18530/files/EKOCAN_Zwischenbericht2.pdf?download=1#page=56")[EKOCAN, second interim report], table 4, p. 56, unweighted; the question had one answer])[
  #chart([What a resident in their thirties may do],
    alt: "Czechia: carry 25 grams, keep 100 grams at home, grow three plants, no club, no gifts, score 44. Germany: carry 25 grams, 50 grams in all, three plants, clubs for members, no gifts, score 43.5.",
    note: [For personal use, without a prescription, after living in the country for more than six months. The German 50 grams is the most you may own in total, at home and in your pocket.],
    table(columns: (1fr, 36mm, 36mm), align: (left, right, right), stroke: (x, y) => (bottom: 0.45pt + if y == 0 { ink } else { line-ink }), inset: (x: 0mm, y: 2.5mm),
      table.header([], text(weight: 600)[Czechia], text(weight: 600)[Germany]),
      [Carry in public], [25 g], [25 g],
      [Keep at home], [100 g], [50 g],
      [Grow at home], [3 plants], [3 plants],
      [Get it from a club], [No], text(fill: green, weight: 600)[As a member],
      [Give a neighbour a gram], [No], [No],
      table.cell(align: left + horizon)[Index score, out of 100], serif(19pt)[#one(by.CZ.score)], serif(19pt)[#one(by.DE.score)]))
  #section[Which is freer?][
    Czechia gets 6 out of 10 for having cannabis and Germany 5. Germany gets 3 for legal access and Czechia 1. The other four ratings are the same. Having counts for more in our score than access does, so Czechia comes out ahead. For someone with nowhere to grow, it may be the other way round.
  ]
  #section[A close call][
    Germany gets 3 for access although its clubs fit the description of a 4, which is what Malta has. The reason is that many regions still have few clubs. With a 4, Germany would score 44.5 and lead. One judgement can decide a place in the ranking, so we do not print one.
  ]
  #section[Few join][
    In 2025, researchers asked 892 people aged 18 to 24 who had used cannabis in the past year where they mostly got it. Three in four, 74.8%, said friends, acquaintances or relatives. Only 2.2% said a club, and 7.6% grew their own.
  ]
]

// ---------- 5 · Canada
#let ca = data.canada
#sheet("shops", [Canada], [When shops opened, friends stopped being the main source.],
  lead: [Canada began asking people where they get their cannabis just before its first legal shop opened. Here are its answers up to 2024.],
  sources: [#out("https://health-infobase.canada.ca/cannabis/")[Health Canada, Canadian Cannabis Survey], figure 3, “usual source” · #out("https://laws-lois.justice.gc.ca/eng/acts/C-24.5/section-9.html")[Cannabis Act, section 9], on giving cannabis to another adult])[
  #chart([Where people in Canada usually get their cannabis],
    alt: "Lines from 2018 to 2024. Friends and family fall from 60 to 15 percent. Legal shops rise from 37 percent in 2019 to 72 percent. Illegal sellers fall from 28 to 3 percent. " + "Growing it themselves goes from 7 to 5 percent.",
    note: [Percent of people who used cannabis in the past year. The 2018 survey ended before legal sales began. A small group named another source.],
    layout(s => {
      let (left, right, ht) = (8mm, 38mm, 66mm)
      let wd = s.width - left - right
      let px(i) = left + i / (ca.len() - 1) * wd
      let py(v) = ht * (1 - v / 80)
      let draw(key, color, name, thick, dy: 0mm) = {
        let p = ca.enumerate().filter(((i, r)) => r.at(key) != none).map(((i, r)) => (px(i), py(r.at(key)), r.at(key)))
        place(curve(stroke: (paint: color, thickness: thick, join: "round", cap: "round"), curve.move((p.at(0).at(0), p.at(0).at(1))), ..p.slice(1).map(q => curve.line((q.at(0), q.at(1))))))
        for q in (p.first(), p.last()) { place(dx: q.at(0) - 1.3mm, dy: q.at(1) - 1.3mm, circle(radius: 1.3mm, fill: color, stroke: 0.8pt + white)) }
        place(dx: p.first().at(0) - 1mm, dy: p.first().at(1) + if key == "legal" { 2.4mm } else { -5.4mm }, text(size: 9pt, weight: 600, fill: color)[#p.first().at(2)%])
        place(dx: px(ca.len() - 1) + 3.4mm, dy: p.last().at(1) - 1.7mm + dy, box(width: right - 3mm, text(size: 9pt, fill: color)[#text(weight: 600)[#p.last().at(2)%] #name]))
      }
      box(width: 100%, height: ht + 6mm, {
        for v in (0, 20, 40, 60, 80) {
          place(dx: left, dy: py(v), line(length: wd, stroke: if v == 0 { 0.5pt + soft } else { 0.4pt + faint }))
          place(dy: py(v) - 1.3mm, text(size: 7.6pt, fill: soft)[#v#if v == 80 [%]])
        }
        draw("illegal", grey, "illegal seller", 1.4pt, dy: 1.4mm)
        draw("grown", mid.darken(20%), "their own plants", 1.4pt, dy: -2mm)
        draw("social", ink, "friends or family", 2pt)
        draw("legal", green, "legal shop", 2pt)
        for (i, r) in ca.enumerate() { place(dx: px(i) - 6mm, dy: ht + 2.4mm, box(width: 12mm, align(center, text(size: 8pt, fill: soft, str(r.year))))) }
      })
    }))
  #section(above: 8mm)[Friends were allowed all along][
    An adult in Canada may give another adult up to 30 grams, as long as no money changes hands. So the law gave people no reason to stop getting it from friends. They went to the shop anyway. Over the same six years, the share who mostly bought from an illegal seller fell from #ca.first().illegal% to #ca.last().illegal%.
  ]
  #section[Four of the twelve][
    Canada is one of only #w(n.get) legal countries with a place to go. Uruguay has pharmacies and clubs. Germany and Malta have clubs for residents.

    In the other #w(n.legal - n.get), someone without a prescription can grow it, or depend on a person who breaks the law to hand it over.
  ]
]

// ---------- 6 · Uruguay
#let uy = data.uruguay
#let shared = uy.groups.at(0)
#let direct = uy.routes.slice(1).map(x => x.at(1)).sum()
#sheet("uruguay", [Uruguay], [In Uruguay, sharing is still the most common way to get it.],
  lead: [Pharmacies, clubs and registered growers have supplied cannabis for years. Yet four in ten users mostly get it from someone who shares it with them.],
  sources: [#out("https://www.gub.uy/junta-nacional-drogas/sites/junta-nacional-drogas/files/documentos/publicaciones/Regulacion_mar2026_0.pdf#page=85")[Second evaluation of the cannabis law, 2026], table 13, p. 85; we added its rows up into five groups · #out("https://www.gub.uy/junta-nacional-drogas/datos-y-estadisticas/encuestas/viii-encuesta-nacional-sobre-consumo-drogas-poblacion-general")[Survey design] · #out("https://www.impo.com.uy/bases/decretos-ley/14294-1974/34")[Decree-Law 14.294, article 34] · #out("https://impo.com.uy/bases/decretos/120-2014/38")[Decree 120/014, article 38]])[
  #chart([How people in Uruguay most often get their cannabis, #uy.year],
    alt: uy.groups.map(g => g.name + ": " + str(g.all) + " percent, of which legal " + str(g.legal)).join(". ") + ". Did not know or gave no answer: " + str(uy.unknown) + " percent.",
    note: [Percent of adults who used cannabis in the past year, in towns of 10,000 people or more. The other #uy.unknown% did not know where it came from or gave no answer.],
    {
      small({ swatch(green, [From a legal source]); h(5mm); swatch(ink, [From an illegal source]) })
      v(4.5mm)
      grid(columns: (50mm, 1fr), row-gutter: 4mm, align: horizon,
        ..uy.groups.map(g => (text(size: 9.4pt, g.name), layout(s => {
          let x(v) = (s.width - 18mm) * v / 40
          let bar(v, c) = if v > 0 { box(width: x(v), height: 7mm, fill: c, inset: (x: 2mm), align(left + horizon, if v > 4 { text(size: 8.4pt, weight: 600, fill: white, str(v)) })) }
          grid(columns: (auto, auto, auto), align: horizon, bar(g.legal, green), bar(g.illegal, ink), pad(left: 2.4mm, text(size: 10pt, weight: 600)[#g.all%]))
        }))).flatten())
    })
  #section(above: 8mm)[The last step][
    A customer buys a packet at the pharmacy and shares it with a friend. The sales record has a buyer. The survey has two users, and one of them got it from a friend.

    In #one(shared.legal)% of cases, what was shared had first been obtained legally. That is more than everyone who mostly went to a pharmacy, belonged to a club or registered their own plants: #one(direct)% together.
  ]
  #section[Two official texts][
    Uruguay’s drug law punishes supply without permission, even for free. The government’s own evaluation says that sharing legally obtained cannabis is not penalised. We follow the evaluation and count a gift as allowed. The other countries leave less doubt.
  ]
  #section[One route each][
    Users have to pick one legal source and register for it: pharmacy, club or their own plants. Changing your mind means changing your registration.
  ]
]

// ---------- 7 · Half legal
#sheet("half", [Outside the twelve], [Elsewhere, the law comes in pieces.],
  lead: [Pass a joint to a friend in Germany, where cannabis is legal, and the law calls it a crime. Do the same in Switzerland, where cannabis is illegal, and nobody can punish you for passing it.],
  sources: [Germany: #out("https://www.gesetze-im-internet.de/kcang/__34.html")[Cannabis Act, section 34(1), 8] · Switzerland: #out("https://www.fedlex.admin.ch/eli/cc/1952/241_241_245/de")[Narcotics Act, articles 19a and 19b] · Colombia: #out("https://normograma.dian.gov.co/dian/compilacion/docs/decreto_0811_2021.htm")[Decree 811 of 2021] and #out("http://www.secretariasenado.gov.co/senado/basedoc/constitucion_politica_1991_pr001.html")[Constitution, article 49] · Jamaica: #out("https://ncst.gov.jm/wp-content/uploads/2015/09/Ganja-FACT-SHEET-Amendment-to-Dangerous-Drug-ACT.pdf")[Ministry of Justice] · Belize: #out("https://www.oas.org/ext/Portals/33/adam/Content/1LAvBxqRKUevbza4NS5FZw/Text/Act-No.-47-of-2017-Misuse-of-Drugs-Amendment-Act-2017.pdf#page=4")[Act 47 of 2017] · Netherlands: #out("https://www.government.nl/themes/family-health-and-care/drugs/am-i-committing-a-criminal-offence-if-i-possess-produce-or-deal-in-drugs")[government] · Thailand: #out("https://med-cannabis.dtam.moph.go.th/q-and-a-faq")[health ministry]])[
  #chart([Six countries that allow one thing and forbid the next],
    alt: "Switzerland: carrying 10 grams is not punished, growing is a crime, buying only in trials, passing a joint is not punished. Colombia: 20 grams and 20 plants are not punished, buying and giving are crimes. Jamaica: a ticket for carrying, five plants a home allowed, no shops without a medical reason, giving is a crime. Belize: 10 grams lawful, everything else a crime. Netherlands: carrying up to 5 grams normally let go, plants seized, coffee shops tolerated, giving is a crime. Thailand: carrying is no offence, growing is free, buying needs a prescription, giving is an offence.",
    note: [For an adult without a prescription, under national rules.],
    {
      key(("yes", "Allowed"), ("some", "Not punished, tolerated or limited"), ("fine", "Fine"), ("no", "Crime"))
      v(2mm)
      rules((25mm, 1fr, 1fr, 1fr, 1fr), ([], [Carry it], [Grow it], [Buy it], [Pass a joint]), size: 7.8pt, inset: 2.6mm, (
        ([Switzerland], ("some", "Up to 10 g"), ("no", "Crime"), ("some", "In local trials"), ("some", "To share, free")),
        ([Colombia], ("some", "Up to 20 g"), ("some", "Up to 20 plants"), ("no", "Crime"), ("no", "Crime")),
        ([Jamaica], ("fine", "J$500 ticket"), ("yes", "5 a home"), ("no", "Medical only"), ("no", "Crime")),
        ([Belize], ("yes", "Up to 10 g"), ("no", "Crime"), ("no", "Crime"), ("no", "Crime")),
        ([Netherlands], ("some", "Up to 5 g let go"), ("some", "5 plants, seized"), ("some", "Coffee shops"), ("no", "Crime")),
        ([Thailand], ("some", "No offence"), ("yes", "Any number"), ("no", "Prescription only"), ("no", "Offence")),
      ))
    })
  #section[The seventh dot][
    Colombia is the first black dot on the cover. It scores #one(by.CO.score), the same as Grenada and three other legal countries. Its courts protect a personal dose, and a decree lets people grow 20 plants. The constitution still says that carrying and using drugs is prohibited. You can be left alone there without being allowed.
  ]
  #section[Where we draw the line][
    We call a country legal when national law lets an adult have cannabis and gives them a way to get it, by growing or buying, without a prescription or a personal permit. Belize misses out. It makes 10 grams lawful, but there is no lawful way to come by them. If we counted Belize, a gift would be a crime in 11 of 13 countries.
  ]
]

// ---------- 8 · The twelve
#sheet("twelve", [Where it is legal], [Twelve countries, five ordinary things],
  lead: [About #calc.round(data.legal_people_millions) million people live where it is legal, one in every #calc.round(1 / data.legal_people_share) worldwide. All #w(n.legal) let adults grow at home. After that, the answers differ.],
  sources: [We read the law of each country. The texts are listed under #see("sources", [Sources]).], gap-after: 6mm)[
  #chart([What an adult may do where cannabis is legal],
    alt: "Table of 12 countries and five acts: get it, carry it in public, grow it at home, give it away, use it in public. Canada and Uruguay allow all five in some form. Ten countries make giving cannabis away a crime.",
    note: [For a resident adult without a prescription, under national rules. Amounts are dried flower. A ticket is a fixed amount that ends the matter; “up to” is the highest fine a court may set. Religious exemptions and rules near schools are left out.],
    {
      key(("yes", "Allowed"), ("some", "Allowed for some, or in some places"), ("fine", "Fine"), ("no", "Crime"), ("none", "No shop or club"))
      v(2mm)
      rules((27mm, 1fr, 1fr, 1fr, 1fr, 1fr), ([], [Shop, pharmacy or club], [Carry it in public], [Grow it at home], [Give it away], [Use it in public]), inset: 3.35mm, size: 7.8pt,
        data.rows.map(r => (r.name, r.get, r.carry, r.grow, r.give, r.use)))
    })
]

// ---------- 9 · The small print
#sheet("smallprint", [Where it is legal], [The small print],
  lead: [Only Canada and Uruguay have a legal way to do all five things. Only Canada sells to visitors.],
  sources: [The laws of the #n.legal countries and the driving rules are listed under #see("sources", [Sources]). Seeds: our reading of each law, #out(site + "/data/")[seeds_trade in scores.csv].], gap-after: 3mm)[
  #section[In your pocket][
    #W(n.carry) of the #n.legal let an adult carry cannabis in public, from 7 grams in Malta to 56 in Grenada.

    Luxembourg protects only the harvest you keep at home. Up to 3 grams in the street can bring a €145 ticket. South Africa protects what adults do in private, which its top court said can also be outside the home. Carrying it in public is still a crime there. A law passed in 2024 would change that, and it has not started.
  ]
  #section[In the ground][
    Growing at home has conditions. Uruguay and Grenada want growers to register. Germany asks for six months of residence. Quebec forbids it inside Canada. South Africa sets no limit on plants, if they are private and for your own use.
  ]
  #section[The first seed][
    Even the neighbour with the balcony has to start somewhere. Of the #w(n.legal - n.get) countries without a shop or club, only Czechia and Luxembourg let anyone sell a seed. In Dominica, Saint Lucia and Trinidad and Tobago, our reading is that selling seeds is banned. In Antigua and Barbuda, Grenada and South Africa, the rules are unclear.
  ]
  #section[In the street][
    Using cannabis in public brings a fine in #w(n.use_fine) of the #n.legal and is a crime in South Africa. Uruguay allows it wherever tobacco is allowed. Germany keeps it away from children, schools and, by day, pedestrian zones.
  ]
  #section[Behind the wheel][
    In #w(6) of the #n.legal, a THC test alone can bring a penalty, even if you drove well: Canada, Czechia, Germany, Luxembourg, Malta and Uruguay. THC can stay in the blood after the effect has gone. Uruguay punishes any trace.
  ]
  #section[Friends and dealers][
    In most of the #w(n.give_crime) countries that punish a gift, the same offence covers a dealer. That is why the highest term on paper runs from one year in Czechia to life in Malta and in Trinidad and Tobago. It does not show what a friend would get.
  ]
]
