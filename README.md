# typ-note

简洁、优雅的 Typst 理工科笔记与学术小册排版模板。

> 除本 README 外，其余代码均由人工智能（GPT & Gemini）编写实现，能工智人仅负责提出需求与设计方案。本模板抽象自个人自用模板，可能仍存在部分疏漏或 Bug。

## 仓库结构

```text
.
├── lib.typ                // 统一导入入口
├── example.typ            // 示例文档
├── CHANGELOG.md           // 变更日志
└── styles/
    ├── theme.typ          // 字体栈、品牌色与图形设计 Token
    ├── typography.typ     // 正文排版、标题层级与中文强调规则
    ├── theorems.typ       // 自研双语定理族、QED 尾行分发与编号配置
    ├── operator.typ       // 数学算子、箭头与符号缩写库
    └── book.typ           // 笔记主模板容器、封面、页眉页脚与公式编号
```

## LICENSE

MIT License
