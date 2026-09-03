// ============================================================
// Math Note Public Interface
// ============================================================

// 1. Template & Document Structure
#import "book.typ": math-note, frontmatter, mainmatter, appendix

// 2. Theorem Family & Math Environments
#import "math.typ": (
  theorem,
  lemma,
  proposition,
  corollary,
  definition,
  example,
  problem,
  remark,
  proof,
  qedhere,
)

// 3. Mathematical Operators & Symbols
#import "math.typ": rm, pd, pm, mp, ee, ii, grad, laplace

// 4. Public Design Tokens & Theme Colors
#import "theme.typ": (
  primary-color,
  secondary-color,
  link-color,
  stroke-color,
  fill-color,
)
