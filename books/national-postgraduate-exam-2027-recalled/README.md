# 2027 年考研数学试题与解析（回忆版）

根据用户提供的试题图片及配套还原材料整理，包含数学一、数学二、数学三各 22 题，题目和解析由 GPT 辅助完成。材料标题所载年份和题面尚未经过官方原卷核实，不能视作官方公布的试题；存在差异的题面已在对应解析中说明。数学终审及官方答案核对尚未完成。

- `main.tex`：完整可编辑 LaTeX 题目与解析，题干和选项有独立题框。
- `qa.json`：来源、编译与审核状态。
- `exam-zh-*.sty`、`LICENSE`：选择题排版依赖，来自 [exam-zh](https://github.com/xkwxdyy/exam-zh)，按 LPPL 1.3c 分发。

## 编译

在本目录使用支持中文字体的 TeX 环境，安装 `ctex`、`amsmath`、`tikz`、`tcolorbox` 等宏包，运行 XeLaTeX 两遍，或使用 `tectonic -X compile main.tex`。当前版本已使用 Tectonic 编译；仓库要求用 XeLaTeX 实编并经中文映射与逐页质量检查合格后才能提交 PDF，现阶段不将 Tectonic 编译产物作为已通过该门禁的 PDF 提交。
