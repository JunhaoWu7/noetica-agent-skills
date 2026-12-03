# 写作指南

## {{VENUE}} 投稿要求（{{CHECK_DATE}} 核对官方模板与 Author Instructions）

来源：{{INSTRUCTIONS_URL}}，模板 {{TEMPLATE_URL}}。只记录官方原文中能找到的规则；正式投稿前重新核对官网是否更新。

{{VERIFIED_RULES}}

## 当前想法状态（尚未定稿）

以下是讨论共识，不是已验证结论；写进正文前必须有实验或文献支撑。

{{IDEA_STATUS}}

## 写作约定

- 正文用 `\projectname{}` 指代项目名。
- 页眉标题：默认与论文标题相同，只有一行放不下才缩写；改标题时同步修改并检查第 2 页页眉。不放宏，不换行。
- 不写未验证的数字、配置或贡献；空缺处用草稿标注宏。
- 版式与页数以 pdfLaTeX 为准（Overleaf 默认）。在服务器上运行 `bash notes/pdfbuild.sh`，结果在 `_build/pdf/main.pdf`。不要用 XeTeX 类工具（tectonic、xelatex）检查版式。
