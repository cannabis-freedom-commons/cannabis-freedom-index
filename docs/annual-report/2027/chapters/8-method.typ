#import "../theme.typ": *
#let t = data.weights
#let n = data.counts
#let pc(v) = str(calc.round(v * 100)) + "%"

// ---------- 32 · Weights
#sheet("sure", [How sure are we?], [The top and the trend hold.\ Middle places do not.],
  lead: [Our score counts having and growing cannabis most. Someone else could weigh the six freedoms differently, so we tried it #thousand(t.half.draws) times.],
  sources: [#out(site + "/data/")[Scores and yearly panel]. The calculation is in the report’s #out("https://github.com/cannabis-freedom-commons/cannabis-freedom-index")[public source files].])[
  #chart(
    [Where each country lands when the weights change],
    alt: str(n.ranked) + " vertical lines, one for each country in order of rank. The lines are short for the freest countries and grow long in the middle of the table, where a country can move by dozens of places.",
    note: [Each line is one country, from the freest on the left. It covers the middle 90% of the places the country took. In each test, the weight of every freedom was moved up or down at random by as much as half. The green dot is the place it has with our weights. Countries with the same score share a place.],
    layout(s => {
      let (left, ht) = (9mm, 62mm)
      let step = (s.width - left) / t.half.ranges.len()
      let y(r) = ht * (r - 1) / (n.ranked - 1)
      box(width: 100%, height: ht + 4mm, {
        for r in (1, 50, 100, 150, n.ranked) {
          place(dx: left, dy: y(r), line(length: s.width - left, stroke: 0.4pt + faint))
          place(dy: y(r) - 1.2mm, box(width: left - 2mm, align(right, text(size: 7.8pt, fill: soft, str(r)))))
        }
        for (i, c) in t.half.ranges.enumerate() {
          let x = left + (i + 0.5) * step
          place(dx: x, dy: y(c.low), line(angle: 90deg, length: calc.max(0.3mm, y(c.high) - y(c.low)), stroke: 1pt + ink))
          place(dx: x - 0.5mm, dy: y(c.rank) - 0.5mm, circle(radius: 0.5mm, fill: green))
          // one line named, so that a reader can see how to read the others
          if c.id == "CN" {
            place(dx: x - 66mm, dy: y(c.high) + 1.2mm, box(width: 62mm, align(right, text(size: 8.6pt)[#text(weight: 600)[China] is number #c.rank with our weights\ and usually landed between #c.low and #c.high])))
            place(dx: x - 3.4mm, dy: y(c.high) + 2.4mm, line(end: (3mm, -2.4mm), stroke: 0.5pt + ink))
          }
        }
      })
    }))
  #section[The top holds][
    Canada and Uruguay stayed among the top three in every test, and Canada came first in #pc(t.half.first.share) of them. With completely random weights, neither fell below #(("first", "second", "third", "fourth", "fifth", "sixth").at(t.any.top_two_worst - 1)).
  ]
  #section[So do the ups and downs][
    We compared every country with itself a year earlier, for ten years. In none of the #thousand(data.rubric.compared) comparisons did one freedom grow while another shrank. So the number of rises and falls stays the same whatever the weights, as long as every freedom counts for something.
  ]
  #section[Middle places do not][
    #t.sharing_a_score of the #n.ranked countries share their score with at least one other. Two more points would move a typical country up #w(t.two_points_more.typical) places, and one country up #t.two_points_more.most. That is why our table runs from A to Z.
  ]
]

// ---------- 33 · Doubts
#sheet("doubts", [How sure are we?], [What we are least sure of],
  lead: [These are the judgements that could change something you read in this report.], gap-after: 3mm)[
  #let s(t, b) = section(above: 5.6mm, t, b)
  #s[Which countries are legal][
    Belize lets an adult have 10 grams, and Colombia’s courts protect a personal dose. We count neither as legal and explain why on #see("half", [page #page-of("half")]). A stricter reader might also leave out South Africa, where the full law has not started.
  ]
  #s[A gift in Uruguay][
    The drug law and the government’s own evaluation point in different directions. We follow the evaluation. If a court disagreed, Canada would be the only legal country where an adult may give a gram away.
  ]
  #s[Access in Germany][
    We gave 3 out of 10. Our own guide could support a 4, and Germany would then pass Czechia.
  ]
  #s[One person’s judgement][
    Nobody has scored the same countries a second time without seeing our answers, so we cannot say how often two people would agree. No outside expert has reviewed this edition.
  ]
  #s[Small changes][
    Many yearly changes are a point or two, and recent ones are easier to notice. Without the small ones the slowdown is weaker, but it is still there.
  ]
  #v(7mm)
  #chart(
    [The slowdown, with small changes left out],
    alt: t.by_size.map(r => (if r.min == 0 { "All changes" } else { str(r.min) + " points or more" }) + ": rises " + str(r.early.up) + " then " + str(r.late.up) + ", falls " + str(r.early.down) + " then " + str(r.late.down)).join(". ") + ".",
    note: [Yearly changes in the scores of #n.ranked countries. The periods do not depend on a lucky choice of years either: counted in every three years in a row since 2017–19, the rises were #data.world.windows.map(r => str(r.up)).slice(0, -1).join(", ") and #data.world.windows.last().up.],
    {
      let head(x) = text(size: 8.4pt, weight: 600, x)
      table(columns: (1.6fr, 1fr, 1fr, 1fr, 1fr), inset: (x: 0mm, y: 2.4mm), align: (x, y) => if x == 0 { left } else { right }, stroke: (x, y) => (bottom: 0.4pt + if y == 0 { ink } else { line-ink }),
        table.header(head[Changes counted], head[Rose 2017–19], head[Rose 2024–26], head[Fell 2017–19], head[Fell 2024–26]),
        ..t.by_size.map(r => (if r.min == 0 [All] else [#r.min points or more], str(r.early.up), str(r.late.up), str(r.early.down), str(r.late.down))).flatten())
    })
]

#let q(title, body) = grid.cell[#text(weight: 600, title)\ #body]
#let pairs(..cells) = { set par(leading: 0.68em, spacing: 0.9em); set text(size: 9.4pt); grid(columns: (1fr, 1fr), column-gutter: 10mm, row-gutter: 7.5mm, ..cells) }

// ---------- 34 · Method
#sheet("method", [Method], [How we count])[
  #pairs(
    q([The score], [Each country gets 0 to 10 points for six freedoms. They count towards a total of 100: possession 25, growing 25, enforcement 20, sharing 10, use 10 and access 10. We score national law for an adult and what we know of how it is applied.]),
    q([Which countries], [This report counts #n.ranked countries. Territories and disputed places have their own profiles on the site and are left out of the counts here.]),
    q([What counts as legal], [National law lets adults have cannabis, within limits, and gives them a lawful way to get it without a prescription or a personal permit. The United States is missing because federal law still bans it, whatever a state allows.]),
    q([Past years], [Scores for earlier years are worked out from the dated changes in our history, so they describe today’s countries looking back. A new find in the archives can change them.]),
    q([One gram], [The case is an adult with one gram of herbal cannabis in public, on a first offence. We took the most the written law allows, from each country’s penalty table. Where the table did not answer the question, we read the law or profile by hand.]),
    q([Milder in practice], [A star in the country table marks #w(data.gram.milder.len()) countries whose law allows prison for a gram and where the usual result is a fine or no case. We checked this only where the law and the usual result are known to be far apart, so other countries may deserve a star too.]),
    q([Executions], [We counted cases with a date and a source that names cannabis or hashish. #data.world.death countries in our data have a law that allows death for a cannabis offence. #out("https://hri.global/wp-content/uploads/2026/03/HRI-GO-Death-penalty-drugs-2025-FINAL.pdf")[Harm Reduction International] keeps its own list for all drugs. The two lists share 27 countries.]),
    q([Surveys], [The surveys in Canada, Germany and Uruguay asked different people different questions. We compare each with itself and never one country with another. The German answers were not weighted, so they may not describe all young adults in Germany who use cannabis.]),
    q([What is missing], [Rules of single states, regions and cities, the price of legal cannabis, and how often police act. Three recent falls, in Ecuador, Georgia and Thailand, rest mainly on press reports and legal guides.]),
    q([Check it yourself], [Every score, change and source is at #out(site + "/data/")[cannabisfreedom.fyi/data]. #if edition.final [This is version #edition.version. It uses the data of #as-of.] else [This is version #edition.version, a draft. Its figures use the data of #as-of and will be run again after 31 December.]]),
  )
]

// ---------- 35 · About
#let repo = "https://github.com/cannabis-freedom-commons/cannabis-freedom-index"
#sheet("about", [About], [Who made this])[
  #pairs(
    q([The project], [The Cannabis Freedom Index is an open project. Its contributors keep the scores, the history and this report. All of the data and every change to it are #out(repo)[public].]),
    q([Who pays], [The index has no ads and sells nothing. #out(site + "/support/")[Donations] help with the domain, the AI models, and access to books and legal sources. A donation buys no say in a score or a text.]),
    q([Made with AI], [AI models did most of the research, calculation and writing, directed by a person. The text and charts were made with Claude Opus 5.6 from Anthropic. GPT-6.3 Astra from OpenAI did early research and reviewed a draft. The country profiles and the history behind them were researched with these and other models.]),
    q([How it was checked], [Every statement has to rest on a source that was opened and read. For this edition we went back to the legal texts of the #n.legal legal countries and to the reports behind each execution. AI can misread a law, and so can people. The sources are listed so that you can check.]),
    q([Found a mistake?], [Tell us by #out(repo + "/issues")[opening an issue on GitHub]. A link to the law itself helps most. Issues are public, so leave out anything private. Corrections to the data appear in the #out(site + "/changelog/")[changelog].]),
    q([Using it], [You may copy, adapt and republish the text, charts and data, also commercially, under #out("https://creativecommons.org/licenses/by/4.0/")[Creative Commons Attribution 4.0]. Data from others, such as prices and surveys, keeps its own terms.]),
    grid.cell(colspan: 2)[#text(weight: 600)[How to cite it]\ Cannabis Freedom Index (2027). _The State of Cannabis Freedom 2027._ #out(site + "/report/2027/")[cannabisfreedom.fyi/report/2027]],
    grid.cell(colspan: 2)[#text(weight: 600)[Not legal advice]\ Laws change, and police do not apply them the same way everywhere. Check the current law before you act, and ask a lawyer where it matters.],
  )
]
