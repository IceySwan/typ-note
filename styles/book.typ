#import "theme.typ": heading-font, primary-color, secondary-color, stroke-color
#import "typography.typ": bilingual, prose
#import "theorems.typ": set-theorem-numbering, show-theorems

// Running heads use the first section on this page, or the last one in this chapter.
#let _heading-label(it) = {
  if it.numbering != none {
    numbering(it.numbering, ..counter(heading).at(it.location()))
    [ ]
  }
  it.body
}

#let note-header = context {
  let page-no = here().page()
  let chapter = none
  let section = none
  for h in query(heading.where(level: 1).or(heading.where(level: 2))) {
    let p = h.location().page()
    if p > page-no { break }
    if h.level == 1 {
      if p == page-no { return none }
      chapter = h
      section = none
    } else {
      section = h
      if p == page-no { break }
    }
  }

  set text(size: 8.5pt, fill: luma(100), font: heading-font)
  grid(
    columns: (1fr, 1fr),
    align: (left + bottom, right + bottom),
    if section != none { _heading-label(section) } else {
      set text(fill: luma(120))
      if document.author.len() > 0 [#document.author.join(", "): ]
      document.title
    },
    if chapter != none { _heading-label(chapter) },
  )
  v(-0.4em)
  line(length: 100%, stroke: 0.4pt + stroke-color)
}

#let note-footer(pattern) = align(center, text(
  size: 9pt, fill: luma(100), font: heading-font, context counter(page).display(pattern),
))

#let frontmatter(body) = {
  set page(numbering: "i", header: note-header, footer: note-footer("i"))
  set heading(numbering: none)
  counter(page).update(1)
  body
}

#let _appendix = state("math-note-appendix", false)

#let _chapters(is-appendix: false, body) = {
  let pattern = if is-appendix { "A.1.1" } else { "1.1.1" }
  let chapter = if is-appendix { bilingual("附录", "Appendix") } else { bilingual("章", "Chapter") }
  set page(numbering: "1", header: note-header, footer: note-footer("1"))
  set heading(numbering: (..levels) => {
    if levels.pos().len() <= 3 { numbering(pattern, ..levels) }
  })
  show heading.where(level: 1): set heading(supplement: chapter)
  show heading.where(level: 2): set heading(supplement: bilingual("节", "Section"))
  show heading.where(level: 3): set heading(supplement: bilingual("小节", "Subsection"))

  counter(heading).update(0)
  _appendix.update(is-appendix)
  set-theorem-numbering(pattern)
  if is-appendix {
    show heading: set heading(outlined: false, bookmarked: true)
    show heading.where(level: 1).or(heading.where(level: 2)): set heading(outlined: true)
    body
  } else {
    counter(page).update(1)
    body
  }
}

#let mainmatter = _chapters.with(is-appendix: false)
#let appendix = _chapters.with(is-appendix: true)

#let _equations(pattern, body) = {
  set math.equation(supplement: none, numbering: none)
  if pattern == none { return body }

  let depth = if pattern == "(1.1)" { 1 } else { 2 }
  let appendix-pattern = if type(pattern) == str { pattern.replace("1", "A", count: 1) } else { pattern }
  let number(n) = {
    let levels = counter(heading).get()
    let prefix = range(depth).map(i => levels.at(i, default: 0))
    numbering(if _appendix.get() { appendix-pattern } else { pattern }, ..prefix, n)
  }

  show heading: it => {
    if it.level <= depth { counter(math.equation).update(0) }
    it
  }
  set math.equation(numbering: number)
  show math.equation.where(block: true): it => {
    // Keep local tags, including the proof end mark. Only labelled displays count.
    if it.has("label") or it.numbering != number { return it }
    counter(math.equation).update(n => calc.max(0, n - 1))
    math.equation(it.body, block: true, numbering: none)
  }
  body
}

#let _cover(subtitle, logo, version) = context {
  v(14mm)
  align(center, {
    set text(font: heading-font)
    text(size: 28pt, weight: "bold", fill: primary-color, document.title)
    if subtitle != none {
      v(0.6em)
      text(size: 13.5pt, weight: "medium", fill: secondary-color, subtitle)
    }
    if document.author.len() > 0 {
      v(0.8em)
      text(size: 11.5pt, fill: luma(80), document.author.join(", "))
    }
    v(1fr)
    logo
    v(1.3fr)
    let date = if type(document.date) == datetime { document.date.display("[year]-[month]-[day]") }
    if version != none or date != none {
      set text(size: 10pt, fill: luma(90))
      version
      if version != none and date != none [#h(1.2em) | #h(1.2em)]
      date
      v(8mm)
    }
  })
  pagebreak(weak: true)
}

#let math-note(
  title: none,
  subtitle: none,
  author: none,
  date: none,
  version: none,
  logo: none,
  paper: "a4",
  margin: (x: 20mm, top: 24mm, bottom: 22mm),
  lang: "zh",
  equation-numbering: "(1.1.1)",
  theorems: true,
  body,
) = {
  set document(
    title: if title == none { "" } else { title },
    author: if author == none { () } else { author },
    date: date,
  )
  set page(paper: paper, margin: margin, header: none, footer: none)
  set text(lang: lang)
  show: prose
  show: _equations.with(equation-numbering)

  if title != none { _cover(subtitle, logo, version) }
  if theorems { show-theorems(body) } else { body }
}
