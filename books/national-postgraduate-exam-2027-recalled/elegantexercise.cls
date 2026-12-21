%%==============================================================================
%%  elegantexercise.cls  ——  优雅习题集模板 (Elegant Exercise Book)
%%  面向：中高难度「例题 + 详解」类中文数学书（如《线性代数 500 例》）
%%  引擎：XeLaTeX（推荐 latexmk -xelatex）
%%  设计参考：ElegantBook，但整体重新设计，并针对「例题—提示—解答」
%%           工作流做了专门的环境与版式。
%%==============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{elegantexercise}[2026/12/21 v1.0 Elegant Exercise Book for Chinese]

%% ---------------------------------------------------------------------------
%% 1. 选项
%% ---------------------------------------------------------------------------
\RequirePackage{etoolbox}
\newtoggle{ee@solution}\toggletrue{ee@solution}
\newtoggle{ee@noto}
\def\ee@theme{indigo}
\def\ee@papersize{b5paper}
\DeclareOption{nosolution}{\togglefalse{ee@solution}} % 只出题目，隐藏解答（学生版）
\DeclareOption{noto}{\toggletrue{ee@noto}}            % 使用思源 (Noto CJK) 字体
\DeclareOption{a4}{\def\ee@papersize{a4paper}}        % A4 纸张（默认 B5）
\DeclareOption{indigo}{\def\ee@theme{indigo}}         % 靛蓝 + 琥珀（默认）
\DeclareOption{teal}{\def\ee@theme{teal}}             % 青碧 + 珊瑚
\DeclareOption{wine}{\def\ee@theme{wine}}             % 酒红 + 古金
\DeclareOption{ink}{\def\ee@theme{ink}}               % 墨灰 + 朱砂
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

% 习题集按连续阅读排版，避免在封面、前言和章节之间产生空白衬页。
\edef\ee@classopts{\ee@papersize,zihao=5,twoside,openany}
\iftoggle{ee@noto}
  {\edef\ee@classopts{\ee@classopts,fontset=none}}
  {\edef\ee@classopts{\ee@classopts,fontset=fandol}}
\expandafter\LoadClass\expandafter[\ee@classopts]{ctexbook}

%% ---------------------------------------------------------------------------
%% 2. 版面
%% ---------------------------------------------------------------------------
\RequirePackage[inner=21mm,outer=17mm,top=24mm,bottom=26mm,
                headheight=22pt,headsep=7mm,footskip=11mm]{geometry}
\ifdim\paperwidth>180mm
  \geometry{inner=29mm,outer=24mm,top=29mm,bottom=31mm,headsep=10mm}
\fi
\linespread{1.22}
\setlength{\parskip}{0pt}
\raggedbottom

%% ---------------------------------------------------------------------------
%% 3. 字体：西文 Palatino 风格 (newpx) + 中文宋/黑/楷
%% ---------------------------------------------------------------------------
\RequirePackage{amsmath,amssymb,amsthm,mathtools,bm}
\RequirePackage{newpxtext}
\RequirePackage[bigdelims,vvarbb]{newpxmath}
% Keep the TeX Gyre sans face beside the source so the template compiles on
% case-sensitive systems without relying on a system font installation.
\setsansfont{texgyreheros-regular.otf}[
  Path=./,
  BoldFont=texgyreheros-bold.otf,
  ItalicFont=texgyreheros-italic.otf,
  BoldItalicFont=texgyreheros-bolditalic.otf,
  Scale=MatchLowercase]
\setmonofont{texgyreheros-regular.otf}[Path=./,Scale=MatchLowercase]
\iftoggle{ee@noto}{%
  \setCJKmainfont{Noto Serif CJK SC}[BoldFont={Noto Serif CJK SC Bold}]
  \setCJKsansfont{Noto Sans CJK SC}[BoldFont={Noto Sans CJK SC Bold}]
  \setCJKmonofont{Noto Sans CJK SC}
  \newCJKfontfamily\kaishu{FandolKai-Regular.otf}
}{}

%% ---------------------------------------------------------------------------
%% 4. 配色
%% ---------------------------------------------------------------------------
\RequirePackage[dvipsnames,svgnames,table]{xcolor}
\ifdefstring{\ee@theme}{indigo}{%
  \definecolor{eemain}{RGB}{33,60,112}\definecolor{eeaccent}{RGB}{201,133,42}}{}
\ifdefstring{\ee@theme}{teal}{%
  \definecolor{eemain}{RGB}{13,92,99}\definecolor{eeaccent}{RGB}{217,104,66}}{}
\ifdefstring{\ee@theme}{wine}{%
  \definecolor{eemain}{RGB}{116,30,52}\definecolor{eeaccent}{RGB}{184,138,56}}{}
\ifdefstring{\ee@theme}{ink}{%
  \definecolor{eemain}{RGB}{48,52,64}\definecolor{eeaccent}{RGB}{176,62,50}}{}
\definecolor{eegray}{RGB}{110,112,122}

%% ---------------------------------------------------------------------------
%% 5. 常用宏包
%% ---------------------------------------------------------------------------
\RequirePackage{tikz}
\usetikzlibrary{calc,shapes.geometric,arrows.meta}
\RequirePackage[most]{tcolorbox}
\RequirePackage{pgffor}
\RequirePackage{environ}
\RequirePackage{booktabs,multirow,array}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage{titletoc}
\RequirePackage{xparse}
\RequirePackage{microtype}
\RequirePackage[unicode,colorlinks=true,linkcolor=eemain,citecolor=eeaccent,
  urlcolor=eemain,bookmarksnumbered=true,bookmarksopen=true,linktoc=all]{hyperref}

\allowdisplaybreaks[2]
\setlength{\jot}{4pt}
\numberwithin{equation}{chapter}

\setlist[enumerate,1]{label=\textup{(\arabic*)},leftmargin=2.4em,itemsep=2pt,topsep=3pt,parsep=0pt,partopsep=0pt}
\setlist[enumerate,2]{label=\textup{(\alph*)},leftmargin=2.2em,itemsep=1pt,topsep=2pt}
\setlist[itemize,1]{label=\textcolor{eeaccent}{\raisebox{.15ex}{\scriptsize$\blacksquare$}},leftmargin=2.2em,itemsep=2pt,topsep=3pt,parsep=0pt}
\setlist[itemize,2]{label=\textcolor{eeaccent}{--},leftmargin=2em}

%% ---------------------------------------------------------------------------
%% 6. 标题样式
%% ---------------------------------------------------------------------------
\ctexset{contentsname={目\quad 录},appendixname={附录}}

% 章首大号水印数字（仅正文章节）
\newcommand\ee@chapdeco{%
  \if@mainmatter
  \begin{tikzpicture}[remember picture,overlay]
    \node[anchor=north east,inner sep=0pt,text=eemain!9]
      at ($(current page.north east)+(-1.1cm,-1.2cm)$)
      {\fontsize{104}{104}\selectfont\sffamily\bfseries\thechapter};
  \end{tikzpicture}%
  \fi}
\newcommand\ee@chapformat{\ee@chapdeco\raggedright}
\newcommand\ee@chapnameformat{\sffamily\zihao{-4}\bfseries\color{eeaccent}}
\newcommand\ee@chapnumformat{\sffamily\zihao{-4}\bfseries\color{eeaccent}}
\newcommand\ee@chaprule{%
  \par\nointerlineskip\vspace{7pt}%
  {\color{eemain}\rule{\linewidth}{0.7pt}}\par\nointerlineskip\vspace{-1.45pt}%
  {\color{eeaccent}\rule{2.8cm}{2.2pt}}\par}
\newcommand\ee@chaptitleformat[1]{%
  {\zihao{1}\sffamily\bfseries\color{eemain}#1}\ee@chaprule}

\ctexset{
  chapter={
    name={第,章}, number={\arabic{chapter}},
    format=\ee@chapformat,
    nameformat=\ee@chapnameformat,
    numberformat=\ee@chapnumformat,
    titleformat=\ee@chaptitleformat,
    aftername={\par\nobreak\vspace{.5\baselineskip}},
    beforeskip=34pt, afterskip=30pt,
    pagestyle=plain, fixskip=true},
  section={
    format=\zihao{4}\sffamily\bfseries\color{eemain}\raggedright,
    numberformat=\color{eeaccent},
    aftername=\enspace,
    beforeskip=3.0ex plus 1ex minus .3ex, afterskip=1.6ex plus .3ex},
  subsection={
    format=\zihao{-4}\sffamily\bfseries\color{eemain}\raggedright,
    numberformat=\color{eeaccent},
    aftername=\enspace,
    beforeskip=2.4ex plus 1ex minus .3ex, afterskip=1.2ex plus .2ex},
  subsubsection={
    format=\sffamily\bfseries\color{eemain}\raggedright,
    beforeskip=1.8ex plus .5ex, afterskip=1ex}
}

%% ---------------------------------------------------------------------------
%% 7. 页眉页脚
%% ---------------------------------------------------------------------------
\renewcommand\chaptermark[1]{%
  \if@mainmatter\markboth{第\,\thechapter\,章\quad #1}{}\else\markboth{#1}{}\fi}
\renewcommand\sectionmark[1]{\markright{\thesection\quad #1}}

\newcommand\ee@hdr[1]{{\sffamily\small\color{eemain}#1}}
\newcommand\ee@pgnum{{\sffamily\small\bfseries\color{eeaccent}\thepage}}
\newcommand\ee@headrule{%
  \vbox to 0pt{\vskip 2pt
    \hbox to\headwidth{\color{eemain!60}\vrule height .4pt depth 0pt width\headwidth}%
    \nointerlineskip\vskip-0.9pt
    \hbox to\headwidth{\ifodd\c@page\hfill\fi
      {\color{eeaccent}\vrule height 1.4pt depth 0pt width 22mm}%
      \ifodd\c@page\else\hfill\fi}\vss}}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[LE]{\ee@pgnum\hspace{1.2em}\ee@hdr{\leftmark}}
\fancyhead[RO]{\ee@hdr{\rightmark}\hspace{1.2em}\ee@pgnum}
\renewcommand\headrulewidth{0.4pt}
\let\headrule\ee@headrule
\fancypagestyle{plain}{%
  \fancyhf{}%
  \renewcommand\headrulewidth{0pt}%
  \def\headrule{}%
  \fancyfoot[C]{\ee@pgnum}}
\fancypagestyle{fancy}{%
  \fancyhf{}%
  \fancyhead[LE]{\ee@pgnum\hspace{1.2em}\ee@hdr{\leftmark}}%
  \fancyhead[RO]{\ee@hdr{\rightmark}\hspace{1.2em}\ee@pgnum}%
  \renewcommand\headrulewidth{0.4pt}%
  \let\headrule\ee@headrule}
% 空白页不带页眉
\def\cleardoublepage{\clearpage\if@twoside\ifodd\c@page\else
  \hbox{}\thispagestyle{empty}\newpage\fi\fi}

%% ---------------------------------------------------------------------------
%% 8. 目录
%% ---------------------------------------------------------------------------
\titlecontents{chapter}[4.6em]
  {\addvspace{9pt plus 2pt}\sffamily\bfseries\color{eemain}}
  {\color{eeaccent}\contentslabel{4.6em}}
  {\hspace*{-4.6em}}
  {\hfill\contentspage}
\titlecontents{section}[4.6em]
  {\small\color{black!85}}
  {\contentslabel{2.6em}}
  {\hspace*{-2.6em}}
  {\color{eegray}\titlerule*[4pt]{.}\contentspage}
\titlecontents{subsection}[7.2em]
  {\footnotesize\color{black!75}}
  {\contentslabel{2.6em}}
  {\hspace*{-2.6em}}
  {\color{eegray}\titlerule*[4pt]{.}\contentspage}

%% ---------------------------------------------------------------------------
%% 9. 元数据与封面 / 扉页
%% ---------------------------------------------------------------------------
\newcommand\subtitle[1]{\def\ee@subtitle{#1}}
\newcommand\institute[1]{\def\ee@institute{#1}}
\newcommand\version[1]{\def\ee@version{#1}}
\newcommand\coverlabel[1]{\def\ee@coverlabel{#1}}
\def\ee@subtitle{}\def\ee@institute{}\def\ee@version{}
\def\ee@coverlabel{LINEAR ALGEBRA \ \textperiodcentered\ PROBLEMS \& SOLUTIONS}

% 封面：ElegantBook 式构图 —— 上部通栏图案区、中部主色标题带、下部作者信息、底部页脚条
\newcommand\makecover{%
  \begin{titlepage}
  \thispagestyle{empty}
  \pgfmathsetmacro{\ee@sc}{\paperwidth/176mm}%
  \begin{tikzpicture}[remember picture,overlay]
    \coordinate (sw) at (current page.south west);
    \coordinate (ne) at (current page.north east);
    % ---- 上部图案区（通栏） ----
    \fill[eemain!5] ($(sw)+(0,0.5\paperheight)$) rectangle (ne);
    \begin{scope}
      \clip ($(sw)+(0,0.5\paperheight)$) rectangle (ne);
      \begin{scope}[shift={($(sw)+(0.57\paperwidth,0.755\paperheight)$)},scale=0.9*\ee@sc]
        \draw[eemain,opacity=.18,line width=.4pt,dash pattern=on 2pt off 3pt] (0,0) circle (4.2);
        \begin{scope}[cm={1.25,0.42,0.42,0.78,(0,0)}]
          \draw[eemain,opacity=.13,line width=.35pt] (-30,-30) grid (30,30);
          \foreach \r/\o in {1.05/.30,2.1/.45,3.15/.65,4.2/1}{%
            \draw[eeaccent,opacity=\o,line width=\ifdim\r pt>4pt 1.2pt\else .5pt\fi] (0,0) circle (\r);}
          \draw[eemain,opacity=.65,line width=.5pt] (-5,0) -- (5,0);
          \draw[eemain,opacity=.65,line width=.5pt] (0,-5) -- (0,5);
          \fill[eeaccent] (0,0) circle (2.2pt);
        \end{scope}
        \foreach \i in {-4,...,4}{\foreach \j in {-4,...,4}{%
          \ifnum\numexpr\i*\i+\j*\j\relax<17
            \fill[eemain,opacity=.55] ({1.25*1.05*\i+0.42*1.05*\j},{0.42*1.05*\i+0.78*1.05*\j}) circle (1.3pt);
          \fi}}
      \end{scope}
    \end{scope}
    % 左上角小标签
    \node[anchor=north west,inner sep=0pt,text=eemain,align=left]
      at ($(sw)+(2.2cm,\paperheight-2.2cm)$)
      {\sffamily\bfseries\footnotesize\addfontfeature{LetterSpace=14}\ee@coverlabel};
    \fill[eeaccent] ($(sw)+(2.2cm,\paperheight-2.75cm)$) rectangle ++(2.2cm,-1.6pt);
    % ---- 中部标题带 ----
    \fill[eemain] ($(sw)+(0,0.31\paperheight)$) rectangle ($(sw)+(\paperwidth,0.5\paperheight)$);
    \fill[eeaccent] ($(sw)+(2.2cm,0.5\paperheight)$) rectangle ++(3cm,-0.2cm);
    \node[anchor=west,inner sep=0pt,text=white,align=left,text width=\paperwidth-4.4cm]
      at ($(sw)+(2.2cm,0.405\paperheight)$)
      {{\xeCJKsetup{CJKglue=\hskip .10em}\fontsize{38}{50}\selectfont\sffamily\bfseries\@title}\par
       \ifdefempty{\ee@subtitle}{}{\vspace{9pt}{\fontsize{15}{22}\selectfont\sffamily\color{white!82!eemain}\ee@subtitle}}};
    % ---- 下部作者信息 ----
    \node[anchor=north west,inner sep=0pt,text=eemain,align=left,text width=\paperwidth-4.4cm]
      at ($(sw)+(2.2cm,0.255\paperheight)$)
      {{\zihao{3}\sffamily\bfseries\@author}\par\vspace{7pt}%
       {\sffamily\color{eegray}\ifdefempty{\ee@institute}{}{\ee@institute\par\vspace{2pt}}%
        \ifdefempty{\ee@version}{}{\ee@version\quad}\@date}};
    % ---- 页脚条 ----
    \fill[eemain] (sw) rectangle ($(sw)+(\paperwidth,1.0cm)$);
    \fill[eeaccent] (sw) rectangle ($(sw)+(2.2cm,1.0cm)$);
    \node[anchor=west,inner sep=0pt,text=white!85!eemain]
      at ($(sw)+(3.0cm,0.5cm)$)
      {\sffamily\scriptsize\addfontfeature{LetterSpace=10}\ee@coverlabel};
  \end{tikzpicture}
  \end{titlepage}}

% 内页扉页
\renewcommand\maketitle{%
  \begin{titlepage}
    \thispagestyle{empty}
    \vspace*{0.17\textheight}
    {\raggedright
     {\sffamily\bfseries\small\color{eeaccent}\ee@coverlabel\par}\vspace{10pt}
     {\color{eemain}\rule{\linewidth}{.7pt}}\par\nointerlineskip\vspace{-1.45pt}
     {\color{eeaccent}\rule{2.8cm}{2.2pt}}\par\vspace{22pt}
     {\fontsize{36}{46}\selectfont\sffamily\bfseries\color{eemain}\@title\par}
     \ifdefempty{\ee@subtitle}{}{\vspace{10pt}{\zihao{3}\sffamily\color{eegray}\ee@subtitle\par}}}
    \vfill
    {\raggedleft
     {\zihao{3}\sffamily\bfseries\color{eemain}\@author\par}\vspace{6pt}
     {\sffamily\color{eegray}\ifdefempty{\ee@institute}{}{\ee@institute\par}%
      \ifdefempty{\ee@version}{}{\ee@version\quad}\@date\par}}
    \vspace*{2cm}
  \end{titlepage}}

%% ---------------------------------------------------------------------------
%% 10. 数学符号速记（线性代数常用）
%% ---------------------------------------------------------------------------
\newcommand\R{\mathbb{R}}
\newcommand\C{\mathbb{C}}
\newcommand\Q{\mathbb{Q}}
\newcommand\Z{\mathbb{Z}}
\newcommand\N{\mathbb{N}}
\newcommand\F{\mathbb{F}}
\newcommand\T{^{\mathsf{T}}}
\newcommand\Her{^{\mathsf{H}}}
\newcommand\vc[1]{\bm{#1}}
\newcommand\dd{\mathrm{d}}
\newcommand\ii{\mathrm{i}}
\newcommand\ee{\mathrm{e}}
\DeclareMathOperator{\rank}{rank}
\DeclareMathOperator{\tr}{tr}
\DeclareMathOperator{\diag}{diag}
\DeclareMathOperator{\adj}{adj}
\DeclareMathOperator{\Span}{span}
\DeclareMathOperator{\Ker}{Ker}
\DeclareMathOperator{\Img}{Im}
\DeclareMathOperator{\sgn}{sgn}
\DeclareMathOperator{\Char}{char}
\DeclarePairedDelimiter\abs{\lvert}{\rvert}
\DeclarePairedDelimiter\norm{\lVert}{\rVert}
\newcommand\inner[2]{\left\langle #1,#2\right\rangle}
\newcommand\mat[1]{\begin{pmatrix}#1\end{pmatrix}}
\newcommand\dmat[1]{\begin{vmatrix}#1\end{vmatrix}}
\renewcommand\qedsymbol{{\color{eeaccent}$\blacksquare$}}
% 结果框：琥珀色细框 + 浅底
\renewcommand\boxed[1]{\fcolorbox{eeaccent}{eeaccent!7}{\kern1.5pt$\displaystyle #1$\kern1.5pt}}
\renewcommand\proofname{\sffamily\bfseries\color{eeaccent}证明}

%% ---------------------------------------------------------------------------
%% 11. 例题盒、难度星级、解答、提示、注
%% ---------------------------------------------------------------------------
\newcounter{problem}
\renewcommand\theproblem{\arabic{problem}}

\newcommand\ee@starfull{\tikz[baseline=-0.5ex]\node[star,star points=5,star point ratio=2.3,
  minimum size=2.9mm,inner sep=0pt,fill=eeaccent,draw=eeaccent,line width=.2pt]{};}
\newcommand\ee@starempty{\tikz[baseline=-0.5ex]\node[star,star points=5,star point ratio=2.3,
  minimum size=2.9mm,inner sep=0pt,fill=white,draw=eeaccent!70,line width=.3pt]{};}
% \diffstars{3} → ★★★☆☆
\newcommand\diffstars[1]{%
  \foreach \ee@i in {1,2,3,4,5}{\ifnum\ee@i>#1 \ee@starempty\else\ee@starfull\fi\hspace{.12em}}}

\pgfkeys{/ee/.is family,/ee,
  title/.store in=\ee@ptitle, diff/.store in=\ee@diff,
  src/.store in=\ee@src, source/.store in=\ee@src}

\newcommand\ee@badge[1]{%
  \tikz[baseline=(ee@bt.base)]\node[fill=eemain,text=white,rounded corners=1.6pt,
    inner xsep=5.5pt,inner ysep=2.2pt,font=\sffamily\bfseries\small](ee@bt){#1};}
\newcommand\ee@probtitle{%
  \ee@badge{例\,\theproblem}%
  \ifdefempty{\ee@ptitle}{}{\hspace{.8em}{\ee@ptitle}}%
  \hfill
  \ifdefempty{\ee@src}{}{{\footnotesize\mdseries\color{eegray}\ee@src}\hspace{.9em}}%
  \ifdefempty{\ee@diff}{}{\diffstars{\ee@diff}}}

\newtcolorbox{ee@probbox}{
  enhanced jigsaw,breakable,
  colback=eemain!3,colframe=eemain,frame hidden,boxrule=0pt,
  borderline west={2.6pt}{0pt}{eemain},
  colbacktitle=eemain!10,coltitle=eemain,fonttitle=\sffamily\bfseries,
  title={\ee@probtitle},
  left=3.6mm,right=3.6mm,top=1.8mm,bottom=1.8mm,toptitle=1.1mm,bottomtitle=1.1mm,
  arc=0pt,sharp corners=all,
  before skip=1.3\baselineskip,after skip=.55\baselineskip,
  pad at break*=1mm}

\NewDocumentEnvironment{problem}{o}{%
  \def\ee@ptitle{}\def\ee@diff{}\def\ee@src{}%
  \IfValueT{#1}{\pgfkeys{/ee,#1}}%
  \refstepcounter{problem}%
  \begin{ee@probbox}}{\end{ee@probbox}}

% 解答 / 答案 —— nosolution 选项下被整体吞掉
\iftoggle{ee@solution}{%
  \newtcolorbox{solution}[1][解]{
    enhanced jigsaw,breakable,frame hidden,colback=white,boxrule=0pt,
    borderline west={.7pt}{0pt}{eemain!40},arc=0pt,
    left=4mm,right=1mm,top=.8mm,bottom=.8mm,
    before skip=.2\baselineskip,after skip=1.5\baselineskip,
    before upper={\noindent{\sffamily\bfseries\color{eeaccent}#1}\quad\ignorespaces},
    after upper={\nobreak\hspace*{1em}\null\hfill\qedsymbol}}
  \newtcolorbox{answer}[1][答案]{
    enhanced,frame hidden,colback=eeaccent!7,boxrule=0pt,arc=1mm,
    left=3mm,right=3mm,top=1mm,bottom=1mm,
    before skip=.2\baselineskip,after skip=1.5\baselineskip,
    before upper={{\sffamily\bfseries\color{eeaccent}#1：}\ignorespaces}}
}{%
  \NewEnviron{solution}[1][]{}
  \NewEnviron{answer}[1][]{}
}

\newtcolorbox{hint}[1][提示]{
  enhanced jigsaw,breakable,frame hidden,colback=eeaccent!8,boxrule=0pt,arc=1mm,
  left=3mm,right=3mm,top=1mm,bottom=1mm,
  before skip=.2\baselineskip,after skip=.9\baselineskip,
  before upper={{\sffamily\bfseries\color{eeaccent}#1\enspace}\ignorespaces}}
\newtcolorbox{remark}[1][注]{
  enhanced jigsaw,breakable,frame hidden,colback=white,boxrule=0pt,
  borderline west={1.2pt}{0pt}{eegray!55},arc=0pt,
  left=3.5mm,right=1mm,top=.6mm,bottom=.6mm,
  before skip=.5\baselineskip,after skip=.9\baselineskip,
  before upper={{\sffamily\bfseries\color{eegray}#1\enspace}\ignorespaces}}

%% ---------------------------------------------------------------------------
%% 12. 定义 / 定理 / 引理 / 命题 / 推论，知识要点
%% ---------------------------------------------------------------------------
\tcbset{eethm/.style={
  enhanced jigsaw,breakable,arc=1.2mm,boxrule=0pt,
  colback=#1!4,colframe=#1,colbacktitle=#1,coltitle=white,
  fonttitle=\sffamily\bfseries,
  left=3.2mm,right=3.2mm,top=1.6mm,bottom=1.8mm,toptitle=.9mm,bottomtitle=.9mm,
  before skip=.9\baselineskip,after skip=.9\baselineskip,
  separator sign none, description delimiters parenthesis,
  description font=\sffamily\bfseries}}
\newtcbtheorem[number within=chapter]{ee@thm}{定理}{eethm=eemain}{thm}
\newtcbtheorem[use counter from=ee@thm]{ee@lem}{引理}{eethm=eemain}{lem}
\newtcbtheorem[use counter from=ee@thm]{ee@prop}{命题}{eethm=eemain}{prop}
\newtcbtheorem[use counter from=ee@thm]{ee@cor}{推论}{eethm=eemain}{cor}
\newtcbtheorem[use counter from=ee@thm]{ee@defn}{定义}{eethm=eeaccent}{defn}
\newcommand\ee@mkthm[2]{%
  \NewDocumentEnvironment{#1}{o}{\begin{#2}{\IfValueT{##1}{##1}}{}}{\end{#2}}}
\ee@mkthm{theorem}{ee@thm}
\ee@mkthm{lemma}{ee@lem}
\ee@mkthm{proposition}{ee@prop}
\ee@mkthm{corollary}{ee@cor}
\ee@mkthm{definition}{ee@defn}

\newtcolorbox{keypoints}[1][知识要点]{
  enhanced jigsaw,breakable,colback=white,colframe=eemain!65,boxrule=.5pt,arc=1.4mm,
  title=#1,fonttitle=\sffamily\bfseries,coltitle=eemain,colbacktitle=eemain!9,
  left=3mm,right=3mm,top=1.6mm,bottom=1.6mm,toptitle=.8mm,bottomtitle=.8mm,
  before skip=.6\baselineskip,after skip=1\baselineskip}

% 章首引言：\chapterquote{正文}{出处}
\newcommand\chapterquote[2]{%
  \begin{flushright}\begin{minipage}{.8\linewidth}\raggedleft
    {\kaishu\small\color{eegray}#1}\par\vspace{2pt}{\kaishu\footnotesize\color{eegray}——\,#2}
  \end{minipage}\end{flushright}\vspace{.6\baselineskip}}

%% ---------------------------------------------------------------------------
%% 13. 全文水印：\watermark{文字}（留空则无水印）；平铺斜向淡灰，作用于每一页
%% ---------------------------------------------------------------------------
\newcommand\ee@wmtext{}
\newcommand\watermark[1]{\def\ee@wmtext{#1}}
\newcommand\ee@drawwm{%
  \put(0,-\paperheight){%
    \begin{tikzpicture}
      \useasboundingbox (0,0) rectangle (\paperwidth,\paperheight);
      \begin{scope}
        \clip (0,0) rectangle (\paperwidth,\paperheight);
        \foreach \ee@i in {0,...,5}{\foreach \ee@j in {0,...,9}{%
          \node[rotate=30,opacity=.10,text=eegray,inner sep=0pt,align=center]
            at ({\ee@i*6.4cm+mod(\ee@j,2)*3.2cm-1cm},{\ee@j*4.4cm}) {\zihao{4}\sffamily\bfseries\ee@wmtext};}}
      \end{scope}
    \end{tikzpicture}}}
\AtBeginDocument{\ifdefempty{\ee@wmtext}{}{\AddToHook{shipout/foreground}{\ee@drawwm}}}

% 参考文献标题
\renewcommand\bibname{参考文献}
\endinput
