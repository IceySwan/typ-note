#import "theme.typ": body-font, environment-font, heading-font, primary-color, secondary-color
#import "typography.typ": bilingual, cjk-emphasis

// Each figure kind owns its title, accent and English body style.
#let _kinds = (
  theorem:     (name: ("定理", "Theorem"),      color: red.darken(15%),     italic: true),
  lemma:       (name: ("引理", "Lemma"),        color: teal.darken(20%),    italic: true),
  corollary:   (name: ("推论", "Corollary"),    color: primary-color,       italic: true),
  axiom:       (name: ("公理", "Axiom"),        color: green.darken(25%),   italic: true),
  definition:  (name: ("定义", "Definition"),   color: olive.darken(20%),   italic: false),
  proposition: (name: ("命题", "Proposition"),  color: secondary-color,     italic: true),
  assumption:  (name: ("假设", "Assumption"),   color: purple.darken(20%),  italic: true),
  property:    (name: ("性质", "Property"),     color: eastern.darken(20%), italic: true),
  conjecture:  (name: ("猜想", "Conjecture"),   color: navy,                italic: true),
  example:     (name: ("例", "Example"),        color: green.darken(20%),   italic: false),
  exercise:    (name: ("练习", "Exercise"),     color: orange.darken(15%),  italic: false),
  problem:     (name: ("问题", "Problem"),      color: eastern.darken(15%), italic: false),
)

#let _pattern = state("math-note-theorem-numbering", "1.1")
#let set-theorem-numbering(pattern) = _pattern.update(_ => pattern)

// The selector counts just the figures using this numbering function.
// Typst also evaluates it at the target location for cross-references.
#let _number(..) = {
  let levels = counter(heading).get()
  let prefix = levels.slice(0, calc.min(2, levels.len()))
  if prefix.at(0, default: none) == 0 { prefix = prefix.slice(1) }
  numbering(_pattern.get(), ..prefix, ..counter(figure.where(numbering: _number)).get())
}

#let _caption(title, args, default: none) = {
  if title == auto { title = args.pos().at(0, default: default) }
  if title not in ("", [], [#""]) { title }
}

#let _statement(kind, title: auto, number: auto, supplement: auto, breakable: true, ..args, body) = {
  let style = _kinds.at(kind)
  let name = if supplement == auto { bilingual(..style.name) } else { supplement }
  let caption = _caption(title, args)
  let pattern = if number == auto { _number } else if number != none {
    (..) => if type(number) == int { str(number) } else { number }
  }

  figure(
    kind: kind, supplement: name, caption: caption, numbering: pattern,
    block(
      width: 100%, breakable: breakable, inset: (x: 1.1em, y: 0.9em),
      fill: style.color.lighten(95%), stroke: 0.5pt + style.color.lighten(35%), radius: 0.35em,
      context {
        text(font: heading-font, weight: "semibold", {
          name
          if pattern != none [ #numbering(pattern)]
          if caption != none [ (#caption)]
          [.]
        })
        h(0.5em)
        if text.lang == "zh" {
          set text(font: environment-font, style: "normal")
          show strong: set text(font: body-font)
          show emph: cjk-emphasis.with(body-font)
          body
        } else {
          set text(style: if style.italic { "italic" } else { "normal" })
          body
        }
      },
    ),
  )
}

#let theorem = _statement.with("theorem")
#let lemma = _statement.with("lemma")
#let corollary = _statement.with("corollary")
#let axiom = _statement.with("axiom")
#let definition = _statement.with("definition")
#let proposition = _statement.with("proposition")
#let assumption = _statement.with("assumption")
#let property = _statement.with("property")
#let conjecture = _statement.with("conjecture")
#let example = _statement.with("example")
#let exercise = _statement.with("exercise")
#let problem = _statement.with("problem")

#let _is-statement(it) = it != none and it.func() == figure and type(it.kind) == str and it.kind in _kinds

#let show-theorems(body) = {
  show heading.where(level: 1).or(heading.where(level: 2)): it => {
    counter(figure.where(numbering: _number)).update(0)
    it
  }
  show figure: it => {
    if not _is-statement(it) { return it }
    set align(start)
    it.body
  }
  show ref: it => {
    let target = it.element
    if it.form == "page" or not _is-statement(target) { return it }
    // Keep a numbered reference together. Use the title for unnumbered statements.
    if target.numbering != none { return box(it) }
    link(target.location(), {
      if it.supplement == auto { target.supplement } else { it.supplement }
      if target.caption != none [ (#target.caption.body)]
    })
  }
  body
}

// Unnumbered text blocks share a heading and an optional end mark.
#let _qed = state("math-note-qed-symbol", sym.square)
#let set-qed-symbol(symbol) = _qed.update(_ => symbol)

#let _attach-qed(body, mark) = {
  let items = body.at("children", default: (body,))
  while items.len() > 0 and items.last() in ([ ], [], parbreak()) {
    let _ = items.pop()
  }
  let last = if items.len() > 0 { items.pop() } else { [] }
  items.join()
  if last.func() == list.item {
    list.item(_attach-qed(last.body, mark))
  } else if last.func() == enum.item {
    enum.item(last.at("number", default: auto), _attach-qed(last.body, mark))
  } else if last.func() == terms.item {
    terms.item(last.term, _attach-qed(last.description, mark))
  } else if last.func() == math.equation and last.block and not last.has("label") and not last.has("numbering") {
    // Borrow the equation's number slot without consuming an equation number.
    set math.equation(numbering: (..) => mark, number-align: end + bottom)
    last
    counter(math.equation).update(i => calc.max(0, i - 1))
  } else {
    last
    h(1fr)
    sym.wj
    mark
    linebreak()
  }
}

#let _plain(default-title, title: auto, supplement: none, qed: none, breakable: true, ..args, body) = context {
  let title = _caption(title, args, default: default-title)
  if type(title) == dictionary { title = title.at(text.lang, default: title.at("en", default: "")) }
  let mark = if qed == auto { _qed.get() } else { qed }
  block(width: 100%, breakable: breakable, inset: (y: 0.3em), {
    set text(style: "normal")
    emph(if supplement == none { title } else { [#supplement#if title != none [ (#title)]] })
    [. ]
    if mark == none { body } else { _attach-qed(body, box(math.equation(mark, block: false))) }
  })
}

#let proof = _plain.with(bilingual("证明", "Proof"), qed: auto)
#let solution = _plain.with(bilingual("解", "Solution"))
#let remark = _plain.with(none, supplement: bilingual("注", "Remark"))
