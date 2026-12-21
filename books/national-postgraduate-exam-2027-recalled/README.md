# 2027 年考研数学试题与解析（回忆版）

根据用户提供的试题图片及配套还原材料整理，包含数学一、数学二、数学三各 22 题，题目和解析由 GPT 辅助完成。材料标题所载年份和题面尚未经过官方原卷核实，不能视作官方公布的试题；存在差异的题面已在对应解析中说明。数学终审及官方答案核对尚未完成。

- `main.tex`：ElegantBook 4.7 排版源码，含重新设计的封面；题干和选项有独立题框。
- `qa.json`：来源、编译与审核状态。
- `exam-zh-*.sty`、`LICENSE`：选择题排版依赖，来自 [exam-zh](https://github.com/xkwxdyy/exam-zh)，按 LPPL 1.3c 分发。

## 模板与编译

使用仓库内的 [ElegantBook 4.7 原版类](../../vendor/elegantbook/4.7/)，并保留其许可证。项目设置为 BibTeX 参考文献后端。

在本目录执行 `./build.sh /tmp/2027-kaoyan-math.pdf`，脚本会将源码、选择题模块和仓库内模板复制到临时目录，通过 Tectonic 编译；省略参数时输出到本目录的 `main.pdf`。需要支持中文字体的环境、Tectonic 及其模板所需宏包。也可设置 `TEXINPUTS=../../vendor/elegantbook/4.7//:`，使用包含相应宏包与字体的完整 XeLaTeX 环境编译。

已使用 Tectonic 实际编译并检查页面；仓库要求 PDF 用 XeLaTeX 实编并通过中文映射和逐页质量检查后才能提交，当前尚未完成该 XeLaTeX 门禁。官方原卷及数学终审状态见 `qa.json`。
