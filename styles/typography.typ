#import "theme.typ": *

#let bilingual(zh, en) = context if text.lang == "zh" { zh } else { en }

// In Chinese emphasis, keep CJK glyphs upright and italicize Latin text.
#let cjk-emphasis(font, it) = {
  set text(font: font, style: "italic")
  show regex("[\p{Han}\p{Hiragana}\p{Katakana}\u{3000}-\u{303F}\u{FF00}-\u{FFEF}]"): set text(style: "normal")
  it.body
}

#let _heading-styles = (
  (size: 18pt, above: 1.8em, below: 1.4em),
  (size: 13pt, above: 1.2em, below: 0.6em),
  (size: 11pt, above: 0.9em, below: 0.4em),
  (size: 10.5pt, above: 0.6em, below: 0.3em),
)

#let _heading(it) = {
  let style = _heading-styles.at(it.level - 1, default: _heading-styles.last())
  if it.level == 1 { pagebreak(weak: true) }
  v(style.above)
  text(font: heading-font, fill: primary-color, size: style.size, it)
  v(style.below)
}

#let prose(body) = {
  set text(font: body-font, size: 10.5pt, fill: text-color)
  set par(leading: 0.75em, linebreaks: "optimized", first-line-indent: 1.5em, justify: true)
  show heading: _heading
  show math.equation: set text(font: math-font)
  show link: set text(fill: link-color)
  show ref: set text(fill: link-color)

  // Leave emphasis in bibliography entries to the citation style.
  let in-bibliography = state("math-note-in-bib", false)
  show bibliography: it => {
    in-bibliography.update(true)
    it
    in-bibliography.update(false)
  }
  show emph: it => context {
    if text.lang == "zh" and not in-bibliography.get() { cjk-emphasis(environment-font, it) }
    else { it }
  }

  show raw: set text(font: code-font, size: 9pt, style: "normal")
  show raw.where(block: false): box.with(fill: fill-color, inset: (x: 3pt), outset: (y: 3pt), radius: 2pt)
  show raw.where(block: true): block.with(
    fill: fill-color, inset: 8pt, radius: 4pt, width: 100%, stroke: 0.5pt + stroke-color,
  )
  body
}
