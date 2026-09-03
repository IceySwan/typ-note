#import "theme.typ": *
#import "math.typ": math-rules

// ============================================================
// Section Environments (Frontmatter / Mainmatter / Appendix)
// ============================================================

#let frontmatter(body) = {
  set page(numbering: "i")
  set heading(numbering: none)
  counter(page).update(1)
  body
}

#let mainmatter(body) = {
  set page(numbering: "1")
  set heading(numbering: "1.1")
  counter(page).update(1)
  counter(heading).update(0)
  body
}

#let appendix(body) = {
  set page(numbering: "1")
  set heading(numbering: "A.1")
  counter(heading).update(0)
  body
}

// ============================================================
// Header & Footer Helper
// ============================================================
#let note-header = context {
  let page-num = counter(page).get().first()
  // Suppress header on the first page
  if page-num <= 1 { return none }

  let headings = query(selector(heading.where(level: 1)).before(here()))
  let current-title = if headings.len() > 0 {
    let last = headings.last()
    text(size: 8.5pt, fill: luma(100), font: heading-font)[
      #if last.numbering != none {
        numbering(last.numbering, ..counter(heading).at(last.location()))
        [ ]
      }
      #last.body
    ]
  } else { none }

  grid(
    columns: (1fr, auto),
    align: (left + bottom, right + bottom),
    current-title,
    text(size: 8.5pt, fill: luma(120), font: heading-font)[Notes],
  )
  v(-0.4em)
  line(length: 100%, stroke: 0.4pt + stroke-color)
}

#let note-footer = context {
  let page-num = counter(page).get().first()
  if page-num <= 1 { return none }
  align(center)[
    #text(size: 9pt, fill: luma(100), font: heading-font)[#page-num]
  ]
}

// ============================================================
// Main Template: math-note
// ============================================================
#let math-note(
  title: none,
  subtitle: none,
  author: none,
  date: none,
  version: none,
  body,
) = {
  // Metadata
  set document(
    title: if title != none { title } else { "" },
    author: if author != none { author } else { () },
    date: date,
  )

  // Page geometry & styling
  set page(
    paper: "a4",
    margin: (x: 2.5cm, top: 2.8cm, bottom: 2.5cm),
    header: note-header,
    footer: note-footer,
  )

  // Typography
  set text(
    lang: "zh",
    region: "CN",
    font: body-font,
    size: 10.5pt,
    fallback: true,
  )

  set par(
    justify: true,
    leading: 0.8em,
    spacing: 1.2em,
    first-line-indent: 2em,
  )

  set block(spacing: 1.2em)
  set heading(numbering: "1.1")

  // Heading styles
  show heading: set text(font: heading-font, fill: primary-color)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(0.5em)
    it
    v(0.8em)
  }
  show heading.where(level: 2): it => {
    v(0.5em)
    it
    v(0.5em)
  }
  show heading.where(level: 3): it => {
    v(0.3em)
    it
    v(0.3em)
  }

  // Code blocks & Links
  show raw: set text(font: code-font)
  show raw.where(block: true): it => block(
    width: 100%,
    fill: fill-color,
    stroke: 0.5pt + stroke-color,
    inset: 1em,
    radius: 3pt,
    it,
  )
  show link: set text(fill: link-color)

  // Apply theorem and equation rules
  show: math-rules

  // Title Block (Clean Academic Header)
  if title != none {
    align(center)[
      #v(1.5em)
      #text(font: heading-font, size: 24pt, weight: "bold", fill: primary-color, title)
      #if subtitle != none {
        v(0.6em)
        text(font: heading-font, size: 13pt, weight: "medium", fill: secondary-color, subtitle)
      }
      #if author != none or date != none or version != none {
        v(1.2em)
        let meta-items = ()
        if author != none { meta-items.push(text(font: heading-font, size: 10pt, author)) }
        if date != none {
          let date-str = if type(date) == datetime { date.display("[year]年[month]月[day]日") } else { str(date) }
          meta-items.push(text(font: heading-font, size: 10pt, date-str))
        }
        if version != none { meta-items.push(text(font: heading-font, size: 10pt, version)) }
        meta-items.join([ #h(1.5em) | #h(1.5em) ])
      }
      #v(2em)
    ]
  }

  body
}
