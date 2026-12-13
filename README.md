# 浙江大学学报（工学版）LaTeX 模板

参照《浙江大学学报（工学版）》2026 年 9 月 Word 稿样制作的非官方 XeLaTeX 课程论文模板。支持双栏正文、中英文摘要、可编辑刊头、双语图表题名和 BibTeX 顺序编码引用。示例数据只用于排版练习。

[下载源码 ZIP](https://github.com/xrkkkt/zju-eng-course/archive/refs/heads/main.zip) · [反馈问题](https://github.com/xrkkkt/zju-eng-course/issues) · [提交 PR](https://github.com/xrkkkt/zju-eng-course/compare)

## 选择入口

- main.tex 是课程版，首页显示双语课程名、横线和页码，后续页保留横线及页码，隐藏出版字段。
- journal.tex 是学报版，首页有双语刊头、横线和出版字段，后续页保留横线及页码。文章编号和 DOI 为原稿占位格式，不能作为正式发表信息。
- 两版共用 main.tex 中的正文。用 `\paperinfo{...}` 覆盖信息栏，用 `\paperinfo{}` 隐藏。匿名稿可删除 `\author`。

## 修改刊头

在 main.tex 顶部找到 `\masthead{中文刊头}{英文刊头}`。编译 journal.tex 时使用 `\ifjournal` 下的一行，编译 main.tex 时使用 `\else` 下的一行。换课或更换刊名只需修改对应的一行，无需改类文件。两种语言各占一行，建议使用简短名称。单语示例为 `\masthead{数据挖掘}{}`。课程英文名为示例译法。出版字段独立于刊名，换刊时请同步修改或隐藏原占位信息。

## 编译

在线编辑器可上传源码 ZIP，选择上面的任一入口作为主文件，使用 XeLaTeX。建议完整 TeX Live 2026。命令行在源码目录运行

    latexmk -xelatex main.tex
    latexmk -xelatex journal.tex

也可依次执行 xelatex main、bibtex main、xelatex main、xelatex main。学报版将四条命令中的 main 换成 journal。精简安装需补齐 ctex、xeCJK、Fandol、TeX Gyre、newtx 及其数学字体、amsmath、geometry、booktabs、caption、natbib 和 hyperref 等依赖。

## 改写示例

1. 修改题名、作者与中英文摘要和关键词。中文摘要 250–300 字，包含目的、方法、结果和结论，关键词 5–8 个。引言直接接在 `\maketitle` 后。
2. 一级、二级、三级标题依次用 `\section`、`\subsection`、`\subsubsection`。三级标题后直接写正文。正文五号，基线间距 18 bp，栏距 21 bp。按原稿导出结果校准，未强制每页 45 行。段距、公式和浮动体会影响行数。
3. 单栏图用 `\linewidth` 控制宽度，跨栏用 figure* 或 table*。`\bicap{中文题名}{English title}` 生成共用编号的双语题名，紧跟 `\label`。图题置下，表题置上。数学公式用 equation 和 `\eqref`，向量可用 `\bm`。
4. 在 references.bib 中替换示例，正文用 `\cite{键名}`。随附的 zjuengcourse.bst 保留英文作者姓氏大小写，加粗期刊名。中文条目可用可选字段 englishref 提供核实过的完整英译，排在同一编号下方。字段写法示意

        englishref = {Author A. Translated title [J]. \textbf{Journal Name}, 2026, 1(1): 1--5}

5. 交稿前删除示例数据和占位符，检查跨页图表、长公式、参考文献及作者分工。

## 欢迎贡献

如果你发现模板有不合理的地方，或与《浙江大学学报（工学版）》的格式要求有出入，欢迎提交 Issue 或直接发起 Pull Request（PR）。例如，长标题换行、双栏图表跨页、文献著录和不同系统下的字体兼容性都值得改进。

反馈排版问题时，建议附上最小可编译示例、编译环境和预期效果。修改公共样式后，请分别编译课程版与学报版，方便大家核对。请先移除示例和截图中的个人信息及未公开内容。

## 字体和许可

默认用 Fandol 宋体、楷体，TeX Gyre Termes 和 NewTX 数学字体。已安装 SimSun、KaiTi 和 Times New Roman 的电脑可将 main.tex 的类声明改为 `\documentclass[systemfonts]{zjuengcourse}`。两种入口均继承该设置。字体、断行、数学排版和文献标点可能与 Word 和 MathType 不同。正式投稿请另行核对期刊规定。

原创类文件、说明与示例采用 MIT 许可，见 LICENSE。zjuengcourse.bst 单独遵循 LPPL 1.3c 或更高版本，改自 Zeping Lee 的 [gbt7714-numeric.bst v2.3.0](https://github.com/zepinglee/gbt7714-bibtex-style)，文件头保留作者与修改说明。未附第三方字体或课程原始资料。
