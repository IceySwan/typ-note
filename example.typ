#import "lib.typ": *

#show: math-note.with(
  title: [实分析与泛函分析笔记],
  subtitle: [从测度论到希尔伯特空间基础],
  author: "Icey",
  date: datetime.today(),
  version: [v1.0],
)

#frontmatter[
  #align(center)[
    #text(size: 11pt, style: "italic")[
      “纯数学在某种意义上是逻辑思想的诗篇。” —— 阿尔伯特·爱因斯坦
    ]
  ]

  #v(1em)
  本笔记为理工科研究生阶段《实分析与泛函分析》核心内容的梳理总结。文档采用 `math-note` 模板排版，展示了定理族（定理、引理、命题、推论、定义、例题、问题、注、证明）、三级公式自动编号、数学算子缩写及附录体系。

  #v(1.5em)
  #outline(title: [目 录], depth: 2, indent: auto)
]

#mainmatter[

= 测度论与积分基础

实分析的基础建立在现代测度理论之上，它克服了黎曼积分在处理极限交换顺序时的本质局限。

== 可测空间与测度

设 $X$ 是一个非空集合，$cal(P)(X)$ 表示其幂集。

#definition(title: "Sigma 代数")[
  子集族 $cal(F) subset.eq cal(P)(X)$ 若满足下列条件，则称其为 $X$ 上的一个 $sigma$ 代数：
  1. 包含空集：$diameter in cal(F)$；
  2. 对补运算封闭：若 $A in cal(F)$，则 $A^c = X backslash A in cal(F)$；
  3. 对可数并封闭：若序列 ${A_n}_(n=1)^infinity subset.eq cal(F)$，则 $display(union.big_(n=1)^infinity A_n in cal(F))$。
  此时称二元组 $(X, cal(F))$ 为*可测空间*。
]

在可测空间上引入集合函数，即可定义测度：

#proposition(title: "测度列的连续性")[
  设 $(X, cal(F), mu)$ 为测度空间。
  1. 若 $A_1 subset.eq A_2 subset.eq dots$ 且 $display(lim_(n -> infinity) A_n = A)$，则有：
     $ lim_(n -> infinity) mu(A_n) = mu(A) $ <eq:measure-cont-up>
  2. 若 $A_1 supset.eq A_2 supset.eq dots$ 且存在某个 $k$ 使得 $mu(A_k) < infinity$，则有：
     $ lim_(n -> infinity) mu(A_n) = mu(display(inter.big_(n=1)^infinity A_n)) $ <eq:measure-cont-down>
]

== 积分与极限定理

勒贝格积分的优越性主要体现于强大的积分极限交换定理。

#lemma(title: "Fatou 引理")[
  设 $(X, cal(F), mu)$ 为测度空间，${f_n}$ 是一列非负可测函数，则：
  $ integral_X (display(lim inf_(n -> infinity) f_n)) dif mu <= lim inf_(n -> infinity) integral_X f_n dif mu $ <eq:fatou>
]

由引理 @eq:fatou 可以直接推导现代积分论的核心基石：

#theorem(title: "Lebesgue 控制收敛定理")[
  设可测函数列 $f_n : X -> bb(R)$ 几乎处处收敛于 $f$。若存在可积函数 $g in L^1(mu)$，使得对所有 $n$ 和几乎处处的 $x in X$ 均有 $|f_n (x)| <= g(x)$，则 $f$ 亦可积，且极限与积分次序可交换：
  $ lim_(n -> infinity) integral_X f_n dif mu = integral_X f dif mu $ <eq:dct>
]

#proof[
  因为 $|f_n| <= g$，所以 $g + f_n >= 0$ 且 $g - f_n >= 0$。根据 Fatou 引理分别应用于这两列非负函数：
  $ integral_X (g + f) dif mu <= lim inf_(n -> infinity) integral_X (g + f_n) dif mu = integral_X g dif mu + lim inf_(n -> infinity) integral_X f_n dif mu $
  两边消去有限值 $integral_X g dif mu$，可得：
  $ integral_X f dif mu <= lim inf_(n -> infinity) integral_X f_n dif mu $
  同理对 $g - f_n$ 运用 Fatou 引理可得 $integral_X f dif mu >= lim sup_(n -> infinity) integral_X f_n dif mu$。
  综合两者即得式 @eq:dct 成立。
]

#corollary(title: "级数求和与积分的交换")[
  设 ${u_k}$ 为可测函数列，且 $display(sum_(k=1)^infinity integral_X |u_k| dif mu < infinity)$，则：
  $ integral_X (display(sum_(k=1)^infinity u_k)) dif mu = sum_(k=1)^infinity integral_X u_k dif mu $
]

= 希尔伯特空间与算子理论

当向量空间同时具备内积与完备范数时，欧氏几何的许多优雅性质（如正交投影与勾股定理）便能推广到无穷维空间。

== 内积空间与柯西-施瓦茨不等式

#definition(title: "内积空间与 Hilbert 空间")[
  设 $cal(H)$ 是复数域 $bb(C)$ 上的线性空间。若存在映射 $chevron.l dot.c, dot.c chevron.r: cal(H) times cal(H) -> bb(C)$ 满足共轭对称性、第一变元线性与正定性，则称其为*内积空间*。
  内积诱导范数 $||x|| = sqrt(lr(chevron.l x, x chevron.r))$。若 $cal(H)$ 在该诱导度量下是完备的，则称 $cal(H)$ 为 *Hilbert 空间*。
]

#example(title: "L2 空间")[
  设 $(Omega, cal(F), mu)$ 为测度空间，定义平方可积函数空间：
  $ L^2(Omega) = { f: Omega -> bb(C) bar.v integral_Omega |f|^2 dif mu < infinity } $
  其内积定义为：
  $ chevron.l f, g chevron.r = integral_Omega f(x) overline(g(x)) dif mu $
  根据 Riesz-Fischer 定理，$L^2(Omega)$ 在此内积下构成完备的复 Hilbert 空间。
]

#problem(title: "柯西-施瓦茨不等式及等号条件")[
  证明对任意 $x, y in cal(H)$，均有：
  $ |chevron.l x, y chevron.r| <= ||x|| dot.c ||y|| $ <eq:cs-ineq>
  并给出等号成立的充要条件。
]

#proof[
  若 $y = 0$，不等式显然成立且两边为 0。
  若 $y != 0$，对任意标量 $lambda in bb(C)$，利用内积正定性：
  $ 0 <= ||x - lambda y||^2 = ||x||^2 - lambda chevron.l y, x chevron.r - overline(lambda) chevron.l x, y chevron.r + |lambda|^2 ||y||^2 $
  取 $lambda = display((chevron.l x, y chevron.r) / ||y||^2)$ 代入上式整理即得：
  $ 0 <= ||x||^2 - (|chevron.l x, y chevron.r|^2) / ||y||^2 ==> |chevron.l x, y chevron.r|^2 <= ||x||^2 ||y||^2 $
  开方即得式 @eq:cs-ineq。等号成立当且仅当 $||x - lambda y|| = 0$，即 $x$ 与 $y$ 线性相关。
]

#remark[
  柯西-施瓦茨不等式保证了内积的连续性：若 $x_n -> x$ 且 $y_n -> y$，则 $chevron.l x_n, y_n chevron.r -> chevron.l x, y chevron.r$。
]

]

#appendix[

= 常用数学算子与模板语法速查

== 模板内建数学算子

模板在 `styles/operator.typ` 中预设了常用算子与常数符号，避免重复书写：

#table(
  columns: (1fr, 1.5fr, 2fr),
  align: (center, center, left),
  stroke: 0.5pt + stroke-color,
  fill: (_, row) => if row == 0 { fill-color } else { none },
  table.header([*命令*], [*输出效果*], [*数学含义*]),
  [`dif`], [$dif x$], [Typst 原生微分算子（直立体）],
  [`#pd`], [$#pd f / #pd x$], [偏微分算子 $partial$ 别名],
  [`#ee`], [$#ee^(i pi) + 1 = 0$], [自然底数直立体 $upright(e)$ 别名],
  [`#ii`], [$#ii^2 = -1$], [虚数单位直立体 $upright(i)$ 别名],
  [`#grad`], [$#grad f$], [梯度算子 $nabla$ 别名],
  [`#laplace`], [$#laplace u = 0$], [拉普拉斯算子 $Delta$ 别名],
  [`#pm` / `#mp`], [$#pm 1$ / $#mp 1$], [正负号与负正号别名],
)

== 环境调用示例

```typst
#import "lib.typ": *

#show: math-note.with(
  title: [线性代数笔记],
  author: "张三",
  date: datetime.today(),
)

= 特征值与特征向量

#definition(title: "特征值")[
  设 $A in bb(C)^(n times n)$，若存在非零向量 $v$ 及标量 $lambda$ 满足：
  $ A v = lambda v $
  则称 $lambda$ 为 $A$ 的特征值。
]

#theorem(title: "谱定理")[
  任意正规矩阵均可酉对角化。
]

#proof[
  利用 Schur 引理及酉相似变换即可归纳证明。
]
```

]
