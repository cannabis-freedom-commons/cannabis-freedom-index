#import "../theme.typ": *
// The same file feeds the list on the web page (src/pages/report/2027/index.astro).
#let history = json("../history.json")
#assert(history.first().version == edition.version, message: "Add version " + edition.version + " to the top of history.json")
#sheet("versions", [Versions], [What changed in each version])[
  #for v in history {
    section[Version #v.version][
      #text(fill: soft)[#day(v.date, year: true)]

      #v.summary
      #for (name, items) in v.groups {
        block(above: 5mm, below: 2.5mm, text(weight: 600, name))
        list(marker: [–], indent: 0mm, body-indent: 2mm, spacing: 0.95em, ..items)
      }
    ]
  }
]
