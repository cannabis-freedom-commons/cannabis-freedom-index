#import "../theme.typ": *
#let data = json("../data/report.json")
#let t = data.weights
#let n = data.counts
#let pc(v) = str(calc.round(v * 100)) + "%"

// ---------- What happens to the results when the weights change
#pagebreak()
#serif(34pt)[How sure are we?]<sure>
#v(7mm)
#statement[The top and the trend hold.\ Middle places do not.]
#v(8mm)
#chart(
  [Where each country lands when the weights change],
  alt: "196 vertical lines, one for each country in order of rank. The lines are short for the freest countries and grow long in the middle of the table, where a country can move by dozens of places.",
  note: [Each line is one country, from the freest on the left. It covers the places the country took in 90% of #thousand(t.half.draws) tests. In each test, the weight of every freedom was moved up or down at random by as much as half. The green dot is the place it has with our weights. Countries with the same score share a place.],
  layout(s => {
    let (left, ht) = (9mm, 58mm)
    let step = (s.width - left) / t.half.ranges.len()
    let y(r) = ht * (r - 1) / (n.ranked - 1)
    box(width: 100%, height: ht + 4mm, {
      for r in (1, 50, 100, 150, n.ranked) {
        place(dx: left, dy: y(r), line(length: s.width - left, stroke: 0.4pt + faint))
        place(dy: y(r) - 1.2mm, box(width: left - 2mm, align(right, text(size: 7.4pt, fill: soft, str(r)))))
      }
      for (i, c) in t.half.ranges.enumerate() {
        let x = left + (i + 0.5) * step
        place(dx: x, dy: y(c.low), line(angle: 90deg, length: calc.max(0.3mm, y(c.high) - y(c.low)), stroke: 1pt + ink))
        place(dx: x - 0.5mm, dy: y(c.rank) - 0.5mm, circle(radius: 0.5mm, fill: green))
        // one line named, so that a reader can see how to read the others
        if c.id == "CN" {
          place(dx: x - 62mm, dy: y(c.high) + 1.2mm, box(width: 58mm, align(right, text(size: 8.2pt)[#text(weight: 600)[China] is #c.rank\th with our weights\ and landed between #c.low and #c.high])))
          place(dx: x - 3.4mm, dy: y(c.high) + 2.4mm, line(end: (3mm, -2.4mm), stroke: 0.5pt + ink))
        }
      }
    })
  }),
)

#section[Our weights are a choice][
  Having and growing cannabis make up half of our score. Someone else could weigh the six freedoms differently, so we tried it. Canada and Uruguay stayed among the top three in all #thousand(t.half.draws) tests, and Canada came first in #pc(t.half.first.share) of them. With completely random weights, neither fell below #(("first", "second", "third", "fourth", "fifth", "sixth").at(t.any.top_two_worst - 1)).

  Reform slowed under every set of weights we tried.
]

#section[Do not read too much into a place][
  #t.sharing_a_score of the #n.ranked countries share their score with at least one other. Two more points would move a typical country up #w(t.two_points_more.typical) places, and one country up #t.two_points_more.most. That is why #context link(query(<every>).first().location(), underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"))[our table of every country]) runs from A to Z and gives no places.
]

#pagebreak()
#chart(
  [The slowdown, with small changes left out],
  alt: "Table of rises and falls in 2017–19 and 2024–26. All changes: 40 and 4, then 11 and 10. Two points or more: 20 and 4, then 8 and 7. Five or more: 8 and 2, then 4 and 3. Ten or more: 6 and 0, then 3 and 1.",
  note: [Yearly changes in the scores of #n.ranked countries, in points out of 100.],
  {
    set text(size: 9pt)
    let head(x) = text(size: 8.2pt, weight: 600, x)
    table(columns: (1.6fr, 1fr, 1fr, 1fr, 1fr), inset: (x: 0mm, y: 3mm), align: left, stroke: (x, y) => (bottom: 0.4pt + if y == 0 { ink } else { line-ink }),
      table.header(head[Changes counted], head[Rose, 2017–19], head[Rose, 2024–26], head[Fell, 2017–19], head[Fell, 2024–26]),
      ..t.by_size.map(r => (if r.min == 0 [All] else [#r.min points or more], str(r.early.up), str(r.late.up), str(r.early.down), str(r.late.down))).flatten())
  },
)

#v(10mm)
#chart(
  [Scores that rose in every three years since the peak],
  alt: "Bars for eight overlapping periods. " + data.world.windows.map(r => str(r.from) + " to " + str(r.to) + ": " + str(r.up)).join(", ") + ".",
  note: [The periods overlap, so one year counts in up to three of them. Their steady fall shows that the slowdown does not depend on the two periods we compare.],
  bars(data.world.windows.map(r => (str(r.from) + "–" + str(calc.rem(r.to, 100)), r.up, str(r.up))), max: 40, label: 24mm, highlight: _ => false),
)

#section[A smaller slowdown, still there][
  Many yearly changes are a point or two. Without them the gap between the two periods shrinks, but there are still fewer rises and more falls in the later one. Large changes are rare in both, so read those rows with care.
]

#section[What we have not tested][
  Each score is a judgment. Nobody has scored the same countries a second time without seeing our answers, so we cannot say how often two people would agree. That test is still to be done, and no outside expert has reviewed this edition.
]

// ---------- Who made it, with what, and how to use it
#pagebreak()
#serif(34pt)[About this report]
#v(7mm)
#{
  let q(title, body) = grid.cell[#text(weight: 600, title)\ #body]
  let out(url, body) = link(url, underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"), body))
  let repo = "https://github.com/cannabis-freedom-commons/cannabis-freedom-index"
  set par(leading: 0.72em, spacing: 0.9em); set text(size: 9.2pt)
  grid(columns: (1fr, 1fr), column-gutter: 10mm, row-gutter: 9mm,
    q([Who made it], [The Cannabis Freedom Index is an open project. Its contributors keep the scores, the history and this report. All of the data and every change to it are #out(repo)[public].]),
    q([Who pays], [The index has no ads and sells nothing. #out(site + "/support/")[Donations] help with the domain, the AI models, and access to books and legal sources. A donation buys no say in a score or a text.]),
    q([Made with AI], [AI models did most of the research, calculation and writing, directed by a person. The text and charts were made with Claude Opus 5.6 from Anthropic. Early research came from GPT-6.3 Astra from OpenAI. The country profiles and the history behind them were researched with these and other models.]),
    q([How it was checked], [Every statement has to rest on a source that was opened and read. For this edition we went back to the legal texts of the #n.legal countries in chapter 3 and to the reports behind each execution in chapter 4. AI can misread a law, and so can people. The sources are listed so that you can check.]),
    q([Found a mistake?], [Tell us by #out(repo + "/issues")[opening an issue on GitHub]. A link to the law itself helps most. Issues are public, so leave out anything private. Corrections to the data appear in the #out(site + "/changelog/")[changelog].]),
    q([Using it], [You may copy, adapt and republish the text, charts and data, also commercially, under #out("https://creativecommons.org/licenses/by/4.0/")[Creative Commons Attribution 4.0]. Data from others, such as prices and the Human Freedom Index, keeps its own terms.]),
    grid.cell(colspan: 2)[#text(weight: 600)[How to cite it]\ Cannabis Freedom Index (2027). _The State of Cannabis Freedom 2027._ #out(site + "/report/2027/")[cannabisfreedom.fyi/report/2027]],
    grid.cell(colspan: 2)[#text(weight: 600)[Not legal advice]\ Laws change, and police do not apply them the same way everywhere. Check the current law before you act, and ask a lawyer where it matters.],
  )
}
#pagebreak()
