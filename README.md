# typ-note

简洁、优雅的 Typst 理工科笔记与学术小册排版模板。

## 特性

- **完善的定理环境**：基于 `ctheorems` 提供 `theorem`（定理）、`lemma`（引理）、`proposition`（命题）、`corollary`（推论）、`definition`（定义）、`example`（例）、`problem`（问题）、`remark`（注）、`proof`（证明），配备专属色彩体系与墓碑符（$square$）。
- **数理公式分级编号**：支持 `(章节.小节.公式号)`（如 `(1.1.1)`）自动编号与计数器重置，支持长公式自适应页面缩放。
- **常用数学算子速查**：内置 `#pd`（偏导）、`#ee`（直立体自然对数底）、`#ii`（虚数单位）、`#grad`（梯度）、`#laplace`（拉普拉斯）等别名。
- **学术级版面**：
  - A4 纸张，标准 2.5cm 边距；
  - 动态章节页眉与分割线，页脚居中页码；
  - 结构分流：`#frontmatter`（罗马数字页码）、`#mainmatter`（章节编号 `1.1`）、`#appendix`（附录编号 `A.1`）。
- **中西文字体混排**：内置针对 CJK（思源黑体/思源宋体/霞鹜文楷）与西文衬线/数学字体（Source Serif / New Computer Modern Math）的排版优化。

## 目录结构

```text
.
├── lib.typ          // 统一导入入口
├── theme.typ        // 字体栈、品牌色与环境配色
├── math.typ         // 定理族、数学算子与公式编号规则
├── book.typ         // 笔记主模板容器与页面布局
└── example.typ      // 完整的实分析与泛函分析排版范例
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

#definition("线性空间")[
  设 $V$ 为数域 $F$ 上的非空集合，若在 $V$ 上定义了加法与数乘运算……
]

#theorem("Cayley-Hamilton 定理")[
  设 $A$ 为方阵，其特征多项式为 $p(lambda) = det(lambda I - A)$，则：
  $ p(A) = 0 $ <eq:cayley-hamilton>
]

#proof[
  利用伴随矩阵的代数性质可直接推导完成证明。 #qedhere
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
