#import "../theme.typ": *

// ---------- 26 · Dates
#sheet("dates", [2027], [What already has a date], starts: 6,
  lead: [We will come back to every line on these two pages in the next report and say what happened.],
  sources: [Each entry links to its history page, and its sources are listed under #see("sources", [Sources]).])[
  #heading(level: 2)[Set by law or by a regulator]
  #v(3mm)
  #dated((
    ([1 January], [European Union], [#ev("eu-hemp-leaf-tea-thc-2027")[A limit on THC in hemp tea] starts to apply.]),
    ([14 January], [Ukraine], [Patients can #ev("ukraine-medical-pharmacy-dispensing-2026")[collect cannabis medicine made for them] at another pharmacy of the same company.]),
    ([16 January], [Bermuda], [Comments close on a plan to let #ev("bermuda-medical-cannabis-draft-2026")[pharmacies fill cannabis prescriptions] without a separate government permit.]),
    ([1 March], [Vietnam], [The rest of the #ev("vietnam-drug-sales-death-penalty-2026")[new penal code] starts. The end of the death penalty for selling drugs already applies.]),
    ([1 July], [Virginia, United States], [The first shops for adults may open. The state has approved rules for #ev("virginia-retail-regulations-2026")[up to 163 of them].]),
  ))
  #v(9mm)
  #heading(level: 2)[Governments’ own targets]
  #v(3mm)
  #dated((
    ([By March], [The Bahamas], [The health minister aims to start #ev("bahamas-cannabis-rollout-2027-announced-2026")[a regulated cannabis industry].]),
    ([By March], [Bosnia and Herzegovina], [One of its two halves plans #ev("bosnia-rulebook-delayed-2026")[rules for prescribing cannabis], after missing its target for 2026.]),
    ([June], [Ireland], [A review of #ev("ireland-medical-review-update-2026")[who can get medical cannabis] should be finished. Only three new patients joined the national programme in 2026, up to early December.]),
  ))
]

// ---------- 27 · Open decisions, and the two neighbours again
#sheet("open", [2027], [What someone still has to decide], gap-after: 3mm)[
  #let s(t, b) = section(above: 5.2mm, t, b)
  #s[United States][
    The head of the drug agency can accept or reject #ev("dea-judge-schedule-i-recommendation-2026")[a judge’s advice] to keep cannabis outside medical programmes in the strictest category.
  ]
  #s[South Africa][
    A law passed in 2024 is waiting to start. #ev("south-africa-draft-regulations-2026")[Draft limits] would let an adult have 750 grams, also in public, and grow five plants.
  ]
  #s[Thailand][
    A bill to #ev("thailand-cannabis-control-bill-review-2026")[limit cannabis to medical use] has passed its legal review. Parliament still has to vote.
  ]
  #s[Germany][
    Ministers called the 2024 law #ev("germany-second-evaluation-2026")[a mistake]. The official evaluation found no rise in use that could be put down to it.
  ]
  #s[Trinidad and Tobago][
    The government has to start the law that would #ev("trinidad-cannabis-act-assented-2026")[let only people over 25] have cannabis.
  ]
  #s[Saint Lucia][
    Parliament approved #ev("saint-lucia-cannabis-bills-passed-2026")[licences for medicinal cannabis] and protection for growers who come forward. Will anyone receive a licence?
  ]
  #s[Iran][
    Officials say a new law would cut the number of drug offences that carry death #ev("iran-drug-law-amendment-eight-to-two-2026")[from eight to two]. No text has been published, and parliament has not passed it.
  ]
  #v(9mm)
  #rule(strong: true, below: 6mm)
  #serif(26pt)[And the two neighbours?]
  #v(5mm)
  #block(width: 97%, { set par(leading: 0.6em); text(size: 11pt)[
    Any one of three changes would give the neighbour in the dark flat a legal gram: a right to give a little to another adult, as in Canada; a club, as in Germany and Malta; or a shop or pharmacy, as in Canada and Uruguay. We found none of them in reports of the Czech government’s #ev("czechia-tightening-plan-2026")[18 measures].

    Next year we will ask the same question first. In #w(data.counts.give_crime) of #w(data.counts.legal) legal countries, the answer today is no.
  ] })
]
