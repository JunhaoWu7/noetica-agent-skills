# {{SHORT_NAME}} 论文工作稿（{{VENUE}}）

暂定标题：**{{WORKING_TITLE}}**（工作标题，未定稿）

基于 {{VENUE}} 官方 LaTeX 模板。官方示例原文保留在 `notes/{{TEMPLATE_DIR}}/`，供查阅格式说明。

## 目录

- 根目录：编译入口 `main.tex`、共享设置 `preamble.tex`、参考文献库 `main.bib`、官方样式文件。
- `sec/`：正文、声明与附录的章节。
- `figures/`、`tables/`：定稿的图片与表格源码；绘图脚本在代码仓库 {{CODE_REPO}}。
- `notes/`：写作、调研与规划笔记，不参与编译；`notes/pdfbuild.sh` 用 pdfLaTeX 编译检查。
- `AGENTS.md`：AI 协作与同步约定。

## 日常编辑

Overleaf 的主文档选择根目录 `main.tex`（菜单 → Main document）。

- `sec/0_abstract.tex`、`sec/1_intro.tex`：摘要、引言。
- `sec/2_related_work.tex`：相关工作。
- `sec/3_*.tex`：核心章节。
- `sec/4_experiments.tex`、`sec/5_conclusion.tex`：实验、结论。
- `sec/6_statements.tex`：会议要求的不编号声明。
- `sec/X_appendix.tex`：附录。
- `preamble.tex`：`\projectname` 及 TODO 开关。隐藏不等于完成。

## 版本切换

{{VERSION_SWITCH}}

改标题时同步修改 `main.tex` 里的页眉标题，并检查第 2 页页眉。
