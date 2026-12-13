% SPDX-License-Identifier: MIT
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{zjuengcourse}[2026/12/13 Unofficial course paper]
\newif\ifjournal
\DeclareOption{course}{\journalfalse}
\DeclareOption{journal}{\journaltrue}
\newif\ifsystemfonts
\DeclareOption{systemfonts}{\systemfontstrue}
\ProcessOptions\relax
\ifsystemfonts
  \LoadClass[UTF8,linespread=1,zihao=5,fontset=none,a4paper]{ctexart}
  \setCJKmainfont[AutoFakeBold=2]{SimSun}
  \newCJKfontfamily\coursekai{KaiTi}
  \setmainfont{Times New Roman}
\else
  \LoadClass[UTF8,linespread=1,zihao=5,fontset=fandol,a4paper]{ctexart}
  \newCJKfontfamily\coursekai{FandolKai-Regular.otf}
  \setmainfont{texgyretermes-regular.otf}[BoldFont=texgyretermes-bold.otf,
    ItalicFont=texgyretermes-italic.otf,BoldItalicFont=texgyretermes-bolditalic.otf]
\fi
\RequirePackage[hmargin=55.3bp,vmargin=70.9bp,headheight=32bp,headsep=6.5bp,footskip=32.5bp]{geometry}
\RequirePackage[cmex10]{amsmath}
\RequirePackage[noOT1]{newtxmath}
\newcommand\coursebody{\fontsize{10.5bp}{18bp}\selectfont}
\AddToHook{cmd/normalsize/after}{\coursebody}
\def\coursefoot{\hfil\fontsize{9bp}{11bp}\selectfont\thepage\hfil}
\def\courserule{\hrule width\dimexpr\textwidth-32bp\relax height .4bp}
\def\ps@course{%
  \def\@oddhead{\hfil\vbox{\courserule}\hfil}%
  \let\@evenhead\@oddhead
  \let\@oddfoot\coursefoot\let\@evenfoot\@oddfoot}
\newcommand{\masthead}[2]{\def\@mastzh{#1}\def\@masten{#2}}
\masthead{}{}
\def\ps@paperfirst{%
  \def\@oddhead{\hfil\vbox{%
    \ifx\@mastzh\@empty\else
    \hbox to \dimexpr\textwidth-32bp\relax{\hfil\fontsize{9bp}{11bp}\selectfont \@mastzh\hfil}%
    \vskip 1bp\fi
    \ifx\@masten\@empty\else
    \hbox to \dimexpr\textwidth-32bp\relax{\hfil\fontsize{10bp}{11bp}\selectfont \@masten\hfil}\fi%
    \vskip 10bp\courserule}\hfil}%
  \let\@evenhead\@oddhead
  \ifjournal\let\@oddfoot\@empty\else\let\@oddfoot\coursefoot\fi\let\@evenfoot\@oddfoot}
\pagestyle{course}
\RequirePackage{bm,graphicx,booktabs,caption}
\RequirePackage[sort&compress]{natbib}
\setcitestyle{super,square,comma}
\RequirePackage[hidelinks]{hyperref}
\setlength\columnsep{21bp}
\setlength\parindent{2em}
\setlength\emergencystretch{1em}
\raggedbottom
\ctexset{
 section={format=\raggedright\zihao{4}\normalfont,beforeskip=12bp,afterskip=12bp,afterindent=true},
 subsection={format=\raggedright\zihao{5}\bfseries,beforeskip=12bp,afterskip=12bp,afterindent=true},
 subsubsection={format=\zihao{5}\coursekai,runin=true,aftertitle={},beforeskip=0bp,afterskip=1em}}
\renewcommand\refname{参考文献(References):}
\renewcommand\bibsection{\section*{\zihao{4}\bfseries\refname}}
\renewcommand\bibfont{\fontsize{9bp}{18bp}\selectfont}
\setlength\bibsep{0bp}
\DeclareCaptionFont{smallfive}{\fontsize{9bp}{18bp}\selectfont}
\captionsetup{font=smallfive,labelsep=quad,skip=7.8bp}
% One counter and one hyperlink anchor for each bilingual caption.
\newcommand{\bicap}[2]{%
  \captionsetup{labelfont=bf,textfont=bf}%
  \caption{#1}%
  \begingroup\centering\normalfont\fontsize{9bp}{18bp}\selectfont
  \csname en@\@captype\endcsname\csname the\@captype\endcsname\quad #2\par\endgroup}
\def\en@figure{Fig.\,}
\def\en@table{Tab.\,}
\newcommand\engtitle[1]{\def\@engtitle{#1}}
\newcommand\cnabstract[1]{\def\@cnabstract{#1}}
\newcommand\enabstract[1]{\def\@enabstract{#1}}
\newcommand\cnkeywords[1]{\def\@cnkeywords{#1}}
\newcommand\enkeywords[1]{\def\@enkeywords{#1}}
\newcommand\paperinfo[1]{\def\@paperinfo{#1}}
\author{}
\ifjournal
  \paperinfo{\textbf{中图分类号：}\enspace\hrulefill\quad
    \textbf{文献标志码：}A\quad\textbf{文章编号：}1008-973X（20XX）00-0000-00\par
    \textbf{DOI:} 10.3785/j.issn.1008-973X.0000.00.000}
\else
  \paperinfo{}
\fi
\renewcommand\maketitle{%
  \pdfstringdefDisableCommands{\def\quad{ }}
  \hypersetup{pdftitle={\@title},pdfauthor={\@author}}%
  \twocolumn[{%
    \centering
    \vspace*{30bp}
    {\zihao{2}\bfseries\@title\par}
    \ifx\@author\@empty\else\vskip 9bp{\zihao{5}\@author\par}\fi
    \vskip 14bp
    \begin{minipage}{\dimexpr\textwidth-32bp\relax}
      \fontsize{9bp}{18bp}\selectfont
      \textbf{摘\quad 要：}\@cnabstract\par
      \textbf{关键词：}\@cnkeywords\par
      \ifx\@paperinfo\@empty\else\@paperinfo\par\fi
      \vskip 24bp
      {\centering\zihao{3}\bfseries\@engtitle\par}
      \vskip 16bp
      \fontsize{10.5bp}{18bp}\selectfont
      \textbf{Abstract: }\@enabstract\par
      \textbf{Keywords: }\@enkeywords
    \end{minipage}\par\vspace{16bp}
  }]%
  \thispagestyle{paperfirst}
  \coursebody
}
