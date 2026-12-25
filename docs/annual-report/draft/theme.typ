// The look of the report: white page, black ink, one green, two typefaces, a two-column grid.
#let ink = rgb("#11110f")
#let soft = rgb("#5c5b54")
#let line-ink = rgb("#dcdad3")
#let faint = rgb("#e9e7e1")
#let green = rgb("#1f7a43")
#let pale = rgb("#dbeadf")
#let side = 44mm // width of the left column that carries headings
#let gap = 8mm

#let serif(size, body, fill: ink, leading: 0.32em) = {
  set par(leading: leading, justify: false)
  text(font: ("Instrument Serif", "Instrument SerEx"), size: size, fill: fill, tracking: -0.01em, hyphenate: false, body)
}
#let small(body, fill: soft) = { set par(leading: 0.55em, justify: false); text(size: 7.6pt, fill: fill, body) }

#let report(title: "", edition: "", status: "", body) = {
  set document(title: title + " " + edition, author: "Cannabis Freedom Index")
  set text(font: ("Inter", "IntEx", "IntGr"), size: 9.6pt, fill: ink, lang: "en", region: "gb", number-width: "proportional", hyphenate: false)
  set par(leading: 0.78em, spacing: 1.5em, justify: false)
  set page(
    paper: "a4", fill: white, margin: (x: 22mm, top: 24mm, bottom: 24mm),
    footer: context {
      let n = counter(page).get().first()
      if n > 1 { small(grid(columns: (1fr, auto), [#title #edition#h(1.2em)#status], text(fill: ink, str(n)))) }
    },
  )
  show link: it => it
  show heading.where(level: 1): it => serif(52pt, it.body, leading: 0.2em)
  body
}

// Heading on the left, text on the right.
#let section(title, body) = block(above: 13mm, below: 0mm, grid(
  columns: (side, 1fr), column-gutter: gap,
  { show heading: it => serif(17pt, it.body); heading(level: 2, title) },
  { v(1.6mm); body },
))

// One idea in large type, across the page.
#let statement(body) = block(above: 0mm, below: 0mm, serif(25pt, body, leading: 0.36em))

#let chart(title, note: none, alt: "", body) = figure(
  kind: "chart", supplement: none, numbering: none, gap: 0mm, alt: alt,
  align(left, block(width: 100%, breakable: false, {
    line(length: 100%, stroke: 0.6pt + ink)
    v(3mm)
    text(size: 10.5pt, weight: 600, title)
    v(5mm)
    body
    if note != none { v(4.5mm); small(note) }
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
    let d = 0.45mm
    place(line(start: (d, d), end: (2 * r - d, 2 * r - d), stroke: 1.1pt + ink))
    place(line(start: (d, 2 * r - d), end: (2 * r - d, d), stroke: 1.1pt + ink))
  }
  if state == "none" { place(line(start: (0.5mm, r), end: (2 * r - 0.5mm, r), stroke: 0.7pt + soft)) }
})
#let key(..items) = small(items.pos().map(((s, t)) => box[#mark(s, r: 1.35mm)#h(1.3mm)#t]).join(h(5mm)))

// Thin horizontal bars that start at a common line, with the value written at the end.
#let bars(rows, max: 1, label: 44mm, highlight: _ => true) = grid(
  columns: (label, 1fr), row-gutter: 3.1mm, column-gutter: 3mm, align: horizon,
  ..rows.map(((name, value, shown)) => (
    text(size: 8.6pt, name),
    layout(s => {
      let w = (s.width - 24mm) * value / max
      grid(columns: (w, auto), column-gutter: 2mm, align: horizon,
        rect(width: w, height: 2.6mm, radius: (right: 0.9mm), fill: if highlight(name) { green } else { ink }),
        text(size: 8.6pt, weight: 500, shown))
    }),
  )).flatten(),
)

// ---------- Shared by all chapters
#let site = "https://cannabisfreedom.fyi"
#let words = ("no", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve")
#let w(k) = words.at(k)
#let W(k) = { let s = w(k); upper(s.first()) + s.slice(1) }
#let thousand-(k) = { let s = str(k); let out = ""; for (i, c) in s.clusters().enumerate() { if i > 0 and calc.rem(s.len() - i, 3) == 0 { out += "," }; out += c }; out }
#let one(x) = str(calc.round(x, digits: 1))
#let thousand(k) = if k >= 1000 { thousand-(k) } else { str(k) }

// Text that links to its history entry. The sources page lists every entry a chapter links to.
#let chapter-no = state("chapter", 0)
#let ev(id, body) = [#context [#metadata((chapter-no.get(), id))<ev>]#link(site + "/history/" + id + "/", underline(offset: 2.2pt, stroke: 0.4pt + rgb("#b9b7ae"), body))]

#let opener(n, title, lead) = page({
  chapter-no.update(n)
  serif(150pt, fill: green, leading: 0.1em)[#n]
  v(1fr)
  [#heading(level: 1, title)<chapter>]
  v(11mm)
  grid(columns: (side, 1fr), column-gutter: gap, [], {
    set text(size: 12pt); set par(leading: 0.82em)
    lead
  })
  v(16mm)
})

#let bignum(n, body, size: 118pt) = grid(columns: (auto, 1fr), column-gutter: 9mm, align: bottom,
  serif(size, fill: green, leading: 0.1em)[#n], pad(bottom: 5mm, statement(body)))

// Two values on one line: a ring for before, a dot for after.
#let before-after(rows, max: 10, label: 34mm, digits: 1, from: "Before", to: "After") = {
  small({ box(baseline: 0.3mm, circle(radius: 1.2mm, stroke: 0.7pt + ink)); h(1.3mm); from; h(5mm); box(baseline: 0.3mm, circle(radius: 1.2mm, fill: green)); h(1.3mm); to })
  v(4mm)
  grid(columns: (label, 1fr), row-gutter: 4.6mm, align: horizon,
    ..rows.map(((name, a, b)) => (
      text(size: 8.6pt, name),
      layout(s => {
        let x(v) = (s.width - 14mm) * v / max
        box(width: 100%, height: 3mm, {
          place(dy: 1.5mm, line(length: s.width - 14mm, stroke: 0.4pt + line-ink))
          place(dx: calc.min(x(a), x(b)), dy: 1.5mm, line(length: calc.abs(x(b) - x(a)), stroke: 1.1pt + ink))
          place(dx: x(a) - 1.3mm, dy: 0.2mm, circle(radius: 1.3mm, fill: white, stroke: 0.8pt + ink))
          place(dx: x(b) - 1.4mm, dy: 0.1mm, circle(radius: 1.4mm, fill: green))
          let val(v, right) = text(size: 7.8pt, weight: 500, str(calc.round(v, digits: digits)))
          let (lo, hi) = (calc.min(a, b), calc.max(a, b))
          place(dx: x(hi) + 2.4mm, dy: 0.35mm, val(hi, true))
          place(dx: x(lo) - 11.6mm, dy: 0.35mm, box(width: 9.2mm, align(right, val(lo, false))))
        })
      }),
    )).flatten())
}

// Rows of small dots, one per country or person.
#let dots(k, fill: ink, ring: false, r: 1.25mm, per: auto) = {
  set par(leading: 1.15mm)
  range(k).map(_ => box(circle(radius: r, ..if ring { (stroke: 0.7pt + fill) } else { (fill: fill) }))).join(h(1.05mm, weak: false))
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
  if kind == "grey" { circle(radius: r, fill: rgb("#a5a39b")) }
  if kind == "faint" { circle(radius: r, stroke: 0.7pt + rgb("#a5a39b")) }
  if kind == "green-ring" { circle(radius: r, stroke: 0.7pt + green) }
  if kind == "green" { circle(radius: r, fill: green) }
})
#let tally(rows, label: side) = grid(columns: (label, 11mm, 1fr), row-gutter: 5.2mm, align: top,
  ..rows.map(((name, k, style)) => (text(size: 8.6pt, name), text(size: 8.6pt, weight: 600, str(k)), pad(top: 0.1mm, if type(style) == str { set par(leading: 1.15mm); range(k).map(_ => answer-dot(style)).join(h(1.05mm)) } else { dots(k, ..style) }))).flatten())

// A dated list: date on the left, what happens on the right.
#let dated(rows) = grid(columns: (side, 1fr), column-gutter: gap,
  ..rows.map(((when, title, body)) => (
    grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 4.4mm), serif(17pt, when)),
    grid.cell(stroke: (top: 0.4pt + line-ink), inset: (y: 5mm), { block(spacing: 0mm, text(weight: 600, title)); block(above: 2.6mm, below: 0mm, body) }),
  )).flatten())
