#import "../theme.typ": *
#let g = data.gram.counts
#let e = data.executions
#let living(k) = data.gram.living.find(r => r.group == k)

// ---------- 18 · 100 people
#let hundred = (
  ("full", living("prison").of_100, [can go to prison]),
  ("half", living("detention").of_100, [can be detained, although it is not a crime]),
  ("ring", living("civil").of_100 + living("criminal_no_prison").of_100, [can be fined, sent to treatment or punished in another way]),
  ("faint", living("varies").of_100 + living("unclear").of_100, [live where it depends on the state, or is not clear]),
  ("green-ring", living("tolerated").of_100, [are not punished, although it is not legal]),
  ("green", living("legal").of_100, [may carry it legally]),
)
#assert(hundred.map(r => r.at(1)).sum() == 100)
#sheet("six", [Punishment], [Six in ten people live where one gram can mean prison.], starts: 4,
  lead: [One gram is enough for a joint or two. We looked up the most that the law allows in every country when an adult is caught with it for the first time.],
  sources: [Penalty tables in the #out(site + "/data/")[country profiles] · #out("https://data.worldbank.org/indicator/SP.POP.TOTL")[World Bank, total population], mostly 2025])[
  #chart(
    [If the world were 100 people, each with one gram in public],
    alt: "One hundred dots in six groups. " + str(hundred.at(0).at(1)) + " people can go to prison, " + str(hundred.at(1).at(1)) + " can be detained, " + str(hundred.at(2).at(1)) + " can be fined or punished in another way, for " + str(hundred.at(3).at(1)) + " it depends on the state, " + str(hundred.at(4).at(1)) + " are not punished and " + str(hundred.at(5).at(1)) + " may carry it legally.",
    note: [One dot is one person in a hundred. Adults, first offence, herbal cannabis. Prison includes other custody under criminal law, such as weekend arrest. Shares are of the whole population, children included.],
    {
      let marks = hundred.map(((kind, k, _)) => range(k).map(_ => kind)).flatten()
      layout(s => grid(columns: (s.width / 20,) * 20, row-gutter: 2.4mm, ..marks.map(m => answer-dot(m, r: 2.9mm))))
      v(7mm)
      grid(columns: (8mm, 11mm, 1fr), row-gutter: 3.4mm, align: horizon,
        ..hundred.map(((kind, k, what)) => (answer-dot(kind, r: 1.6mm), serif(17pt)[#k], what)).flatten())
    })
  #section[Five billion people][
    About #one(living("prison").people / 1e9) billion people live in the #living("prison").countries countries where a court may lock them up. This is what the law allows. Many people would get less, and the next page shows why that matters.
  ]
  #section[Locked up without a crime][
    Another #one(living("detention").people / 1e9) billion live in #w(living("detention").countries) countries where a gram is not a crime, but the state can still detain them. In some it is for days, in others for up to three months. Most of these people live in China.
  ]
]

// ---------- 19 · Countries
#sheet("gram", [Punishment], [#g.prison countries allow a cell for one gram.],
  lead: [That is two countries in three. What a person really gets can be very different, even between countries with the same dot.],
  sources: [Penalty tables in the #out(site + "/data/")[country profiles] · Netherlands: #out("https://wetten.overheid.nl/BWBR0001941/")[Opium Act, article 11] and #out("https://www.government.nl/themes/family-health-and-care/drugs/am-i-committing-a-criminal-offence-if-i-possess-produce-or-deal-in-drugs")[government] · Bangladesh: #out("https://bdlaws.minlaw.gov.bd/act-print-1276.html")[Narcotics Control Act 2018]])[
  #chart(
    [The most the law allows for one gram in public, first offence],
    alt: "One dot per country. Legal " + str(g.legal) + ", not punished " + str(g.tolerated) + ", fine or treatment " + str(g.civil) + ", not a crime but detention possible " + str(g.detention) + ", a crime without prison " + str(g.criminal_no_prison) + ", a crime that can bring prison " + str(g.prison) + ", depends on the state " + str(g.varies) + ", not clear " + str(g.unclear) + ".",
    note: [One dot is one country. #see("countries", [The table from page #page-of("countries")]) shows the answer for each. Luxembourg and South Africa, two of the #w(data.counts.legal) legal countries, still punish carrying cannabis in public.],
    tally((
      ([Legal], g.legal, "green"),
      ([Not punished], g.tolerated, "green-ring"),
      ([Fine or treatment], g.civil, "ring"),
      ([Detention, not a crime], g.detention, "half"),
      ([A crime, without prison], g.criminal_no_prison, "grey"),
      ([A crime that can bring prison], g.prison, "full"),
      ([Depends on the state], g.varies, "faint"),
      ([Not clear], g.unclear, "faint"),
    ), gutter: 3.8mm, label: 50mm))
  #section[A law and a habit][
    The Netherlands is one of the #g.prison. Its law allows a month in custody for a small amount. In practice, police take up to five grams away and prosecutors let the case go. In Denmark, Finland, Iceland, Norway and Sweden, a case like this normally ends in a fine. We found no worldwide count of how often one gram leads to a cell.
  ]
  #section[At the other end][
    In at least #data.gram.five_years countries the maximum is five years or more. Mauritania sets #country("mr", [fifteen to thirty years]) for having any amount. The Philippines sets #country("ph", [at least twelve]) for less than 300 grams. Nigeria sets #country("ng", [at least fifteen]), though small cases often end sooner through plea deals.
  ]
  #section[The same plant][
    In Bangladesh, 60 grams of herbal cannabis can bring up to five years. For 60 grams of hashish, which is made from the same plant, the law allows death.
  ]
]

// ---------- 20 · Tickets
#let time(h) = { let m = calc.round(h * 60); if m < 120 { str(m) + " minutes" } else { let r = calc.rem(m, 60); str(calc.quo(m, 60)) + " hours" + if r > 0 { " " + str(r) + " minutes" } } }
#let ticket(c) = data.tickets.find(t => t.country == c)
#sheet("tickets", [Punishment], [Two tickets, both for 500 dollars.\ One takes 85 times longer to earn.],
  lead: [In Jamaica and Palau, being caught with a gram brings a fixed fine of 500 dollars. In Jamaica the dollars are Jamaican, in Palau they are American.],
  sources: [Jamaica: #out("https://moj.gov.jm/sites/default/files/pdf/Dangerous%20Drugs%20Act%20Fact%20Sheet%20Booklet.pdf#page=3")[ticket], #out("https://jis.gov.jm/minimum-wage-moves-to-17000-up-from-16000/")[wage] · Barbados: #out("https://gisbarbados.gov.bb/blog/police-official-clarifies-cannabis-legislation/")[ticket], #out("https://gisbarbados.gov.bb/blog/minimum-wage-increases-in-effect-from-january-21-2026/")[wage] · Palau: #out("https://palaulaw.gov.pw/pnc/34")[ticket], #out("https://www.ilo.org/sites/default/files/2026-05/ilo%20-%20Employment%20Guide%20%20for%20Migrant%20Workers%20and%20Employers%20Republic%20of%20Palau%20A4%202026-05-13.pdf#page=24")[wage]])[
  #assert(calc.round(ticket("Palau").hours / ticket("Jamaica").hours) == 85)
  #chart(
    [How long someone on the minimum wage works to pay the ticket],
    alt: "Jamaica 71 minutes, Barbados 18 hours 40 minutes, Palau 100 hours.",
    note: [Gross pay on 1 December 2026, first ticket, paid on time. The Barbados ticket is 200 Barbados dollars. These are three examples where the law sets a fixed fine and a general minimum wage.],
    bars(data.tickets.map(t => (t.country, t.hours, time(t.hours))), max: 118, highlight: _ => false, gutter: 5mm, thick: 4.5mm, label: 28mm))
  #section[What it takes][
    A Jamaican worker earns the ticket in a little over an hour. In Palau it takes two and a half weeks of full-time work. The law calls both a minor matter, and both cover up to two ounces, about 56 grams.
  ]
  #section[Lighter in 2026][
    Just before the year began, Botswana #ev("botswana-low-level-possession-amendment-2025")[ruled out prison] for 60 grams or less. Indonesia #ev("indonesia-prison-minimums-removed-2026")[dropped its four-year minimum] for having or planting cannabis. Ireland began #ev("ireland-health-referral-scheme-2026")[sending some first cases] to health services.
  ]
  #section[Heavier in 2026][
    France raised its on-the-spot fine #ev("france-fixed-fine-2026")[from €200 to €500], or €400 if you pay quickly. Armenia #ev("armenia-penalty-increase-2026")[doubled its fines] for small amounts. Tanzania #ev("tanzania-seed-possession-law-2026")[extended its ban to seeds], under a section of the law whose minimum is thirty years in prison.
  ]
]

// ---------- 21 · Police
#let c = data.caught
#let de = c.rows.find(r => r.id == "de").offences
#let es = c.rows.find(r => r.id == "es").offences
#sheet("police", [Punishment], [Germany changed its law. The police wrote up far fewer people.],
  lead: [Germany made having cannabis legal for adults on 1 April 2024. That year police recorded #thousand(de) offences of using it or having it for yourself. The year before, it was #thousand(c.germany_before).],
  sources: [#out("https://www.euda.europa.eu/data/stats2026/dlo_en#displayTable:DLO-03-2-0")[EU Drugs Agency, Statistical Bulletin 2026], table DLO-03-2-0, and its notes on methods])[
  #chart([Cannabis use and possession offences in Germany],
    alt: "2023: " + thousand(c.germany_before) + ". 2024: " + thousand(de) + ".",
    note: [Recorded by the police, without dealing or trafficking. One person can be counted more than once. The old law still applied for the first three months of 2024.],
    bars((("2023", c.germany_before, thousand(c.germany_before)), ("2024", de, thousand(de))), max: c.germany_before, highlight: r => r == "2024", gutter: 4mm, thick: 6mm, label: 16mm))
  #section[Still a third][
    The offences did not disappear. The old law still applied until the end of March, and having more than the limit is still an offence. The figures do not say how many cases of 2024 belong to which.
  ]
  #section[Not a crime, still a case][
    Having cannabis in public is not a crime in Spain. It brings #country("es", [a fine of at least €601]). Spain reported #thousand(es) cases in 2024, the most of the #c.countries European countries that sent a figure to the EU’s drugs agency.
  ]
  #section[No European total][
    It is tempting to add the countries up. We don’t, because they count different things. Some report offences, some people, some arrests or convictions. The agency itself warns against comparing them. Each figure is useful for following one country over time.
  ]
  #section[Who is missing][
    France, the United Kingdom, Poland and the Netherlands have not sent this figure for years. We found no worldwide count for cannabis alone.
  ]
]

// ---------- 22 · Executions
#sheet("executions", [Punishment], [At least #e.total people were executed in cannabis cases.],
  lead: [Of these, #e.ethiopian were Ethiopians put to death in Saudi Arabia for smuggling hashish.],
  sources: [Each case is listed with its source #see("cases", [on the next page]).])[
  #chart(
    [Executions in cannabis cases, 2026],
    alt: str(e.total) + " dots: " + str(e.saudi) + " in Saudi Arabia, " + str(e.iran) + " in Iran and " + str(e.singapore) + " in Singapore.",
    note: [One dot is one person. We searched up to 25 December and found the last case on 12 December. Some cases also involved other drugs. The true number may be higher, because Iran and Singapore often do not say which drug a case involved.],
    tally((([Saudi Arabia], e.saudi, (r: 1.9mm)), ([Iran], e.iran, (r: 1.9mm)), ([Singapore], e.singapore, (r: 1.9mm))), gutter: 5.4mm))
  #section[Saudi Arabia][
    The #e.ethiopian Ethiopians died #ev("saudi-arabia-hashish-executions-april-august-2026")[between April] and #ev("saudi-arabia-ethiopian-hashish-executions-oct-dec-2026")[December]. Of the other #w(e.saudi - e.ethiopian), six were #ev("saudi-arabia-somali-hashish-executions-january-2026")[Somali], five were #ev("saudi-arabia-citizen-hashish-execution-2026")[Saudi citizens] and one came from Oman.

    #ev("saudi-arabia-ethiopian-hashish-executions-2026")[Ten Ethiopians] died on two days, 23 June and 27 July. The authorities said all ten had smuggled hashish. Human Rights Watch reported that a smuggler had forced one of them to carry khat, a mild stimulant. We count him, because the state named hashish.

    The year before, Human Rights Watch counted #ev("saudi-arabia-execution-record-2025")[98 executions for hashish alone].
  ]
  #section[Singapore][
    Singapore executed #ev("singapore-cannabis-execution-2026")[Omar bin Yacob Bamadhaj] for bringing in one kilogram of cannabis. The judge had no choice about the sentence.
  ]
  #section[Iran][
    Iran executed four men in three weeks for selling hashish, in #ev("iran-ferdows-hashish-execution-2026")[Ferdows], #ev("iran-bandar-abbas-hashish-execution-2026")[Bandar Abbas], #ev("iran-babolsar-hashish-execution-2026")[Babolsar] and #ev("iran-dezful-bisivand-hashish-execution-2026")[Dezful].
  ]
  #section[Elsewhere][
    Vietnam ended the death penalty for selling drugs and #ev("vietnam-death-sentence-commutations-2026")[changed thousands of death sentences] to life in prison. In the Maldives, a law that allows death for #ev("maldives-third-amendment-commencement-2026")[importing more than 350 grams] took effect. Courts in #ev("egypt-sohag-hashish-death-sentences-2026")[Egypt] and #ev("kuwait-lebanese-cannabis-death-sentences-2026")[Kuwait] passed new death sentences in hashish cases.
  ]
]

// ---------- 23 · Every case
#sheet("cases", [Punishment], [The #e.total people we counted],
  lead: [We counted a case when it had a date and a source that names cannabis or hashish. The offence is what the authorities or a prisoners’ rights group reported.], gap-after: 5mm)[
  #set text(size: 8.4pt)
  #set par(leading: 0.45em)
  #let head(t) = text(size: 8pt, weight: 600, t)
  #table(columns: (24mm, 24mm, 12mm, 27mm, 1fr, 37mm), inset: (x, y) => (left: 0mm, right: if x in (2, 5) { 0mm } else { 3mm }, y: 1.72mm),
    align: (x, y) => (if x == 2 { right } else { left }) + top,
    stroke: (x, y) => (bottom: if y == 0 { 0.5pt + ink } else { 0.3pt + line-ink }),
    table.header(head[Date], head[Country], head[People], pad(left: 4mm, head[From]), head[Offence], head[Source]),
    ..e.cases.map(c => (
      day(c.date), c.country, str(c.people),
      pad(left: 4mm, (Somali: "Somalia", Ethiopian: "Ethiopia", Saudi: "Saudi Arabia", Omani: "Oman").at(if c.nationality == none { "" } else { c.nationality }, default: "–")),
      c.offence,
      out(c.source, c.outlet))).flatten())
  #v(3mm)
  #small[A dash means that the source did not give a nationality.]
]
