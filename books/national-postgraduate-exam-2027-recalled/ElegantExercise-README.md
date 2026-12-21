# ElegantExercise —— 优雅习题集模板（《线性代数 500 例》）

面向「例题 + 提示 + 详解」类中文数学书。设计参考 ElegantBook，针对习题集工作流重新设计。

## 文件清单
```
ElegantExercise/
├── elegantexercise.cls        ← 模板核心（唯一必需的模板文件）
├── main.tex                   ← 主文件（封面/扉页/目录/各章/附录/参考文献）
├── chapters/
│   ├── preface.tex            前言
│   ├── ch01-determinant.tex … ch05-quadratic-forms.tex   示例章节（18 道例题）
│   ├── appendix-notation.tex  附录：常用记号
│   └── references.tex         参考文献
├── latexmkrc  Makefile        一键编译配置
├── main.pdf                   完整版（含解答）
└── main-nosolution.pdf        学生版（隐藏解答）
```

## 编译
需要 **XeLaTeX**（TeX Live 2020+ / MiKTeX 均可，已含 Fandol 中文字体与 newpx）。
```
latexmk -xelatex main.tex          # 或 make        → main.pdf
make student                       # 学生版          → main-nosolution.pdf
```
Overleaf：Menu → Compiler 选 XeLaTeX。VS Code (LaTeX Workshop)：Recipe 选 xelatex。

## 类选项  `\documentclass[选项]{elegantexercise}`
| 选项 | 作用 |
|---|---|
| `indigo`(默认) `teal` `wine` `ink` | 四套配色（主色 + 点缀色） |
| `nosolution` | 隐藏所有 `solution` / `answer`，生成学生版 |
| `noto` | 改用思源宋体/黑体（需系统安装 Noto CJK） |
| `a4` | A4 纸（默认 B5） |

## 环境与命令
```latex
\begin{problem}[title={标题}, diff=4, src=来源]\label{prob:x}  题目  \end{problem}
\begin{hint}   思路点拨 \end{hint}
\begin{solution} 完整解答（自动带 ■） \end{solution}
\begin{answer}  仅答案 \end{answer}
\begin{remark}  注 / 推广 \end{remark}
\begin{keypoints} 知识要点 \end{keypoints}
\begin{theorem}[名称] \begin{lemma} \begin{proposition} \begin{corollary} \begin{definition}
\begin{proof} … \end{proof}
```
- 例题编号 **全书连续** 1–500（`例 37`），交叉引用写 `例~\ref{prob:x}`。
- `diff` 取 1–5，显示为星级；`\diffstars{3}` 可在正文单独使用。
- 封面信息：`\title \subtitle \author \institute \version \date`，`\makecover` 出封面，`\maketitle` 出扉页。
- 速记：`\R \C \Q \Z \T`(转置) `\Her` `\vc{x}`(粗体向量) `\mat{..}` `\dmat{..}` `\rank \tr \diag \adj \Span \Ker \Img`
  `\abs{} \norm{} \inner{}{}`，`\boxed{}` 为琥珀色结果框。

## 扩写到 500 例
每章一个 `.tex`，在 `main.tex` 里 `\input` 即可；`problem` 计数器全书连续，无需手工编号。
