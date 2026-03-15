% Author: Ever Coarite
% Edited: 15/03/2026

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{my_cv}[2026/03/15 ATS resume class]

\LoadClass[11pt]{article}

\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[scaled=0.95]{helvet}
\renewcommand{\familydefault}{\sfdefault}
\RequirePackage[margin=0.78in, top=0.72in, bottom=0.78in]{geometry}
\RequirePackage{titlesec}
\RequirePackage{enumitem}
\RequirePackage{hyperref}
\RequirePackage{etoolbox}
\RequirePackage{xurl}

\hypersetup{
    hidelinks,
    pdfborder={0 0 0}
}
\urlstyle{same}
\pagestyle{empty}
\raggedbottom
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}

\titleformat{\section}
  {\bfseries\large}
  {}{0pt}{}
\titlespacing*{\section}{0pt}{1.1em}{0.45em}

\newcounter{resumecontactcount}

\newcommand{\resumefieldsep}{\enspace|\enspace}

\newcommand{\resumecontactfield}[2]{%
    \ifstrempty{#2}{}{%
        \ifnum\value{resumecontactcount}>0\resumefieldsep\fi
        \stepcounter{resumecontactcount}%
        \textbf{#1:} #2%
    }%
}

\newcommand{\resumeheader}[5]{%
    \begin{center}
        {\fontsize{19}{22}\selectfont\bfseries #1\par}
        \vspace{0.35em}
        \setcounter{resumecontactcount}{0}%
        \ifstrempty{#2}{}{\resumecontactfield{Email}{\href{mailto:#2}{#2}}}%
        \ifstrempty{#3}{}{\resumecontactfield{Portfolio}{\href{#3}{#3}}}%
        \ifstrempty{#4}{}{\resumecontactfield{LinkedIn}{\href{#4}{#4}}}%
        \ifstrempty{#5}{}{\resumecontactfield{Phone}{#5}}%
        \par
    \end{center}
    \vspace{0.35em}
}

\newcommand{\resumeheading}[2]{%
    \noindent\textbf{#1}%
    \ifstrempty{#2}{}{%
        \hfill #2%
    }%
    \par
}

\newcommand{\educationentry}[5]{%
    \resumeheading{#1}{#3}%
    \ifstrempty{#2}{}{{#2\par}}%
    \ifstrempty{#4}{}{{#4\par}}%
    \ifstrempty{#5}{}{{\textbf{Relevant Coursework:} #5\par}}%
    \vspace{0.45em}
}

\newcommand{\experienceentry}[4]{%
    \resumeheading{#1}{#3}%
    \ifstrempty{#2}{}{{#2\par}}%
    \ifstrempty{#4}{}{#4}%
    \vspace{0.5em}
}

\newcommand{\projectentry}[4]{%
    \resumeheading{#1}{#3}%
    \ifstrempty{#2}{}{{#2\par}}%
    \ifstrempty{#4}{}{#4}%
    \vspace{0.45em}
}

\newcommand{\skillgroup}[2]{%
    \noindent
    \ifstrempty{#1}{#2}{\textbf{#1:} #2}%
    \par
}

\newenvironment{resumebullets}{%
    \begin{itemize}[leftmargin=1.3em, itemsep=0.18em, topsep=0.25em, parsep=0pt, partopsep=0pt]
}{%
    \end{itemize}
}

\newcommand{\resumeitem}[1]{\item #1}
