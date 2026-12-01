# typ-note

简洁、优雅的 Typst 理工科笔记与学术小册排版模板。

## 特性

- **完善的定理环境**：基于 `theorion`（`cosmos.clouds` 主题）提供 `theorem`（定理）、`lemma`（引理）、`proposition`（命题）、`corollary`（推论）、`definition`（定义）、`example`（例）、`problem`（问题）、`remark`（注）、`proof`（证明）及附录推论 `appendix-corollary`。
- **智能公式编号与缩放**：支持按章节编号 `(1.1)` / `(A.1)`（仅对带 `<label>` 的块级公式自动编号，无标签公式保持简洁），并支持超宽公式自适应页面缩放。
- **常用数学算子速查**：内置代数/线性代数算子（`Ker`、`Hom`、`Spec`、`GL`、`xarrow`、`ip` 等）以及分析学常用缩写（`#pd`、`#ee`、`#ii`、`#grad`、`#laplace` 等）。
- **学术级版面**：
  - 支持 A4 纸张与自定义边距、`logo` 封面、中英文切换（默认中文 `lang: "zh"`）；
  - 动态双栏页眉（自动隐藏章首页页眉，左栏显示小节/运行标题，右栏显示章节名）与页脚；
  - 结构分流：`#frontmatter`（罗马数字页码）、`#mainmatter`（章节编号 `1.1`）、`#appendix`（附录编号 `A.1` 与书签控制）。
- **中西文字体混排**：内置针对 CJK（思源黑体/思源宋体）与西文衬线/数学字体（Source Serif 4 / New Computer Modern Math）的 `latin-in-cjk` 排版优化。

## 目录结构

```text
.
├── lib.typ              // 统一导入入口
├── example.typ          // 完整的实分析与泛函分析排版范例
└── style/
    ├── theme.typ        // 字体栈、品牌色与图形设计 Token
    ├── theorems.typ     // Theorion 定理族与编号配置
    ├── operator.typ     // 数学算子、箭头与符号缩写库
    └── book.typ         // 笔记主模板容器与页面布局
```

## 快速上手

```typst
#import "lib.typ": *

#show: math-note.with(
  title: [高等代数笔记],
  subtitle: [从线性空间到特征值分解],
  author: "Your Name",
  date: datetime.today(),
)

#mainmatter[

= 线性空间与基

== 线性变换与特征值

#definition(title: "线性空间")[
  设 $V$ 为数域 $F$ 上的非空集合，若在 $V$ 上定义了加法与数乘运算……
]

#theorem(title: "Cayley-Hamilton 定理")[
  设 $A$ 为方阵，其特征多项式为 $p(lambda) = det(lambda I - A)$，则：
  $ p(A) = 0 $ <eq:cayley-hamilton>
]

#proof[
  利用伴随矩阵的代数性质可直接推导完成证明。
]

]
```

## 编译运行

确保本地已安装 [Typst](https://github.com/typst/typst)（推荐 0.11+ / 0.15+）：

```bash
# 编译示例文档
typst compile example.typ output.pdf

# 实时监听预览
typst watch example.typ
```

## 开源协议

MIT License
