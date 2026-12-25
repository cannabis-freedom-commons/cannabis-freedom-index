#import "../theme.typ": *
#let data = json("../data/report.json")
#let g = data.gram.counts
#let e = data.executions
#let time(h) = { let m = calc.round(h * 60); if m < 120 { str(m) + " minutes" } else { let r = calc.rem(m, 60); str(calc.quo(m, 60)) + " hours" + if r > 0 { " " + str(r) + " minutes" } } }

#opener(4)[What prohibition\ costs people][
  In #g.prison of #data.counts.ranked countries, the law lets a court lock you up for a single gram of cannabis.

  In 2026, at least #e.total people were executed in cannabis cases.
]

#metadata(none)<finding>
#bignum(g.prison)[countries where one gram\ can mean prison]
#v(9mm)
#chart(
  [What the law allows for one gram in public, first offence],
  alt: "One dot per country. Legal 11, not punished 14, fine or similar outside criminal law 28, a crime without prison 15, a crime that can bring prison 124, depends on the state 3, not clear 1.",
  note: [One dot is one country. The case is an adult with one gram of herbal cannabis. “Legal” is Switzerland and ten of the 12 countries of chapter 3; Luxembourg and South Africa punish carrying it in public. The chart shows the most the written law allows, which is often far more than people receive. “Prison” includes other custody under criminal law.],
  tally((
    ([Legal], g.legal, (fill: green)),
    ([Not punished], g.tolerated, (fill: green, ring: true)),
    ([Fine, notice or treatment], g.civil, (fill: ink, ring: true)),
    ([A crime, without prison], g.criminal_no_prison, (fill: rgb("#a5a39b"))),
    ([A crime that can bring prison], g.prison, (fill: ink)),
    ([Depends on the state], g.varies, (fill: soft, ring: true)),
    ([Not clear], g.unclear, (fill: soft, ring: true)),
  )),
)

#section[The law and the outcome][
  Finland, Denmark, Norway and Sweden are among the #g.prison. Their laws allow prison, and a case like this normally ends in a fine. We found no worldwide count of how often one gram leads to a cell. The chart shows the power each state keeps for itself.
]

#section[The longest terms][
  In at least #data.gram.five_years countries the maximum is five years or more. Mauritania sets #link(site + "/country/mr/", underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"))[fifteen to thirty years]) for having any amount. The Philippines sets #link(site + "/country/ph/", underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"))[at least twelve years]) for any amount under 300 grams. Nigeria sets #link(site + "/country/ng/", underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"))[at least fifteen]), though small cases often end shorter through plea deals.
]

#section[Same plant, other sentence][
  In Bangladesh, having 60 grams of herbal cannabis can bring up to five years in prison. For having 60 grams of hashish, made from the same plant, #link("https://bdlaws.minlaw.gov.bd/act-print-1276.html", underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"))[the law allows death]).
]

#pagebreak()

#bignum(e.total)[people, at least, were executed\ in cannabis cases in 2026]
#v(9mm)
#chart(
  [Executions in cannabis cases, 2026],
  alt: "Fifty dots: 45 in Saudi Arabia, 4 in Iran and 1 in Singapore.",
  note: [One dot is one person. Cases with a known date, up to 12 December. Some also involved other drugs. The true number may be higher, because Iran and Singapore often do not say which drug a case involved.],
  tally((([Saudi Arabia], e.saudi, (r: 1.7mm)), ([Iran], e.iran, (r: 1.7mm)), ([Singapore], e.singapore, (r: 1.7mm)))),
)

#section[Who they were][
  #e.ethiopian of the #e.saudi people executed in Saudi Arabia were Ethiopian, put to death #ev("saudi-arabia-hashish-executions-april-august-2026")[between April] and #ev("saudi-arabia-ethiopian-hashish-executions-oct-dec-2026")[December]. Six were #ev("saudi-arabia-somali-hashish-executions-january-2026")[Somali], five were #ev("saudi-arabia-citizen-hashish-execution-2026")[Saudi citizens] and one came from Oman. Most had been convicted of smuggling hashish. #ev("saudi-arabia-ethiopian-hashish-executions-2026")[Ten Ethiopians] died in two days, on 23 June and 27 July. Human Rights Watch reported that one of them had been forced to carry khat, a mild stimulant, and not hashish. The year before, it counted #ev("saudi-arabia-execution-record-2025")[98 executions for hashish alone].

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
