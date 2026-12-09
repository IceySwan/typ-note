# Changelog

本文件记录 `typ-note` 模板的主要变更。格式参考 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/)。

## 2026-12-14

### Added
- 新增 `styles/typography.typ`，抽离正文排版（`prose`）、标题字号与间距配置、双语辅助函数（`bilingual`）及中文强调混排规则（`cjk-emphasis`，正文与定理内中文保持直立楷体、西文斜体，并保留参考文献原有斜体样式）。
- 在 `styles/operator.typ` 中补充 Riemann-Hilbert 与 Dirac 括号相关缩写（`specvar`、`density`、`bra`、`ket`、`pairing`、`Res`、`pv` 等）。
- 在 `styles/theme.typ` 中新增 `environment-font` 与图表共享色板 Token（`ink`、`accent`、`guide`、`tint`、`accent-tint`）。
- 新增 `CHANGELOG.md`。

### Changed
- 将样式模块目录由 `style/` 重命名为 `styles/`，同时保留根目录 `lib.typ` 作为统一导入入口。
- 用自研零依赖定理与证明实现重写 `styles/theorems.typ`（移除对 `@preview/theorion` 的外部依赖）：
  - 以统一的 `_kinds` 配置表管理 12 类带框编号环境，基于 Typst 原生 `counter(figure.where(numbering: _number))` 实现跨环境共享三级编号与交叉引用；
  - 将 `proof`、`solution` 与 `remark` 统一为无边框文本块（`_plain`），并支持列表及无标签块级公式末行的 QED 对齐。
- 精简重构 `styles/book.typ`：合并 `mainmatter` / `appendix` 为 `_chapters`，单次遍历计算动态双栏页眉（`note-header`），抽离公式编号（`_equations`）与封面布局（`_cover`），保留默认中文配置（`lang: "zh"`）。
- 更新 `README.md` 与 `example.typ` 中的目录路径说明。

### Removed
- 移除对 `@preview/theorion` 外部包的依赖。

## 2026-12-01

### Changed
- 将模板拆分重构至 `style/` 目录（`book.typ`、`operator.typ`、`theme.typ`、`theorems.typ`），并默认启用中文排版配置。
- 扩展数学算子库与学术版面样式（双栏页眉、`frontmatter` / `mainmatter` / `appendix` 结构与智能公式编号）。

## 2026-09-03

### Added
- 初始提交：建立 `typ-note` 基础模板（`lib.typ`、`book.typ`、`math.typ`、`theme.typ`）及实分析与泛函分析示例文档 `example.typ`。
