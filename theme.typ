// ============================================================
// Math Note Theme: Fonts & Palettes
// ============================================================

#let cjk-font-stack(latin, cjk) = (
  (name: latin, covers: "latin-in-cjk"),
  cjk,
)

// Fonts Configuration
#let heading-font = cjk-font-stack("Source Sans 3", "Noto Sans CJK SC")
#let body-font = cjk-font-stack("Source Serif 4", "Noto Serif CJK SC")
#let environment-font = cjk-font-stack("Source Serif 4", "LXGW WenKai")
#let code-font = "Maple Mono NF"
#let math-font = "New Computer Modern Math"

// Brand & Base Colors
#let primary-color = rgb("1b365d")   // Deep Academic Navy
#let secondary-color = rgb("2b6cb0") // Steel Blue
#let link-color = rgb("1d65a6")
#let stroke-color = luma(210)
#let fill-color = luma(248)

// Theorem & Environment Color Schemes
#let theorem-scheme = (fill: rgb("f4f7fb"), stroke: rgb("587f9d"))
#let lemma-scheme = (fill: rgb("f4f7fb"), stroke: rgb("587f9d"))
#let proposition-scheme = (fill: rgb("f4f7fb"), stroke: rgb("587f9d"))
#let corollary-scheme = (fill: rgb("f4f7fb"), stroke: rgb("587f9d"))
#let definition-scheme = (fill: rgb("f3f7f5"), stroke: rgb("47826b"))
#let example-scheme = (fill: rgb("f7f5fa"), stroke: rgb("745ea6"))
#let problem-scheme = (fill: rgb("fdf9f2"), stroke: rgb("c49348"))
#let remark-scheme = (fill: rgb("f8f9fa"), stroke: rgb("8a919e"))
