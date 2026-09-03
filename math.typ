#import "@preview/ctheorems:1.1.3": qedhere, thmbox, thmplain, thmproof, thmrules
#import "theme.typ": *

// ============================================================
// Math Formatting Helpers
// ============================================================
#let environment-text(body) = text(font: environment-font, body)
#let environment-title(body) = strong(environment-text(body))
#let environment-body(body) = {
  set par(first-line-indent: 0em)
  environment-text(body)
}

// ============================================================
// Math Operators
// ============================================================
#let rm = math.upright
#let pd = math.partial
#let pm = math.plus.minus
#let mp = math.minus.plus
#let ee = math.upright("e")
#let ii = math.upright("i")
#let grad = $nabla$
#let laplace = $Delta$

// ============================================================
// Theorem Environment Constructor
// ============================================================
#let make-thm-env(kind, label, scheme, base-level: 1, breakable: false) = {
  thmbox(
    kind,
    label,
    base: "heading",
    base_level: base-level,
    titlefmt: environment-title,
    bodyfmt: environment-body,
    breakable: breakable,
    ..scheme,
  ).with(numbering: "1.1", refnumbering: "1.1")
}

// ============================================================
// Theorem Family
// ============================================================
#let theorem = make-thm-env("theorem", "定理", theorem-scheme)
#let lemma = make-thm-env("lemma", "引理", lemma-scheme)
#let proposition = make-thm-env("proposition", "命题", proposition-scheme)
#let corollary = make-thm-env("corollary", "推论", corollary-scheme)
#let definition = make-thm-env("definition", "定义", definition-scheme)
#let example = make-thm-env("example", "例", example-scheme)
#let problem = make-thm-env("problem", "问题", problem-scheme)
#let remark = thmplain(
  "remark",
  "注",
  titlefmt: environment-title,
  bodyfmt: environment-body,
).with(numbering: none)

#let base-proof = thmproof("proof", "证明")
#let proof(..args, body) = {
  set par(first-line-indent: 0em)
  set math.equation(numbering: none)
  base-proof(..args, environment-text(body))
}

// ============================================================
// Equation Numbering Rule
// ============================================================
#let equation-numbering(n) = context {
  let levels = counter(heading).get()
  let chapter = levels.at(0, default: 0)
  let section = levels.at(1, default: 0)
  numbering("(1.1.1)", chapter, section, n)
}

#let math-rules(body) = {
  show: thmrules.with(qed-symbol: $square$)
  set math.equation(numbering: equation-numbering, supplement: none)
  show math.equation: set text(font: math-font)

  // Equation counter resets
  show heading.where(level: 1).or(heading.where(level: 2)): it => {
    counter(math.equation).update(0)
    it
  }

  // Scale block equations if they exceed line width
  show math.equation.where(block: true): it => layout(size => {
    let natural-width = measure(it).width
    if natural-width > size.width {
      scale((size.width / natural-width) * 100%, origin: left, reflow: true, it)
    } else { it }
  })
  body
}
