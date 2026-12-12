% europasscv2025.cls
% An unofficial LaTeX class for the Europass CV (the designs of the 2025 web editor)
%
% Copyright 2025 Lorenzo Calisti
%
% This work may be distributed and/or modified under the conditions of
% the LaTeX Project Public License, either version 1.3 of this license
% or (at your option) any later version.
% The latest version of this license is in
%   https://www.latex-project.org/lppl.txt
% and version 1.3c or later is part of all distributions of LaTeX
% version 2008 or later.
%
% This work has the LPPL maintenance status `maintained'.
%
% The Current Maintainer of this work is Lorenzo Calisti.
%
% COMPATIBILITY:
%   This class works with pdfLaTeX, XeLaTeX, and LuaLaTeX.
%   The engine is auto-detected; no changes needed.

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{europasscv2025}[2026-12-12 v0.2 Europass CV class (designs of the 2025 web editor)]

% ============================================================
% EARLY PACKAGES (safe before LoadClass)
% ============================================================
\RequirePackage{iftex}
\RequirePackage{etoolbox}

% ============================================================
% CLASS OPTIONS
% ============================================================

% Debug mode
\newif\ifecv@debug\ecv@debugfalse
\DeclareOption{debug}{\ecv@debugtrue}

% Font: helvetica (default, or the free font with the same widths), opensans, carlito
\newcommand{\ecv@font}{helvetica}
\DeclareOption{font-helvetica}{\renewcommand{\ecv@font}{helvetica}}
\DeclareOption{font-opensans}{\renewcommand{\ecv@font}{opensans}}
\DeclareOption{font-carlito}{\renewcommand{\ecv@font}{carlito}}

% Europass logo: on the first page (default), on every page (logo-all) or not at all (nologo)
\newif\ifecv@nologo\ecv@nologofalse
\newif\ifecv@logoall\ecv@logoallfalse
\newif\ifecv@darkheader\ecv@darkheaderfalse% set by the dark colour schemes
\DeclareOption{nologo}{\ecv@nologotrue}
\DeclareOption{logo-all}{\ecv@logoalltrue}

% Page number on the footer
\newif\ifecv@nototpages\ecv@nototpagesfalse
\DeclareOption{nototpages}{\ecv@nototpagestrue}

% Language: the English name or the ISO 639-1 code of a language with labels in locale/
\newcommand{\ecv@lang}{english}% Default to english
\newcommand{\ecv@langcode}{en}
% Capitals by the rules of the language. The editor writes Greek capitals with neither tonos nor diaeresis, whatever
% the word (also a lone "ή" and "όι"), so the accents are taken off before the letters are capitalised.
\ExplSyntaxOn
\tl_new:N \l__ecv_upper_tl
\NewDocumentCommand{\ecv@upper}{m}{%
    \tl_set:Nx \l__ecv_upper_tl {\text_expand:n {#1}}%
    \str_if_eq:VnT \ecv@langcode {el} {%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03ac} {^^^^03b1}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03ad} {^^^^03b5}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03ae} {^^^^03b7}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03af} {^^^^03b9}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03cc} {^^^^03bf}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03cd} {^^^^03c5}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03ce} {^^^^03c9}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^0386} {^^^^03b1}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^0388} {^^^^03b5}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^0389} {^^^^03b7}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^038a} {^^^^03b9}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^038c} {^^^^03bf}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^038e} {^^^^03c5}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^038f} {^^^^03c9}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03ca} {^^^^03b9}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^0390} {^^^^03b9}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03cb} {^^^^03c5}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03b0} {^^^^03c5}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03aa} {^^^^03b9}%
        \tl_replace_all:Nnn \l__ecv_upper_tl {^^^^03ab} {^^^^03c5}%
    }%
    \exp_args:NVV \text_uppercase:nn \ecv@langcode \l__ecv_upper_tl
}
\ExplSyntaxOff
\newcommand{\ecv@declarelang}[2]{%
    \DeclareOption{#1}{\renewcommand{\ecv@lang}{#2}\renewcommand{\ecv@langcode}{#1}}%
    \DeclareOption{#2}{\renewcommand{\ecv@lang}{#2}\renewcommand{\ecv@langcode}{#1}}%
}
\ecv@declarelang{en}{english}
\ecv@declarelang{de}{german}
\ecv@declarelang{hu}{hungarian}
\ecv@declarelang{it}{italian}
\ecv@declarelang{ro}{romanian}
\ecv@declarelang{fr}{french}
\ecv@declarelang{es}{spanish}
\ecv@declarelang{pt}{portuguese}
\ecv@declarelang{nl}{dutch}
\ecv@declarelang{pl}{polish}
\ecv@declarelang{el}{greek}
\ecv@declarelang{bg}{bulgarian}
\ecv@declarelang{cs}{czech}
\ecv@declarelang{da}{danish}
\ecv@declarelang{et}{estonian}
\ecv@declarelang{fi}{finnish}
\ecv@declarelang{hr}{croatian}
\ecv@declarelang{ga}{irish}
\ecv@declarelang{is}{icelandic}
\ecv@declarelang{lv}{latvian}
\ecv@declarelang{lt}{lithuanian}
\ecv@declarelang{mt}{maltese}
\ecv@declarelang{no}{norwegian}
\ecv@declarelang{sk}{slovak}
\ecv@declarelang{sl}{slovenian}
\ecv@declarelang{sv}{swedish}

% Design of the web editor: design-1 (default), design-2 (side column), design-3 (framed page), design-4 (titles in the margin)
\newcommand{\ecv@design}{1}
\DeclareOption{design-1}{\renewcommand{\ecv@design}{1}}
\DeclareOption{design-2}{\renewcommand{\ecv@design}{2}}
\DeclareOption{design-3}{\renewcommand{\ecv@design}{3}}
\DeclareOption{design-4}{\renewcommand{\ecv@design}{4}}

% Size of the text: small, medium (default) or large, as in the web editor
\newcommand{\ecv@sizeindex}{2}% 1 small, 2 medium, 3 large
\newcommand{\ecv@scale}{1}
\DeclareOption{size-small}{\renewcommand{\ecv@scale}{0.9}\renewcommand{\ecv@sizeindex}{1}}
\DeclareOption{size-medium}{\renewcommand{\ecv@scale}{1}\renewcommand{\ecv@sizeindex}{2}}
\DeclareOption{size-large}{\renewcommand{\ecv@scale}{1.1}\renewcommand{\ecv@sizeindex}{3}}

% Color schemes
\newcommand{\ecv@colorscheme}{default}% Default color scheme
\DeclareOption{color-default}{\renewcommand{\ecv@colorscheme}{default}}
\DeclareOption{color-darkblue}{\renewcommand{\ecv@colorscheme}{darkblue}}
\DeclareOption{color-blue}{\renewcommand{\ecv@colorscheme}{blue}}
\DeclareOption{color-darkgreen}{\renewcommand{\ecv@colorscheme}{darkgreen}}
\DeclareOption{color-green}{\renewcommand{\ecv@colorscheme}{green}}
\DeclareOption{color-darkviolet}{\renewcommand{\ecv@colorscheme}{darkviolet}}
\DeclareOption{color-violet}{\renewcommand{\ecv@colorscheme}{violet}}

% Pass remaining options to the base class
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[a4paper]{article}

% ============================================================
% PACKAGES (loaded after LoadClass so dimensions are set)
% ============================================================
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\RequirePackage{tikz}
\RequirePackage{eso-pic}
\RequirePackage{fontawesome5}
\RequirePackage{ragged2e}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{booktabs}
\RequirePackage{colortbl}
\RequirePackage{longtable}
\RequirePackage[expansion=false]{microtype}
\RequirePackage{pgfkeys}
\RequirePackage[normalem]{ulem}
\RequirePackage{tcolorbox}
\RequirePackage{xparse}
\RequirePackage{enumitem}
\ifecv@debug \RequirePackage{showframe} \fi

% hyperref needs to be the last loaded package
\RequirePackage{hyperref}

\hypersetup{
  colorlinks=true,
  allcolors=ecv@color@link
}

% ============================================================
% FONT SETUP (Engine-aware)
% ============================================================
% The default is the free font with the same character widths as Helvetica
% (TeX Gyre Heros, Nimbus Sans, Liberation Sans, Arimo), then Helvetica itself, so that
% line and page breaks are the same on every machine (XeLaTeX and LuaLaTeX). Options:
%   font-helvetica (default), font-opensans (the web editor's font),
%   font-carlito (free, same widths as Calibri)
\ifPDFTeX
    \RequirePackage[T1]{fontenc}
    \RequirePackage[utf8]{inputenc}
    \ifdefstring{\ecv@font}{opensans}{%
        \RequirePackage[default]{opensans}%
    }{%
        \ifdefstring{\ecv@font}{carlito}{%
            \RequirePackage[sfdefault]{carlito}%
        }{%
            \RequirePackage{helvet}%
        }%
    }
    \renewcommand{\familydefault}{\sfdefault}
\else
    % XeLaTex and LuaLaTex
    \RequirePackage{fontspec}
    % Characters the font lacks (Chinese, Japanese, Korean) come from Noto Sans CJK when it is installed and the engine is LuaLaTeX.
    \newcommand{\ecv@fontoptions}{}
    \IfFontExistsTF{Noto Sans CJK JP}{%
        \@ifundefined{directlua}{}{%
            \directlua{luaotfload.add_fallback("ecvfallback", {"Noto Sans CJK JP:mode=node;script=*;"})}%
            \renewcommand{\ecv@fontoptions}{RawFeature={fallback=ecvfallback}}%
        }%
    }{}
    \newcommand{\ecv@setfont}[1]{\setmainfont[\ecv@fontoptions]{#1}\setsansfont[\ecv@fontoptions]{#1}}
    \newcommand{\ecv@tryfonts}[1]{%
        \@for\ecv@fontname:=#1\do{%
            \ifdefempty{\ecv@fontfound}{%
                \IfFontExistsTF{\ecv@fontname}{%
                    \edef\ecv@fontfound{\ecv@fontname}%
                    \expandafter\ecv@setfont\expandafter{\ecv@fontname}%
                }{}%
            }{}%
        }%
        \ifdefempty{\ecv@fontfound}{%
            \ClassWarning{europasscv2025}{None of the fonts (#1) is installed, using the default font}%
        }{}%
    }
    \newcommand{\ecv@fontfound}{}
    \ifdefstring{\ecv@font}{opensans}{\ecv@tryfonts{Open Sans,Noto Sans}}{%
        \ifdefstring{\ecv@font}{carlito}{\ecv@tryfonts{Carlito,Calibri}}{%
            \ecv@tryfonts{TeX Gyre Heros,Nimbus Sans,Liberation Sans,Arimo,Helvetica,Arial}%
        }%
    }
    \renewcommand{\familydefault}{\sfdefault}
\fi

% ============================================================
% LOAD LANGUAGE LABELS
% ============================================================
\InputIfFileExists{locale/ecv_\ecv@lang.def}{}{%
    \PackageWarning{europasscv2025}{Language file 'ecv_\ecv@lang.def' not found, falling back to english}%
    \input{locale/ecv_english.def}%
}

% ============================================================
% PAGE GEOMETRY
% ============================================================
% The web editor's PDF: A4, 10 mm side margins, text 10 pt, the page number 8 pt at the bottom right.
\newlength{\ecv@margin@top}
\newlength{\ecv@margin@bottom}
\newlength{\ecv@margin@left}
\newlength{\ecv@margin@right}

% design-1 (above); design-2 starts the text right of the side column, design-3 and 4 have their own margins
\ifcase\ecv@design\or
    \setlength{\ecv@margin@top}{14pt}\setlength{\ecv@margin@bottom}{16pt}\setlength{\ecv@margin@left}{10mm}\setlength{\ecv@margin@right}{5mm}
\or
    \setlength{\ecv@margin@top}{22pt}\setlength{\ecv@margin@bottom}{40pt}\setlength{\ecv@margin@left}{199.4pt}\setlength{\ecv@margin@right}{22pt}
\or
    \setlength{\ecv@margin@top}{28.4pt}\setlength{\ecv@margin@bottom}{28pt}\setlength{\ecv@margin@left}{26.1pt}\setlength{\ecv@margin@right}{32pt}
\or
    \setlength{\ecv@margin@top}{15pt}\setlength{\ecv@margin@bottom}{28pt}\setlength{\ecv@margin@left}{163.3pt}\setlength{\ecv@margin@right}{13.5pt}
\fi

\geometry{
  paper=a4paper,
  left=\ecv@margin@left,
  right=\ecv@margin@right,
  top=\ecv@margin@top,
  bottom=\ecv@margin@bottom,
  headheight=0pt,
  headsep=0pt,
  footskip=\dimexpr 60pt-\ecv@margin@bottom\relax
}
\setlength{\topskip}{10pt}
% With the logo on every page, the text of the pages after the first starts 34.1 pt lower.
\AddToHook{shipout/after}{\ifecv@logoall\global\topskip=44.1pt\relax\fi}

% ============================================================
% LOAD COLORS SCHEMES
% ============================================================
\InputIfFileExists{colors/ecv_\ecv@colorscheme.def}{}{%
    \PackageWarning{europasscv2025}{Color file 'ecv_\ecv@colorscheme.def' not found, falling back to default}%
    \input{colors/ecv_default.def}%
}
\definecolor{ecv@color@dot}{HTML}{8A8A8A}
\definecolor{ecv@color@date}{HTML}{575757}
\definecolor{ecv@color@sep}{HTML}{8A8A8A}
\definecolor{ecv@color@black}{HTML}{000000}

% Setter for all colors
\newcommand{\ecvheadrulecolor}[1]{\definecolor{ecv@color@headrule}{HTML}{#1}}
\newcommand{\ecvrulecolor}[1]{\definecolor{ecv@color@rule}{HTML}{#1}}
\newcommand{\ecvmarkercolor}[1]{\definecolor{ecv@color@marker}{HTML}{#1}}
\newcommand{\ecvrowtintcolor}[1]{\definecolor{ecv@color@rowtint}{HTML}{#1}}
\newcommand{\ecvworkcolor}[1]{\definecolor{ecv@color@work}{HTML}{#1}}
\newcommand{\ecvaccentcolor}[1]{\definecolor{ecv@color@accent}{HTML}{#1}}
\newcommand{\ecvtextcolor}[1]{\definecolor{ecv@color@text}{HTML}{#1}}
% the photo has a ring only when a colour is given for it
\newif\ifecv@photoborder\ecv@photoborderfalse
\newcommand{\ecvbordercolor}[1]{\definecolor{ecv@color@border}{HTML}{#1}\ecv@photobordertrue}
\newcommand{\ecvtitlecolor}[1]{\definecolor{ecv@color@title}{HTML}{#1}}
\newcommand{\ecvinfocolor}[1]{\definecolor{ecv@color@info}{HTML}{#1}}
\newcommand{\ecvinfolinkcolor}[1]{\definecolor{ecv@color@infolink}{HTML}{#1}}
\newcommand{\ecvsectioncolor}[1]{\definecolor{ecv@color@section}{HTML}{#1}}
\newcommand{\ecvhighlightcolor}[1]{\definecolor{ecv@color@highlight}{HTML}{#1}}
\newcommand{\ecvlinkcolor}[1]{\definecolor{ecv@color@link}{HTML}{#1}}
\newcommand{\ecvtableitemcolor}[1]{\definecolor{ecv@color@tableitem}{HTML}{#1}}
\newcommand{\ecvtablesepcolor}[1]{\definecolor{ecv@color@tablesep}{HTML}{#1}}

% ============================================================
% TEXT SIZES (scaled by the size-* option)
% ============================================================
% \ecv@fs{size}{leading} sets the size and leading of the medium design; the editor's small and large designs use
% these sizes (the name 14 and 18 pt, the titles 10 and 13, the text 9 and 11, the dates 8 and 10), the footer stays at 8 pt.
\newcommand{\ecv@pick}[3]{\ifcase\ecv@sizeindex\or#1\or#2\or#3\fi}
\newcommand{\ecv@mapsize}[1]{%
    \ifnum#1=16 \ecv@pick{14}{16}{18}\else
    \ifnum#1=11 \ecv@pick{10}{11}{13}\else
    \ifnum#1=10 \ecv@pick{9}{10}{11}\else
    \ifnum#1=9 \ecv@pick{8}{9}{10}\else
    \ifnum#1=8 8\else \fpeval{#1*\ecv@scale}\fi\fi\fi\fi\fi%
}
\newcommand{\ecv@fs}[2]{\edef\ecv@thesize{\ecv@mapsize{#1}}\fontsize{\ecv@thesize pt}{\fpeval{#2*\ecv@thesize/#1}pt}\selectfont}
\newcommand{\ecv@body}{\ecv@fs{10}{12}}
\newcommand{\ecv@small}{\ecv@fs{9}{11}}
\newcommand{\ecv@section}{\ecv@fs{11}{13}}
% The heavier weight of the headings: Open Sans ExtraBold when there is one, bold otherwise.
\newcommand{\ecv@heavy}{\bfseries}
\ifPDFTeX\else
    \IfFontExistsTF{Open Sans Extrabold}{%
        \newfontfamily\ecv@heavyfont{Open Sans Extrabold}%
        \renewcommand{\ecv@heavy}{\ecv@heavyfont}%
    }{}
\fi

% ============================================================
% PAGE STYLE (page number and, on request, the logo on every page)
% ============================================================
% The Europass logo: the PNG of the web editor when it is next to the document or in the TeX tree, else the class's own.
% The editor's logo sits 16.4 pt left of the margin; the PNG is cropped to that, the drawings are shifted.
\newcommand{\ecv@vlogo}[1]{\makebox[158.7pt][l]{\hspace*{-16.4pt}\includegraphics[width=158.7pt]{#1}}}
\newcommand{\ecv@logoplain}{%
    \IfFileExists{europass-logo-purple.png}{%
        \includegraphics[width=158.7pt,trim=261bp 410bp 262bp 402bp,clip]{europass-logo-purple.png}%
    }{%
        \IfFileExists{europass_logo.pdf}{\ecv@vlogo{europass_logo.pdf}}{}%
    }%
}
% On the dark headers the editor puts a white logo: the class's own white drawing when there is one.
\newcommand{\ecv@logo}{%
    \ifecv@darkheader
        \IfFileExists{europass_logo_white.pdf}{\ecv@vlogo{europass_logo_white.pdf}}{\ecv@logoplain}%
    \else\ecv@logoplain\fi
}
\fancypagestyle{ecv@footer}{%
    \fancyhf{}%
    \renewcommand{\headrulewidth}{0pt}%
    \renewcommand{\footrulewidth}{0pt}%
    \fancyfoot[C]{%
        \begin{tikzpicture}[remember picture,overlay]%
            \ifecv@nototpages\else%
                \node[anchor=base east,inner sep=0pt,text=ecv@color@dot] at ([xshift=-14.2pt,yshift=15.8pt]current page.south east)%
                    {\ecv@fs{8}{10}\thepage\,/\,\pageref*{LastPage}};%
            \fi%
            \ifecv@logoall%
                \ifnum\value{page}>1%
                    \node[anchor=north east,inner sep=0pt] at ([xshift=-14.17pt,yshift=-12.76pt]current page.north east){\ecv@logo};%
                \fi%
            \fi%
        \end{tikzpicture}%
    }%
}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\setlist{nosep}
\setlist[itemize]{leftmargin=\fpeval{36.8+2.3*(\ecv@sizeindex-2)}pt,itemindent=-6.5pt,beginpenalty=10000,labelsep=0pt,labelwidth=0pt,label={\textbullet\hspace{3.5pt}},topsep=0pt}
\setlist[enumerate]{leftmargin=\fpeval{36.8+2.3*(\ecv@sizeindex-2)}pt,itemindent=-8pt,beginpenalty=10000,labelsep=0pt,labelwidth=0pt,label={\arabic*.\hspace{3pt}},topsep=0pt}
\renewcommand{\normalcolor}{\color{ecv@color@text}}
% the editor sets one space after a full stop, lines left aligned and words whole
\AtBeginDocument{\pagestyle{ecv@footer}\normalcolor\ecv@body\frenchspacing\raggedright\hyphenpenalty=10000 \exhyphenpenalty=10000 }

% ============================================================
% HELPER FUNCTIONS
% ============================================================
% The separator between items: a grey bar that may break to a new line.
\newcommand{\ecv@sep}{%
    \allowbreak\hspace{5.5pt}{\color{ecv@color@sep}\textbar}\hspace{5.5pt}\allowbreak%
}

% An URL with underline, or a link with its own text
\newcommand{\ecv@url}[2][ecv@color@link]{%
    \begingroup%
        \hypersetup{allcolors=#1}%
        \href{#2}{\uline{#2}}%
    \endgroup%
}
% An address may break after a slash, a hyphen or a dot.
\ExplSyntaxOn
\NewDocumentCommand{\ecv@breakable}{m}{%
    \tl_set:Nn \l_tmpa_tl {#1}%
    \tl_replace_all:Nnn \l_tmpa_tl {/} {/\allowbreak{}}%
    \tl_replace_all:Nnn \l_tmpa_tl {-} {-\allowbreak{}}%
    \tl_use:N \l_tmpa_tl%
}
\ExplSyntaxOff
\newcommand{\ecvhref}[2]{%
    \begingroup\hypersetup{allcolors=ecv@color@link}\href{#1}{\uline{#2}}\endgroup%
}
\newcommand{\ecvunderline}[1]{\uline{#1}}
\newcommand{\ecvstrike}[1]{\sout{#1}}

% ============================================================
% LOAD LANGUAGE LABELS
% ============================================================
\InputIfFileExists{locale/ecv_\ecv@lang.def}{}{%
    \PackageWarning{europasscv2025}{Language file 'ecv_\ecv@lang.def' not found, falling back to english}%
    \input{locale/ecv_english.def}%
}
% \ecvlabel{key}: the label of a key in the language of the CV; the key itself when there is none.
\newcommand{\ecvlabel}[1]{\ifcsname ecv@label@#1\endcsname\csname ecv@label@#1\endcsname\else#1\fi}
% \ecvtitle{section}: the title of a section.
\newcommand{\ecvtitle}[1]{\ifcsname ecv@title@#1\endcsname\csname ecv@title@#1\endcsname\else#1\fi}
\newcommand{\ecvnace}[1]{\ifcsname ecv@nace@#1\endcsname\csname ecv@nace@#1\endcsname\else#1\fi}
% The names of countries (editor codes: it, uk, el...), nationalities and languages (editor codes: eng, fre...)
\newcommand{\ecvcountry}[1]{\ifcsname ecv@country@#1\endcsname\csname ecv@country@#1\endcsname\else#1\fi}
\newcommand{\ecvnationalityname}[1]{\ifcsname ecv@nationality@#1\endcsname\csname ecv@nationality@#1\endcsname\else#1\fi}
\newcommand{\ecvlanguagename}[1]{\ifcsname ecv@language@#1\endcsname\csname ecv@language@#1\endcsname\else#1\fi}
% The word for an ongoing period is capitalised in the date line of every kind of entry but work experience.
\newcommand{\ecv@currentcase}[1]{#1}
\newcommand{\ecvcurrent}{\ecv@currentcase{\ecvlabel{current}}}
\newcommand{\ecvlearning}[1]{\ecvlabel{learning-#1}}
\newcommand{\ecvlabelgender}[1]{\ecvlabel{gender-#1}}
% The level as the editor words it ("EQF level 6"); the label and the number when it has no word for it.
\newcommand{\ecveqf}[1]{\ifcsname ecv@eqf@#1\endcsname\csname ecv@eqf@#1\endcsname\else\ecvlabel{eqf}~#1\fi}

% ============================================================
% USER PHOTO
% ============================================================
\newlength{\ecv@photosize}
\setlength{\ecv@photosize}{3.5cm}

\newif\ifecv@photo\ecv@photofalse
\newcommand{\ecv@photo}{}
\newcommand{\ecvphoto}[1]{\ecv@phototrue\renewcommand{\ecv@photo}{#1}}

% ============================================================
% PERSONAL INFO: the header band
% ============================================================
% Every item is a bold label and its value, in the order of the calls.
\newcommand{\ecv@info@name}{}
\newcommand{\ecv@personalinfolist}{}
% A value that fits on a line is not broken; a longer one is.
\newsavebox{\ecv@nobreakbox}
\newcommand{\ecv@nobreak}[1]{%
    \sbox{\ecv@nobreakbox}{#1}%
    \ifdim\wd\ecv@nobreakbox>0.8\dimexpr\paperwidth-28.35pt\relax #1\else\usebox{\ecv@nobreakbox}\fi%
}
% \ecv@info@add{category}{icon}{label}{value}: the call order is the order of design 1; the other designs
% place the items by category (dob, gender, nationality, address, phone, email, website, social), so each is kept twice.
\newcommand{\ecv@infocategories}{dob,gender,nationality,address,phone,email,website,social}
\newcommand{\ecv@info@resetcategories}{\@for\ecv@cat:=\ecv@infocategories\do{\csgdef{ecv@cat@\ecv@cat}{}}}
\newcommand{\ecv@info@add}[4]{%
    \csxappto{ecv@cat@#1}{\unexpanded{#4}}%
    \ifdefempty{\ecv@personalinfolist}{%
        \gdef\ecv@personalinfolist{\textbf{\mbox{#2:}}\ \ecv@nobreak{#3}}%
    }{%
        \xappto\ecv@personalinfolist{\unexpanded{\ecv@sep\textbf{\mbox{#2:}}\ \ecv@nobreak{#3}}}%
    }%
}
% the raw items the designs print: \ecv@it@simple{icon}{label}{value}, \ecv@it@phone{kind}{type}{number},
% \ecv@it@address{type}{street}{postal code}{city}{country}; each design defines them
\newcommand{\ecv@lab}[1]{\ecvlabel{#1}}
\newcommand{\ecv@it@simple}[3]{}
\newcommand{\ecv@it@phone}[3]{}
\newcommand{\ecv@it@address}[5]{}
\newcommand{\ecvname}[1]{\renewcommand{\ecv@info@name}{#1}}
\newcommand{\ecvdateofbirth}[1]{\ecv@info@add{dob}{\ecvlabel{dob}}{#1}{\ecv@it@simple{}{\ecv@lab{dob}}{#1}}}
\newcommand{\ecvgender}[1]{\ecv@info@add{gender}{\ecvlabel{gender}}{#1}{\ecv@it@simple{}{\ecv@lab{gender}}{#1}}}
\newcommand{\ecvnationality}[1]{\ecv@info@add{nationality}{\ecvlabel{nationality}}{#1}{\ecv@it@simple{}{\ecv@lab{nationality}}{#1}}}
% \ecvaddress[joined text]{type}{street}{postal code}{city}{country}
\NewDocumentCommand{\ecvaddress}{o m m m m m}{%
    \ecv@info@add{address}{\ecvlabel{address}}{\IfNoValueTF{#1}{#3, #4 #5, #6}{#1}\ifblank{#2}{}{\ (#2)}}{\ecv@it@address{#2}{#3}{#4}{#5}{#6}}}
% \ecvphone[kind]{type}{number}: kind is mobile, home, work or other
\NewDocumentCommand{\ecvphone}{O{other} m m}{%
    \ecv@info@add{phone}{\ecvlabel{phone}}{#3\ifblank{#2}{}{\ (#2)}}{\ecv@it@phone{#1}{#2}{#3}}}
\newcommand{\ecv@emailtext}[1]{#1}
\newcommand{\ecvemail}[1]{\ecv@info@add{email}{\ecvlabel{email}}{\ecvhref{mailto:#1}{#1}}{\ecv@it@simple{mail}{\ecv@lab{email}}{\ecvhref{mailto:#1}{\ecv@emailtext{#1}}}}}
\newcommand{\ecvwebsite}[1]{\ecv@info@add{website}{\ecvlabel{personal-website}}{\ecvhref{#1}{\ecv@breakable{#1}}}{\ecv@it@simple{globe}{\ecv@lab{personal-website}}{\ecvhref{#1}{\ecv@breakable{#1}}}}}
\NewDocumentCommand{\ecvsocial}{O{} m m}{\ecv@info@add{social}{#2}{\ecvhref{#3}{\ecv@breakable{#3}}}{\ecv@it@simple{#1}{#2}{\ecvhref{#3}{\ecv@breakable{#3}}}}}
\newcommand{\ecvim}[2]{\ecv@info@add{social}{#1}{#2}{\ecv@it@simple{}{#1}{#2}}}

% The header moves down with the size: the name by 1.95 pt and the items by 3.4 pt for each step from medium.
% Without the logo the whole header is 32.6 pt higher.
\newcommand{\ecv@logoroom}{\ifecv@nologo 0\else 32.6\fi}
\newcommand{\ecv@namey}{\fpeval{62.5+1.95*(\ecv@sizeindex-2)-32.6+\ecv@logoroom}pt}
\newcommand{\ecv@ruley}{\fpeval{75.5+1.95*(\ecv@sizeindex-2)-32.6+\ecv@logoroom}pt}
\newcommand{\ecv@itemsy}{\fpeval{95.5+3.4*(\ecv@sizeindex-2)-32.6+\ecv@logoroom}pt}
\newsavebox{\ecv@headerbox}%
\newsavebox{\ecv@photobox}%
\newlength{\ecv@header@height}%
\newlength{\ecv@header@contentwidth}%

\newcommand{\ecv@header@content}{%
    \setlength{\ecv@header@contentwidth}{\dimexpr\paperwidth-28.35pt\relax}%
    \ifecv@photo\addtolength{\ecv@header@contentwidth}{-\ecv@photosize}\addtolength{\ecv@header@contentwidth}{-0.8cm}\fi%
    \savebox{\ecv@headerbox}{%
        \parbox[t]{\ecv@header@contentwidth}{\RaggedRight\ecv@fs{10}{22.3}\color{ecv@color@info}\colorlet{ecv@color@link}{ecv@color@infolink}\ecv@personalinfolist}%
    }%
    % the photo cut to a circle, made before the header: a picture inside the header's picture would be clipped wrongly
    \ifecv@photo\sbox{\ecv@photobox}{\begin{tikzpicture}\clip(0,0)circle(0.5\ecv@photosize);\node[inner sep=0pt] at(0,0){\includegraphics[width=\ecv@photosize,height=\ecv@photosize,keepaspectratio=false]{\ecv@photo}};\ifecv@photoborder\pgfresetboundingbox\useasboundingbox(0,0)circle(0.5\ecv@photosize);\draw[ecv@color@border,line width=1.5pt](0,0)circle(\dimexpr0.5\ecv@photosize-0.75pt\relax);\fi\end{tikzpicture}}\fi%
    % name baseline 62.5 pt, rule 75.5 pt, first line of items 95.5 pt, 24.5 pt below the last one
    \setlength{\ecv@header@height}{\dimexpr\ecv@itemsy+\dp\ecv@headerbox+24.5pt\relax}%
    % the photo stands under the rule, left of the items, and the header is at least as tall as it needs
    \def\ecv@itemsx{14.17pt}%
    \ifecv@photo
        \def\ecv@itemsx{\dimexpr14.17pt+\ecv@photosize+0.8cm\relax}%
        \ifdim\ecv@header@height<\dimexpr\ecv@ruley+\ecv@photosize+29pt\relax
            \setlength{\ecv@header@height}{\dimexpr\ecv@ruley+\ecv@photosize+29pt\relax}%
        \fi
    \fi
    \noindent\vspace*{\dimexpr\ecv@header@height-\ecv@margin@top-\topskip-2.4pt\relax}%
    \begin{tikzpicture}[remember picture, overlay, baseline=0pt]%
        \useasboundingbox (0,0);%
        \fill[ecv@color@accent]([yshift=-\ecv@header@height]current page.north west)rectangle(current page.north east);%
        \ifecv@nologo\else\node[anchor=north east,inner sep=0pt] at ([xshift=-14.17pt,yshift=-12.76pt]current page.north east){\ecv@logo};\fi%
        \node[anchor=base west,inner sep=0pt] at ([xshift=14.17pt,yshift=-\ecv@namey]current page.north west)%
            {\color{ecv@color@title}\ecv@fs{16}{20}\ecv@heavy\ecv@info@name};%
        \draw[ecv@color@headrule,line width=1.5pt]([xshift=14.17pt,yshift=-\ecv@ruley]current page.north west)--([xshift=-14.17pt,yshift=-\ecv@ruley]current page.north east);%
        \ifecv@photo\node[anchor=north west,inner sep=0pt]at([xshift=14.17pt,yshift=-\ecv@ruley-14.5pt]current page.north west){\usebox{\ecv@photobox}};\fi%
        \node[anchor=north west,inner sep=0pt] at ([xshift=\ecv@itemsx,yshift=-\ecv@itemsy+\ecv@mapsize{10}pt*0.8]current page.north west)%
            {\usebox{\ecv@headerbox}};%
    \end{tikzpicture}%
    \par\nopagebreak\global\ecv@firstsectiontrue%
}
\newif\ifecv@firstsection
\newif\ifecv@firstentry\ecv@firstentrytrue
\newif\ifecv@enddetails
% the space before an entry: #1 for the first of a section, #2 for the others
\newcommand{\ecv@entrygap}[2]{\par\ifecv@firstentry\nopagebreak\vspace{#1}\global\ecv@firstentryfalse\else\vspace{#2}\fi\noindent}
\newenvironment{ecvinfo}{%
    \renewcommand{\ecv@info@name}{}%
    \gdef\ecv@personalinfolist{}\ecv@info@resetcategories%
}{%
    \ecv@header@content%
}

% ============================================================
% SECTIONS
% ============================================================
% \ecvsection{title}: the title in capitals, a dot in the margin and a rule below. The starred form
% capitalises the way a script does, keeping the accents of Greek (the editor does so for "About me").
% A heading is not left alone at the foot of a page: the editor moves it when the first line after it does not fit.
% The penalty lets TeX make a page break that is already due, before the room left on the page is measured.
\newcommand{\ecv@needspace}[1]{\par\penalty0 \ifdim\pagetotal>0pt\ifdim\dimexpr\pagegoal-\pagetotal\relax<#1\relax\ifdim\dimexpr\pagegoal-\pagetotal\relax>0pt\newpage\fi\fi\fi}
\NewDocumentCommand{\ecvsection}{sm}{%
    \ecv@needspace{44pt}\par\ifecv@firstsection\global\ecv@firstsectionfalse\else\vspace{5.7pt}\fi\global\ecv@firstentrytrue%
    \noindent\makebox[0pt][r]{\tikz[baseline]{\fill[ecv@color@marker](0,0.28em)circle(2.8pt);}\hspace{12pt}}%
    {\color{ecv@color@section}\ecv@section\ecv@heavy\rule{0pt}{\fontcharht\font`H}\smash{\IfBooleanTF{#1}{\MakeUppercase{#2}}{\ecv@upper{#2}}}}\par\nopagebreak\vspace{-7pt}%
    \noindent{\color{ecv@color@rule}\rule{\linewidth}{1pt}}\par\nopagebreak\vspace{7.7pt}%
    \normalcolor\ecv@body\ignorespaces%
}
\newcommand{\ecvparagraph}[1]{\noindent#1\par\vspace{4pt}}

% ============================================================
% ENTRIES
% ============================================================
% \ecvdetail{label key}{value}: "Label: value" items of an entry, in 9 pt, with a separator between them.
\newcommand{\ecv@details}{}
\newcommand{\ecv@detaillabel}[1]{\textbf{#1}}
% \ecvdetail{key}{value}: a bold label, a colon and the value; the starred form has no colon (education and referees).
% The label of a detail in the designs 3 and 4 may differ from design 1: ecv@label@<key>@alt
\newcommand{\ecv@detailcolon}{:}
\newcommand{\ecv@dlabel}[1]{\ifnum\ecv@design>2 \ifcsname ecv@label@#1@alt\endcsname\csname ecv@label@#1@alt\endcsname\else\ecvlabel{#1}\fi\else\ecvlabel{#1}\fi}
% The editor lays the items out as boxes that wrap as a whole: an item that does not fit at the end of the line goes
% to the next one, unless it is wider than a line itself.
\newsavebox{\ecv@itembox}
\newcommand{\ecv@keep}[1]{\sbox\ecv@itembox{#1}\ifdim\wd\ecv@itembox>\linewidth #1\else\usebox\ecv@itembox\fi}
\NewDocumentCommand{\ecvdetail}{s m m}{%
    \IfBooleanTF{#1}{\def\ecv@colon{}}{\def\ecv@colon{\ecv@detailcolon}}%
    \csedef{ecv@dt@#2}{\unexpanded{\ecv@detaillabel{\ecv@dlabel{#2}\ecv@colon}~#3}}%
    \ifdefempty{\ecv@details}{%
        \xdef\ecv@details{\unexpanded{\ecv@keep{\ecv@detaillabel{\ecv@dlabel{#2}\ecv@colon}~#3}}}%
    }{%
        \xappto\ecv@details{\unexpanded{\ecv@sep\ecv@keep{\ecv@detaillabel{\ecv@dlabel{#2}\ecv@colon}~#3}}}%
    }%
}
% the address of a referee is a link
\NewCommandCopy\ecv@detail\ecvdetail
\RenewDocumentCommand{\ecvdetail}{s m m}{%
    \ifstrequal{#2}{referee-email}{\IfBooleanTF{#1}{\ecv@detail*}{\ecv@detail}{#2}{\ecvhref{mailto:#3}{#3}}}{\IfBooleanTF{#1}{\ecv@detail*}{\ecv@detail}{#2}{#3}}%
}
\pgfkeys{
    /ecv/entry/.is family,
    /ecv/entry/.cd,
    title/.store in=\ecv@entry@title,
    titlelink/.store in=\ecv@entry@titlelink,
    organization/.store in=\ecv@entry@org,
    date/.store in=\ecv@entry@date,
    location/.store in=\ecv@entry@location,
    description/.store in=\ecv@entry@desc,
    details/.store in=\ecv@entry@details,
    note/.store in=\ecv@entry@note,
    plain/.store in=\ecv@entry@plain,
    person/.store in=\ecv@entry@person,
    role/.store in=\ecv@entry@role,
    block/.store in=\ecv@entry@block,
    city/.store in=\ecv@entry@city,
    country/.store in=\ecv@entry@country,
    link/.store in=\ecv@entry@link
}
\newcommand{\ecv@entry@reset}{%
    \pgfkeys{/ecv/entry/.cd,title={},titlelink={},organization={},date={},location={},description={},details={},note={},plain={},person={},role={},block={},city={},country={},link={}}%
}
% the details line, the description and the link of an entry. The editor wraps the items as boxes, left aligned, in rows 20.3 pt apart,
% so the paragraph is ragged and its first row is put higher by the difference of the two row distances, which keeps the place of a single row.
\newcommand{\ecv@desccolor}{\color{ecv@color@text}}
\newcommand{\ecv@detailsgap}{5.1pt}
\newcommand{\ecv@detailsrule}{}
\newcommand{\ecv@descgap}{11.6pt}
\newcommand{\ecv@nodetailsgap}{6.3pt}
% the parts of an entry after its title: details, description and link, in the order the editor uses
% the short rule of a job without details, drawn without moving what follows; its top is 14.6 pt under a title that
% has a place, 8.6 pt under one without
\newcommand{\ecv@barerule}{\par\nobreak\dimen@=\prevdepth\nointerlineskip
    \vbox to 0pt{\kern\dimexpr\ifdefempty{\ecv@entry@location}{8.6pt}{14.6pt}-\dimen@\relax\hbox{\color{ecv@color@rule}\vrule width 289pt height 0.4pt depth 0pt}\vss}%
    \prevdepth=\dimen@}
% a description that starts with a list needs no line of its own before it
\newif\ifecv@listfirst
\long\def\ecv@firsttoken#1#2\@nil{\ifx#1\begin\ecv@listfirsttrue\fi}
\newcommand{\ecv@checklist}{\ecv@listfirstfalse\ifdefempty{\ecv@entry@desc}{}{\expandafter\ecv@firsttoken\ecv@entry@desc\relax\@nil}}
\newcommand{\ecv@entry@showdetails}{%
    \gdef\ecv@details{}\ecv@entry@details%
    \ifdefempty{\ecv@details}{\ifdefempty{\ecv@detailsrule}{}{\ecv@barerule}}{\par\vspace{\dimexpr\ecv@detailsgap+\baselineskip-20.3pt\relax}\noindent\ecv@detailsrule{\rightskip=0pt plus 1fil\relax\ecv@small\baselineskip=20.3pt\relax\ecv@details\par}\nopagebreak}%
}
\newcommand{\ecv@entry@showdesc}{%
    \ifdefempty{\ecv@entry@desc}{}{\par\vspace{0.3pt}\ifdefempty{\ecv@entry@details}{\vspace{\ecv@nodetailsgap}}{}\noindent{\ecv@body\ecv@desccolor\ecv@entry@desc}\par\vspace{\ecv@descgap}}%
}
\newcommand{\ecv@entry@showedudesc}{%
    \ifdefempty{\ecv@entry@desc}{}{\par\vspace{2pt}\noindent{\ecv@body\ecv@desccolor\ecv@entry@desc}\par\ifdefempty{\ecv@entry@details}{\vspace{2.2pt}}{\vspace{9.3pt}}}%
}
\newcommand{\ecv@entry@shownote}{%
    \gdef\ecv@details{}\ecv@entry@note%
    \ifdefempty{\ecv@details}{}{\par\vspace{14.9pt}\noindent{\ecv@body\ecv@details}\par}%
}
\newcommand{\ecv@entry@showlink}{%
    \ifdefempty{\ecv@entry@link}{}{\par\vspace{7.9pt}\noindent{\ecv@small\textbf{\ecvlabel{link}}~\ecv@entry@link}\par\vspace{3.4pt}}%
}
% Greek texts the editor sets in capitals where other languages keep them as typed: the word for an ongoing period
% in a work entry and the institution of an education entry.
\newcommand{\ecv@greekupper}[1]{\ifdefstring{\ecv@langcode}{el}{\ecv@upper{#1}}{#1}}
% Work experience (no star) and education (star): the title in capitals, the rest after it.
\NewDocumentCommand{\ecventry}{s +m}{%
    \ecv@entry@reset\pgfkeys{/ecv/entry/.cd,#2}%
    \begingroup\IfBooleanF{#1}{\color{ecv@color@work}\renewcommand{\ecv@desccolor}{\color{ecv@color@work}}}%
    \IfBooleanTF{#1}{\renewcommand{\ecv@currentcase}[1]{\ecv@upper{##1}}}{\renewcommand{\ecv@currentcase}[1]{\ecv@greekupper{##1}}}%
    \IfBooleanTF{#1}{\ecv@entrygap{0pt}{4pt}\renewcommand{\ecv@detailsgap}{0.2pt}\renewcommand{\ecv@detailsrule}{}}{\ecv@entrygap{1.8pt}{6.5pt}\renewcommand{\ecv@detailsgap}{5.1pt}\renewcommand{\ecv@detailsrule}{\rlap{\raisebox{-8.6pt}{\color{ecv@color@rule}\rule{289pt}{0.4pt}}}}}%
    \IfBooleanTF{#1}{%
        \ifdefempty{\ecv@entry@date}{}{{\ecv@small\color{ecv@color@date}\ecv@entry@date\ifdefempty{\ecv@entry@location}{}{\ \ecv@entry@location}}\par\nopagebreak\vspace{0.9pt}}%
        {\color{ecv@color@highlight}\ecv@section\textbf{\ecv@upper{\ecv@entry@title}}\ifdefempty{\ecv@entry@org}{}{\ \ecv@greekupper{\ecv@entry@org}}}\par%
        \nopagebreak\vspace{-5.2pt}\noindent{\color{ecv@color@rule}\rule{\linewidth}{1.5pt}}\par\nopagebreak\vspace{7.2pt}%
    }{%
        {\color{ecv@color@work}\textbf{\ecv@upper{\ecv@entry@title}\ifdefempty{\ecv@entry@org}{}{\ --\ \ecv@upper{\ecv@entry@org}}}%
        {\ecv@small\ifdefempty{\ecv@entry@date}{}{\ --\ \ecv@entry@date}\ifdefempty{\ecv@entry@location}{}{\ --\ \MakeUppercase{\ecv@entry@location}}}}\par\nopagebreak%
    }%
    \IfBooleanTF{#1}{\ecv@entry@showedudesc\ecv@entry@showdetails}{\ecv@entry@showdetails\ecv@entry@showdesc}\ecv@entry@showlink\IfBooleanF{#1}{\ifdefempty{\ecv@entry@desc}{\ifdefempty{\ecv@entry@link}{\par\vspace{\ifdefempty{\ecv@entry@details}{24.1pt}{13pt}}}{}}{}}\IfBooleanT{#1}{\par\vspace{6.2pt}\ifdefempty{\ecv@entry@details}{\ifdefempty{\ecv@entry@desc}{\ifdefempty{\ecv@entry@link}{\vspace{-8.1pt}}{}}{}}{}}%
    \endgroup%
}
% Every other kind of entry: the date and place above, the title below, then the description and the details.
\NewDocumentCommand{\ecvitem}{+m}{%
    \renewcommand{\ecv@currentcase}[1]{\ecv@upper{##1}}%
    \ecv@entry@reset\pgfkeys{/ecv/entry/.cd,#1}%
    \par\ifecv@firstentry\else\ecv@needspace{30pt}\fi% the first entry keeps with its heading
    % the next entry stands closer after one that ends with its details
    \ifecv@firstentry\else\ifecv@enddetails\vspace{-6.1pt}\fi\fi
    \ifdefempty{\ecv@entry@date}{\ifdefempty{\ecv@entry@location}{\ecv@entrygap{0pt}{6.6pt}}{\ecv@entrygap{0pt}{11.2pt}}}{\ecv@entrygap{0pt}{11.2pt}}%
    \ifdefempty{\ecv@entry@date}{\ifdefempty{\ecv@entry@location}{}{{\ecv@small\color{ecv@color@date}\ecv@entry@location}\par}}{{\ecv@small\color{ecv@color@date}\ecv@entry@date\ifdefempty{\ecv@entry@location}{}{\ \ecv@entry@location}}\par\nobreak\vskip0.7pt\relax}%
    \ifdefempty{\ecv@entry@person}{%
        {\ecv@section\bfseries\ifdefempty{\ecv@entry@titlelink}{\color{ecv@color@highlight}\ecv@entry@title\ifdefempty{\ecv@entry@org}{}{\ --\ \ecv@entry@org}}{\ecvhref{\ecv@entry@titlelink}{\ecv@entry@title}}}\par%
        \nopagebreak\vspace{-5.4pt}\noindent{\color{ecv@color@rule}\rule{\linewidth}{1.5pt}}\par\nopagebreak\vspace{8.1pt}%
    }{%
        {\ecv@body\color{ecv@color@highlight}\textbf{\ecv@entry@person}\ifdefempty{\ecv@entry@role}{}{\ \ecv@entry@role}}\par%
        \nopagebreak\vspace{-5.6pt}\noindent{\color{ecv@color@rule}\rule{\linewidth}{1pt}}\par\nopagebreak\vspace{7.4pt}%
    }%
    \renewcommand{\ecv@nodetailsgap}{0pt}\renewcommand{\ecv@descgap}{0pt}\renewcommand{\ecv@detailsgap}{9.8pt}\renewcommand{\ecv@detailsrule}{}%
    \ecv@checklist\ifecv@listfirst
        \par{\ecv@body\ecv@desccolor\ecv@entry@desc\par}%
    \else\ecv@entry@showdesc\fi
    \ecv@entry@showdetails\ecv@entry@shownote\ecv@entry@showlink\par\vspace{3.7pt}%
    \global\ecv@enddetailsfalse\ifdefempty{\ecv@entry@details}{}{\ifdefempty{\ecv@entry@note}{\ifdefempty{\ecv@entry@link}{\ifdefempty{\ecv@entry@person}{\global\ecv@enddetailstrue}{}}{}}{}}%
    \ifdefempty{\ecv@entry@person}{}{\ifdefempty{\ecv@entry@details}{}{\vspace{10.2pt}}}%
    \ifdefempty{\ecv@entry@desc}{\ifdefempty{\ecv@entry@details}{\ifdefempty{\ecv@entry@note}{\ifdefempty{\ecv@entry@link}{\vspace{-9.7pt}}{}}{}}{}}{}%
    \renewcommand{\ecv@descgap}{11.6pt}%
}

% ============================================================
% LANGUAGE SKILLS TABLE
% ============================================================
\newcommand{\ecv@mtlist}{}
\newcommand{\ecv@langrows}{}
\newif\ifecv@cefrlevels\ecv@cefrlevelsfalse
\newcommand{\ecvcefrlevels}{\ecv@cefrlevelstrue}

\newcommand{\ecvmothertongue}[1]{%
    \ifdefempty{\ecv@mtlist}{%
        \renewcommand{\ecv@mtlist}{\ecv@upper{#1}}%
    }{%
        \gappto{\ecv@mtlist}{\ecv@sep\ecv@upper{#1}}%
    }%
}

\newcount\ecv@langrow
\newcommand{\ecv@languagerow}[6]{%
    \hspace{5.7pt}\textcolor{ecv@color@tableitem}{\ecv@heavy\ecv@upper{#1}} &%
    \textcolor{ecv@color@tableitem}{#2} &%
    \textcolor{ecv@color@tableitem}{#3} &%
    \textcolor{ecv@color@tableitem}{#4} &%
    \textcolor{ecv@color@tableitem}{#5} &%
    \textcolor{ecv@color@tableitem}{#6} \\\hline%
}

\newcommand{\ecvlanguage}[6]{%
    \global\advance\ecv@langrow by 1\relax%
    \ifodd\ecv@langrow\gappto{\ecv@langrows}{\rowcolor{ecv@color@rowtint}}\fi%
    \gappto{\ecv@langrows}{\ecv@languagerow{#1}{#2}{#3}{#4}{#5}{#6}}%
}

% The editor centres a skill's heading of one line beside those of two lines: each is lowered by half the difference,
% the row keeping its height; with two lines the headings stand a little higher.
\newsavebox{\ecv@headmeasure}
\newlength{\ecv@headwidth}
\newlength{\ecv@headmax}
% \ecv@headbox{key}{strut}: the heading in a box as wide as its column
\newcommand{\ecv@headbox}[2]{\sbox\ecv@headmeasure{\parbox[t]{\ecv@headwidth}{\centering\ecv@body\ecvlabel{#1}#2}}}
\newcommand{\ecv@headheight}{\dimexpr\ht\ecv@headmeasure+\dp\ecv@headmeasure\relax}
\newcommand{\ecv@measureheads}{%
    \setlength{\ecv@headwidth}{\dimexpr(\linewidth-10pt)/6\relax}\setlength{\ecv@headmax}{0pt}%
    \@for\ecv@head:=listening,reading,spokenproduction,spokeninteraction\do{%
        \ecv@headbox{\ecv@head}{}%
        \ifdim\ecv@headheight>\ecv@headmax \setlength{\ecv@headmax}{\ecv@headheight}\fi
    }%
    \sbox\ecv@headmeasure{\parbox[t]{\ecv@headwidth}{\ecv@body x}}\def\ecv@headlift{0pt}% one line
    \ifdim\ecv@headmax>\dimexpr\ecv@headheight+8pt\relax\def\ecv@headlift{2.3pt}\fi
}
% The shifted heading keeps the height and depth it has in its place, so that the row stays as it is.
\newcommand{\ecv@headcell}[1]{%
    \ecv@headbox{#1}{}\edef\ecv@headshift{\the\dimexpr(\ecv@headheight-\ecv@headmax)/2+\ecv@headlift\relax}%
    \ecv@headbox{#1}{\@finalstrut\@arstrutbox}%
    \raisebox{\ecv@headshift}[\ht\ecv@headmeasure][\dp\ecv@headmeasure]{\usebox\ecv@headmeasure}}
\newenvironment{ecvlanguages}{%
    \renewcommand{\ecv@mtlist}{}%
    \renewcommand{\ecv@langrows}{}%
    \ecv@cefrlevelsfalse\global\ecv@langrow=0\relax%
}{%
    \ifdefempty{\ecv@mtlist}{}{%
        \par\vspace{3pt}\noindent\color{ecv@color@black}\ecvlabel{mothertongue}:\ \ {\ecv@heavy\ecv@mtlist}\par%
        \ifdefempty{\ecv@langrows}{\vspace{7pt}}{}%
    }%
    \ifdefempty{\ecv@langrows}{}{%
        \par\vspace{\ifdefempty{\ecv@mtlist}{1.1pt}{6.9pt}}\noindent\color{ecv@color@black}\hspace{1pt}\ecvlabel{otherlanguages}:\par\vspace{6.4pt}%
        \ecv@measureheads
        \arrayrulecolor{ecv@color@tablesep}\renewcommand{\arraystretch}{2.0}\setlength{\tabcolsep}{1pt}%

        \noindent\begin{tabularx}{\linewidth}{@{}>{\raggedright\arraybackslash}X*{5}{>{\centering\arraybackslash}X}@{}}%
            & \multicolumn{2}{c}{\textbf{\ecv@upper{\ecvlabel{understanding}}}} & \multicolumn{2}{c}{\textbf{\ecv@upper{\ecvlabel{speaking}}}} & \textbf{\ecv@upper{\ecvlabel{writing}}} \\[-9pt]
            \arrayrulecolor{ecv@color@tablesep!30}%
            & \ecv@headcell{listening} & \ecv@headcell{reading} & \ecv@headcell{spokenproduction} & \ecv@headcell{spokeninteraction} & \\[-7.5pt]\hline%
            \ecv@langrows%
        \end{tabularx}\par%
    }%
    \ifecv@cefrlevels\ifnum\ecv@langrow>0\par\vspace{6.6pt}\noindent{\ecv@small\itshape\color{ecv@color@sep}\ecvlabel{cefrlevels}}\par\vspace{3.7pt}\fi\fi%
}

% ============================================================
% SKILLS
% ============================================================
\newcommand{\ecv@skillstitle}{}
\newcommand{\ecv@skillslist}{}

\newcommand{\ecvskill}[1]{%
    \ifdefempty{\ecv@skillslist}{%
        \renewcommand{\ecv@skillslist}{#1}%
    }{%
        \gappto{\ecv@skillslist}{\ecv@sep#1}%
    }%
}

\newenvironment{ecvskills}[1][]{%
    \renewcommand{\ecv@skillslist}{}%
    \renewcommand{\ecv@skillstitle}{#1}%
    }{%
    \ifdefempty{\ecv@skillstitle}{\ecv@entrygap{0pt}{5.7pt}}{\ecv@entrygap{0pt}{5.7pt}{\color{ecv@color@highlight}\textbf{\ecv@skillstitle}}\par\vspace{9.7pt}\noindent}%
    {\color{ecv@color@black}\ecv@skillslist}%
    \par\vspace{4pt}%
}

% ============================================================
% DRIVING LICENCES
% ============================================================
\newcommand{\ecv@licenceslist}{}

% One line for each category, as the web editor sets them.
\newcommand{\ecvdrivinglicence}[1]{%
    \par\noindent{\color{ecv@color@black}\textbf{\ecvlabel{drivinglicence}:}~#1}\par\vspace{5pt}%
}

\newenvironment{ecvdrivinglicences}[1][]{%
    \gdef\ecv@licenceslist{}%
}{%
    \vspace{-1pt}%
}

% ============================================================
% THE OTHER DESIGNS
% ============================================================
% designs/ecv_design<N>.def redefines the header, the sections, the entries and the tables of design N.
\AtEndOfClass{%
    \ifnum\ecv@design>1
        \ifdefined\directlua\else\ClassError{europasscv2025}{Designs 2 to 4 need LuaLaTeX}{Compile the document with lualatex; only design 1 also works with other engines.}\fi
        \InputIfFileExists{designs/ecv_design\ecv@design.def}{}{\ClassError{europasscv2025}{designs/ecv_design\ecv@design.def not found}{}}%
    \fi
}
