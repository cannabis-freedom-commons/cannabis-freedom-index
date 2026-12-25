#import "../theme.typ": *
#let data = json("../data/report.json")
#let g = data.gram.counts
#let e = data.executions
#let time(h) = { let m = calc.round(h * 60); if m < 120 { str(m) + " minutes" } else { let r = calc.rem(m, 60); str(calc.quo(m, 60)) + " hours" + if r > 0 { " " + str(r) + " minutes" } } }

#opener(4)[What prohibition\ costs people][
  In #g.prison of #data.counts.ranked countries, the law lets a court lock you up for a single gram of cannabis.

  Police in 16 European countries together record a cannabis use offence about once a minute.

  At least #e.total people were executed in cannabis cases in 2026, most of them for smuggling hashish.
]

#bignum(g.prison)[countries where one gram\ can mean prison]
#v(9mm)
#chart(
  [What the law allows for one gram in public, first offence],
  alt: "One dot per country. Legal " + str(g.legal) + ", not punished " + str(g.tolerated) + ", fine or treatment " + str(g.civil) + ", not a crime but detention possible " + str(g.detention) + ", a crime without prison " + str(g.criminal_no_prison) + ", a crime that can bring prison " + str(g.prison) + ", depends on the state " + str(g.varies) + ", not clear " + str(g.unclear) + ".",
  note: [One dot is one country. The case is an adult with one gram of herbal cannabis. The chart shows the most the written law allows, which is often far more than people receive. Prison includes other custody under criminal law, such as weekend arrest. Detention outside criminal law lasts from days to three months. Luxembourg and South Africa, two of the 12 countries of chapter 3, punish carrying it in public.],
  tally((
    ([Legal], g.legal, "green"),
    ([Not punished], g.tolerated, "green-ring"),
    ([Fine or treatment], g.civil, "ring"),
    ([Detention, not a crime], g.detention, "half"),
    ([A crime, without prison], g.criminal_no_prison, "grey"),
    ([A crime that can bring prison], g.prison, "full"),
    ([Depends on the state], g.varies, "faint"),
    ([Not clear], g.unclear, "faint"),
  )),
)

#section[The law and the outcome][
  Finland, Denmark, Iceland, Norway and Sweden are among the #g.prison. Their laws allow prison, and a case like this normally ends in a fine. We found no worldwide count of how often one gram leads to a cell.
]

#section[The longest terms][
  In at least #data.gram.five_years countries the maximum is five years or more. Mauritania sets #link(site + "/country/mr/", underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"))[fifteen to thirty years]) for having any amount. The Philippines sets #link(site + "/country/ph/", underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"))[at least twelve years]) for any amount under 300 grams. Nigeria sets #link(site + "/country/ng/", underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"))[at least fifteen]), though small cases often end shorter through plea deals.

  In Bangladesh, 60 grams of herbal cannabis can bring up to five years in prison. For 60 grams of hashish, made from the same plant, #link("https://bdlaws.minlaw.gov.bd/act-print-1276.html", underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"))[the law allows death]).
]

#pagebreak()

#metadata(none)<finding>
#let c = data.caught
#let under = underline.with(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"))
#statement[Together, police in 16 European countries record\ a cannabis use offence every minute.]
#v(8mm)
#chart(
  [Offences of using cannabis or having it for yourself, #c.year],
  alt: "Bars. " + c.rows.slice(0, 9).map(r => r.name + " " + thousand(r.offences)).join(", ") + ". Seven other countries together " + thousand(c.rows.slice(9).map(r => r.offences).sum()) + ".",
  note: [Offences recorded by the police, #thousand(c.total) in all. Dealing and trafficking are not included. An offence is not a conviction, and one person can be counted more than once. Countries count in different ways, so compare a country with itself over time. Source: EU Drugs Agency, Statistical Bulletin 2026.],
  bars((..c.rows.slice(0, 9).map(r => (r.name, r.offences, thousand(r.offences))), ([Seven others], c.rows.slice(9).map(r => r.offences).sum(), thousand(c.rows.slice(9).map(r => r.offences).sum()))), max: c.rows.first().offences, highlight: _ => false),
)

#section[Not a crime, still a case][
  More than half of these cases were in Spain. Having cannabis in public is not a crime there, but it brings #link(site + "/country/es/", under[a fine of at least €601]).
]

#section[After legalisation][
  Germany made possession #ev("germany-cannabis-act-2024")[legal for adults on 1 April 2024]. Police there recorded #thousand(c.germany_before) offences in 2023 and #thousand(c.rows.find(r => r.id == "de").offences) in 2024, although the old law still applied until the end of March.
]

#section[Who is missing][
  France, the United Kingdom, Poland and the Netherlands have not sent this figure for years, so the true number for Europe is higher. We found no worldwide count for cannabis alone. The United Nations counts all drugs together.
]

#pagebreak()

#metadata(none)<finding>
#bignum(e.total)[people, at least, were executed\ in cannabis cases in 2026]
#v(9mm)
#chart(
  [Executions in cannabis cases, 2026],
  alt: "Fifty dots: 45 in Saudi Arabia, 4 in Iran and 1 in Singapore.",
  note: [One dot is one person. We searched up to 25 December and found the last case on 12 December. #context link(query(<cases>).first().location(), underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"))[Page #counter(page).at(query(<cases>).first().location()).first() lists every case with its source.]) Some also involved other drugs. The true number may be higher, because Iran and Singapore often do not say which drug a case involved.],
  tally((([Saudi Arabia], e.saudi, (r: 1.7mm)), ([Iran], e.iran, (r: 1.7mm)), ([Singapore], e.singapore, (r: 1.7mm)))),
)

#section[Who they were][
  #e.ethiopian of the #e.saudi people executed in Saudi Arabia were Ethiopian, put to death #ev("saudi-arabia-hashish-executions-april-august-2026")[between April] and #ev("saudi-arabia-ethiopian-hashish-executions-oct-dec-2026")[December]. Six were #ev("saudi-arabia-somali-hashish-executions-january-2026")[Somali], five were #ev("saudi-arabia-citizen-hashish-execution-2026")[Saudi citizens] and one came from Oman. Most had been convicted of smuggling hashish. #ev("saudi-arabia-ethiopian-hashish-executions-2026")[Ten Ethiopians] died in two days, on 23 June and 27 July. The authorities said all ten had smuggled hashish. Human Rights Watch reported that a smuggler had forced one of them to carry khat, a mild stimulant. We count him, because the state named hashish. The year before, Human Rights Watch counted #ev("saudi-arabia-execution-record-2025")[98 executions for hashish alone].

  Singapore executed #ev("singapore-cannabis-execution-2026")[Omar bin Yacob Bamadhaj] for bringing in one kilogram of cannabis. The judge had no choice about the sentence. Iran executed four men in three weeks for selling hashish, in #ev("iran-ferdows-hashish-execution-2026")[Ferdows], #ev("iran-bandar-abbas-hashish-execution-2026")[Bandar Abbas], #ev("iran-babolsar-hashish-execution-2026")[Babolsar] and #ev("iran-dezful-bisivand-hashish-execution-2026")[Dezful].
]

#section[Two directions][
  Vietnam #ev("vietnam-drug-sales-death-penalty-2026")[ended the death penalty for selling drugs] in December, but kept it for producing them. It also #ev("vietnam-death-sentence-commutations-2026")[changed thousands of death sentences] to life in prison.

  In the Maldives, a law that allows death for #ev("maldives-third-amendment-commencement-2026")[importing more than 350 grams] of cannabis took effect in March. Courts in #ev("egypt-sohag-hashish-death-sentences-2026")[Egypt] and #ev("kuwait-lebanese-cannabis-death-sentences-2026")[Kuwait] passed new death sentences in hashish cases.
]

#pagebreak()

#statement[Two tickets, both for 500 dollars.\ One takes 85 times longer to earn.]
#v(8mm)
#chart(
  [Working time at the minimum wage to pay a ticket for one gram],
  alt: "Jamaica 71 minutes, Barbados 18 hours 40 minutes, Palau 100 hours.",
  note: [Gross pay on 1 December 2026, first ticket, paid on time. Jamaica’s ticket is 500 Jamaican dollars, Barbados’s 200 Barbados dollars and Palau’s 500 US dollars. Three examples with a fixed fine and a general minimum wage.],
  bars(data.tickets.map(t => (t.country, t.hours, time(t.hours))), max: 118, highlight: _ => false),
)

#section[The price of a small fine][
  In Jamaica, a worker on the minimum wage earns enough to pay the ticket in a little over an hour. In Palau, where the 500 dollars are American, it takes two and a half weeks of full-time work. Both tickets cover up to two ounces.
]

#section[A little lighter][
  Some countries eased their penalties in 2026. Indonesia #ev("indonesia-prison-minimums-removed-2026")[dropped its four-year minimum] for having or planting cannabis. Ireland began #ev("ireland-health-referral-scheme-2026")[sending some first-time cases] to health services instead of court. Just before the year began, Botswana #ev("botswana-low-level-possession-amendment-2025")[ruled out prison] for 60 grams or less.
]

#section[A little heavier][
  France raised its on-the-spot fine for drug use #ev("france-fixed-fine-2026")[to €500]. Armenia #ev("armenia-penalty-increase-2026")[doubled its fines] for small amounts. Tanzania #ev("tanzania-seed-possession-law-2026")[extended its ban to seeds], under a section of the law where the minimum is thirty years in prison.
]
