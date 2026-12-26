// The look of the report: white page, black ink, one green, two typefaces, a two-column grid.
// Every page carries one idea: a label, a headline, an opening sentence, one chart or table, a few short sections, its main sources.
#let ink = rgb("#11110f")
#let soft = rgb("#5c5b54")
#let line-ink = rgb("#dcdad3")
#let faint = rgb("#e9e7e1")
#let green = rgb("#1f7a43")
#let mid = rgb("#8fc3a2")
#let grey = rgb("#a5a39b")
#let side = 44mm // width of the left column that carries headings
#let gap = 8mm

#let site = "https://cannabisfreedom.fyi"
#let data = json("data/report.json")
#let edition = json("version.json")
#let months = ("January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December")
#let day(d, year: false) = { let (y, m, n) = d.split("-"); str(int(n)) + " " + months.at(int(m) - 1) + if year { " " + y } }
#let as-of = day(data.generated, year: true)
#let status = [Version #edition.version#if not edition.final [ (draft)], data of #as-of]

#let serif(size, body, fill: ink, leading: 0.32em) = {
  set par(leading: leading, justify: false)
  text(font: ("Instrument Serif", "Instrument SerEx"), size: size, fill: fill, tracking: -0.01em, hyphenate: false, body)
}
#let small(body, fill: soft) = { set par(leading: 0.55em, justify: false); text(size: 8pt, fill: fill, body) }
#let rule(strong: false, above: 0mm, below: 0mm) = block(above: above, below: below, line(length: 100%, stroke: if strong { 0.7pt + ink } else { 0.45pt + line-ink }))

#let words = ("no", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve")
#let w(k) = words.at(k)
#let W(k) = { let s = w(k); upper(s.first()) + s.slice(1) }
#let thousand(k) = { let s = str(k); let out = ""; for (i, c) in s.clusters().enumerate() { if i > 0 and calc.rem(s.len() - i, 3) == 0 { out += "," }; out += c }; out }
#let one(x) = str(calc.round(x, digits: 1))
#let signed(v) = if v > 0 { "+" + one(v) } else if v < 0 { "−" + one(-v) } else { "0" }

// ---------- Links
#let out(url, body) = link(url, underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"), body))
#let country(id, body) = out(site + "/country/" + id + "/", body)
// Text that links to its history entry. The sources pages list every entry a part links to.
#let part = state("part", 0)
#let ev(id, body) = [#context [#metadata((part.get(), id))<ev>]#out(site + "/history/" + id + "/", body)]
#let page-of(name) = context counter(page).at(query(label(name)).first().location()).first()
#let see(name, body) = context link(query(label(name)).first().location(), underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"), body))

#let report(title: "", body) = {
  set document(title: title + " 2027", author: "Cannabis Freedom Index")
  set text(font: ("Inter", "IntEx", "IntGr"), size: 9.8pt, fill: ink, lang: "en", region: "gb", number-width: "proportional", hyphenate: false)
  set par(leading: 0.72em, spacing: 1.15em, justify: false)
  set page(
    paper: "a4", fill: white, margin: (x: 22mm, top: 16mm, bottom: 21mm), footer-descent: 40%,
    footer: context {
      let n = counter(page).get().first()
      if n > 1 { small(grid(columns: (1fr, auto), [#title 2027#h(1.2em)#status], text(size: 9pt, weight: 600, fill: ink, str(n)))) }
    },
  )
  show heading.where(level: 1): set heading(bookmarked: true)
  show heading.where(level: 2): set heading(bookmarked: false, outlined: false)
  show heading: set block(above: 0mm, below: 0mm)
  show heading.where(level: 1): it => serif(33pt, it.body, leading: 0.2em)
  show heading.where(level: 2): it => serif(16.5pt, it.body, leading: 0.24em)
  body
}

// One page, one idea. `starts` begins a new part, whose sources are listed together at the back.
#let sheet(id, label-text, title, lead: none, sources: none, starts: none, gap-after: 8mm, body) = {
  pagebreak(weak: true)
  if starts != none { part.update(starts) }
  text(size: 8.6pt, weight: 600, fill: green, label-text)
  rule(strong: true, above: 2.6mm, below: 6.5mm)
  [#heading(level: 1, title)#label(id)]
  if lead != none { block(above: 6.5mm, below: 0mm, width: 97%, { set par(leading: 0.6em); text(size: 12pt, lead) }) }
  v(gap-after)
  body
  if sources != none { v(1fr); rule(below: 2.6mm); small(sources) }
}

// Heading on the left, text on the right.
#let section(title, body, above: 7.5mm) = block(above: above, below: 0mm, grid(
  columns: (side, 1fr), column-gutter: gap, heading(level: 2, title), { v(1.2mm); body },
))

#let chart(title, note: none, alt: "", body) = figure(
  kind: "chart", supplement: none, numbering: none, gap: 0mm, alt: alt,
  align(left, block(width: 100%, breakable: false, {
    line(length: 100%, stroke: 0.45pt + line-ink)
    v(3mm)
    text(size: 10pt, weight: 600, title)
    v(4mm)
    body
    if note != none { v(3.6mm); small(note) }
  })),
)

// Four states that stay apart without colour: full, half, ring, cross.
#let mark(state, r: 1.75mm) = box(width: 2 * r, height: 2 * r, baseline: 0.55mm, {
  if state == "yes" { place(circle(radius: r, fill: green)) }
  if state == "some" {
    place(box(width: r, height: 2 * r, clip: true, circle(radius: r, fill: green)))
    place(circle(radius: r, stroke: 0.7pt + green))
  }
  if state == "fine" { place(dx: 0.12mm, dy: 0.12mm, circle(radius: r - 0.12mm, stroke: 0.7pt + ink)) }
  if state == "no" {
    let d = 0.2 * r
    place(line(start: (d, d), end: (2 * r - d, 2 * r - d), stroke: 0.63 * r / 1mm * 1pt + ink))
    place(line(start: (d, 2 * r - d), end: (2 * r - d, d), stroke: 0.63 * r / 1mm * 1pt + ink))
  }
  if state == "none" { place(line(start: (0.5mm, r), end: (2 * r - 0.5mm, r), stroke: 0.7pt + soft)) }
})
#let key(..items) = small(items.pos().map(((s, t)) => box[#mark(s, r: 1.35mm)#h(1.3mm)#t]).join(h(5mm)))
#let swatch(color, t) = box[#box(width: 4.4mm, height: 2.3mm, radius: 0.5mm, fill: color, baseline: 0.1mm)#h(1.4mm)#t]
#let point(filled, t, color: ink) = box[#box(baseline: 0.3mm, circle(radius: 1.2mm, ..if filled { (fill: color) } else { (stroke: 0.7pt + ink) }))#h(1.3mm)#t]

// A table of what is allowed: rows of a name and marked cells.
#let rules(columns, head, rows, inset: 3.1mm, size: 8pt) = {
  let cell(c) = grid(columns: (3.5mm, 1fr), column-gutter: 1.9mm, mark(c.at(0)), { set par(leading: 0.42em); text(size: size, fill: if c.at(0) in ("yes", "some") { ink } else { soft }, c.at(1)) })
  let h(t) = text(size: 8.2pt, weight: 600, t)
  table(
    columns: columns, inset: (left: 0mm, right: 2mm, y: inset), align: left + top,
    stroke: (x, y) => (bottom: 0.45pt + if y == 0 { ink } else { line-ink }),
    table.header(..head.map(h)),
    ..rows.map(r => (text(size: 9pt, weight: 500, r.at(0)), ..r.slice(1).map(cell))).flatten(),
  )
}

// Thin horizontal bars that start at a common line, with the value written at the end.
#let bars(rows, max: 1, label: 44mm, highlight: _ => true, gutter: 3.1mm, thick: 2.8mm) = grid(
  columns: (label, 1fr), row-gutter: gutter, column-gutter: 3mm, align: horizon,
  ..rows.map(((name, value, shown)) => (
    text(size: 9pt, name),
    layout(s => {
      let wide = (s.width - 24mm) * value / max
      grid(columns: (wide, auto), column-gutter: 2mm, align: horizon,
        rect(width: wide, height: thick, radius: (right: 0.7mm), fill: if highlight(name) { green } else { ink }),
        text(size: 9pt, weight: 500, shown))
    }),
  )).flatten(),
)

// Two values on one line: a ring for before, a dot for after. Equal values show one dot on the line.
#let before-after(rows, max: 10, label: 34mm, digits: 1, gutter: 4.2mm, tail: 14mm) = grid(columns: (label, 1fr), row-gutter: gutter, align: horizon,
  ..rows.map(((name, a, b)) => (
    text(size: 9pt, name),
    layout(s => {
      let x(v) = 1.4mm + (s.width - tail) * v / max
      let color = if b > a { green } else { ink }
      box(width: 100%, height: 3mm, {
        place(dy: 1.5mm, line(length: s.width - tail + 1.4mm, stroke: 0.4pt + line-ink))
        if a != b {
          place(dx: calc.min(x(a), x(b)), dy: 1.5mm, line(length: calc.abs(x(b) - x(a)), stroke: 1.1pt + ink))
          place(dx: x(a) - 1.3mm, dy: 0.2mm, circle(radius: 1.3mm, fill: white, stroke: 0.8pt + ink))
        }
        place(dx: x(b) - 1.4mm, dy: 0.1mm, circle(radius: 1.4mm, fill: if a == b { grey } else { color }))
        let val(v) = text(size: 8pt, weight: 500, str(calc.round(v, digits: digits)))
        place(dx: x(calc.max(a, b)) + 2.4mm, dy: 0.3mm, if a == b { box(fill: white, outset: (x: 0.8mm, y: 0.6mm), text(size: 8pt, fill: soft)[#calc.round(b, digits: digits), no change]) } else { val(calc.max(a, b)) })
        if a != b { place(dx: x(calc.min(a, b)) - 11.6mm, dy: 0.3mm, box(width: 9.2mm, align(right, val(calc.min(a, b))))) }
      })
    }),
  )).flatten())

// Rows of small dots, one per country or person.
#let dots(k, fill: ink, r: 1.25mm) = {
  set par(leading: 1.15mm)
  range(k).map(_ => box(circle(radius: r, fill: fill))).join(h(1.05mm, weak: false))
}
// The answers to "what can one gram bring?", each with a mark that also works in black and white.
#let answers = (
  prison: ("Prison possible", "full"), detention: ("Detention possible", "half"), civil: ("Fine or treatment", "ring"), criminal_no_prison: ("Crime, no prison", "grey"),
  varies: ("Varies by state", "faint"), unclear: ("Not clear", "faint"), tolerated: ("Not punished", "green-ring"), legal: ("Legal", "green"),
)
#let answer-dot(kind, r: 1.25mm) = box(width: 2 * r, height: 2 * r, baseline: 0.1 * r, {
  if kind == "full" { circle(radius: r, fill: ink) }
  if kind == "half" { place(circle(radius: r, stroke: (paint: ink, thickness: 0.7pt))); place(box(width: r, height: 2 * r, clip: true, circle(radius: r, fill: ink))) }
  if kind == "ring" { circle(radius: r, stroke: 0.7pt + ink) }
  if kind == "grey" { circle(radius: r, fill: grey) }
  if kind == "faint" { circle(radius: r, stroke: 0.7pt + grey) }
  if kind == "green-ring" { circle(radius: r, stroke: 0.7pt + green) }
  if kind == "green" { circle(radius: r, fill: green) }
})
#let tally(rows, label: side, gutter: 4.4mm) = grid(columns: (label, 11mm, 1fr), row-gutter: gutter, align: top,
  ..rows.map(((name, k, style)) => (text(size: 9pt, name), text(size: 9pt, weight: 600, str(k)), pad(top: 0.1mm, if type(style) == str { set par(leading: 1.15mm); range(k).map(_ => answer-dot(style)).join(h(1.05mm)) } else { dots(k, ..style) }))).flatten())

// A dated list: date on the left, what happens on the right.
#let dated(rows) = grid(columns: (side, 1fr), column-gutter: gap,
  ..rows.map(((when, title, body)) => (
    grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 3.4mm), serif(16.5pt, when)),
    grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 4mm), { block(spacing: 0mm, text(weight: 600, title)); block(above: 2.2mm, below: 0mm, body) }),
  )).flatten())
