%*******************************************************************************
% SEpaper.cls
%
% LaTeX document class for seminar papers, proposals, bachelor's theses, and
% master's theses written at the Chair of Software Engineering at the
% FernUniversität in Hagen.
%
% Adopted from the AIGpaper.cls, which in turn is
% adopted from the WeSTThesis.cls template.

% License:  CC BY 4.0
%
%*******************************************************************************


%--- Identification ------------------------------------------------------------

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{SEpaper}[2026/07/21 v0.4 Document class for bachelor's theses, master's theses, thesis proposals, seminar papers and research lab reports written at the Chair of Software Engineering , FernUniversität in Hagen.]


%--- Declaration of variables --------------------------------------------------

\newif\ifenglish

\newif\ifseminar
\newif\ifproposal
\newif\ifresearchlab
\newif\ifcfp
\newif\ifstudent
\newif\ifbachelor
\newif\ifmaster
\newif\ifthesis
\newif\ifadvisorgiven    % Advisor will only be printed if given
\advisorgivenfalse
\newif\ifsecondreviewergiven
\secondreviewergivenfalse % Per default no second review is given

\newif\iftimes
\timesfalse
\newif\ifpalatino
\palatinotrue       % Palatino is default
\newif\iftwoside
\newif\ifbinding
\newif\ifframes
\newif\ifbiblatex
\biblatexfalse 

\newif\ifgermanabstractgiven
\germanabstractgivenfalse % Per default we only have an English abstract, unless a German one is also given

%--- Initialization of variables -----------------------------------------------

\DeclareOption{english}{\englishtrue}

\DeclareOption{seminar}{\seminartrue}
\DeclareOption{proposal}{\proposaltrue}
\DeclareOption{researchlab}{\researchlabtrue}
\DeclareOption{bachelor}{\bachelortrue\thesistrue}
\DeclareOption{master}{\mastertrue\thesistrue}
\DeclareOption{cfp}{\cfptrue}
\DeclareOption{student}{\studenttrue}

\DeclareOption{palatino}{  % Palatino is default
	\palatinotrue
	\timesfalse
}
\DeclareOption{times}{     % Palatino is default, Times still available, but discouraged.
	\timestrue
	\palatinofalse
}
\DeclareOption{computermodern}{ % Fallback if no other font is working.
	\palatinofalse
	\timesfalse
}

\DeclareOption{twoside}{\twosidetrue}
\DeclareOption{binding}{\bindingtrue}
\DeclareOption{frames}{\framestrue}

\DeclareOption{biblatex}{\biblatextrue}


%--- Execution of options ------------------------------------------------------

\ProcessOptions

%--- Loading of packages -------------------------------------------------------

\LoadClass[a4paper,11pt,titlepage]{scrartcl}
\iftwoside%
    \PassOptionsToClass{cleardoublepage=empty,twoside}{scrartcl}
\fi

% Default: Palatino for better readability. Times New Roman as option, if Palatino does not work, somehow.
\ifpalatino%
  \RequirePackage{palatino}			% font type Book Antiqua/Palatino
\else
	\iftimes%
  	  \RequirePackage{times}		% font type Times New Roman
	\fi
	% Computer Modern is the fallback
\fi

\ifbinding%
  % twoside does not include a binding offset itself
  \ifframes%
    % showframe option for testing the layout
    \RequirePackage[bindingoffset=8mm,showframe]{geometry}
  \else
    \RequirePackage[bindingoffset=8mm]{geometry}
  \fi
\else
  \ifframes%
    % showframe option for testing the layout
    \RequirePackage[showframe]{geometry}
  \else
    \RequirePackage[]{geometry}
  \fi
\fi

\RequirePackage[english,ngerman]{babel}		    % English and new German spelling
\RequirePackage[utf8]{inputenc}                 % Correct input encoding
\RequirePackage[T1]{fontenc}                    % Correct output encoding
\RequirePackage{titling}                        % For title page creation
\RequirePackage{ifoddpage}                      % For clearing double pages dynamically(?)
\RequirePackage{booktabs}                       % For nice table rules
\RequirePackage{xcolor}

%%%% BibLaTeX Setup (with biber for more flexibiltiy) %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\ifbiblatex
  \RequirePackage[backend=biber, style=alphabetic, minalphanames=3, maxalphanames=3, maxbibnames=999, isbn=true, doi=true, url=true]{biblatex}
\DeclareLabelalphaTemplate{
	\labelelement{
		\field[strwidth=3,strside=left,ifnames=1]{labelname}
	}
	\labelelement{
		\field[strwidth=1,strside=left,ifnames=2]{labelname}
	}
	\labelelement{
		\field[strwidth=1,strside=left,ifnames=3]{labelname}
	}
	\labelelement{
    \field[strwidth=2,strside=right]{year}
	}
}
  \addbibresource{references.bib}
\fi

%%%% Commands %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\renewcommand{\arraystretch}{1.3} % increases row height by 30%

\newcommand{\degreecourse}[1]{\def\degreecourse{#1}}

% First Reviewer
\newcommand{\firstreviewer}[1]{\def\firstreviewer{#1}}
\newcommand{\firstreviewerinfo}[1]{\def\firstreviewerinfo{#1}}

% Second Reviewer
\newcommand{\secondreviewername}{}
\newcommand{\secondreviewer}[1]{%
    \def\secondreviewername{#1}%
    \secondreviewergiventrue
}
\newcommand{\secondreviewerinfo}[1]{\def\secondreviewerinfo{#1}}

% Advisor
\newcommand{\advisor}[1]{%  % giving an advisor also means to set the flag to true
	\def\advisorname{#1}%
	\advisorgiventrue
}
\newcommand{\advisorinfo}[1]{\def\advisorinfo{#1}}

\newcommand{\englishabstract}[1]{\def\englishabstract{#1}}
\newcommand{\germanabstract}[1]{
	\def\germanabstract{#1}%
	\germanabstractgiventrue
}


% Command for creating bibliography dynamically based on class option
\ifbiblatex
    \newcommand{\addreferences}{\printbibliography}
\else
    \newcommand{\addreferences}{
        \bibliographystyle{plainurl} % Upgraded from 'plain' to 'plainurl' to support DOIs as fallback
        \bibliography{references}
    }
\fi

\newcommand{\monthword}{%
  \ifenglish%
  \ifcase\month%
    \or January\or February\or March\or April\or May\or June\or July
    \or August\or September\or Oktober\or November\or December\fi
  \else
    \ifcase\month%
     \or Januar\or Februar\or M\"arz\or April\or Mai\or Juni\or Juli%
     \or August\or September\or Oktober\or November\or Dezember%
    \fi
  \fi
}

\ifcfp
  \newcommand{\germantitle}{Ausschreibung}
  \newcommand{\englishtitle}{Call for Proposals}
\else
	\newcommand{\germantitle}{Ausarbeitung}
	\ifbachelor%
	    \renewcommand{\germantitle}{Bachelorarbeit}
	\else
	    \ifmaster%
	        \renewcommand{\germantitle}{Masterarbeit}
	    \fi
	\fi
	
	\newcommand{\englishtitle}{paper}
	\ifbachelor%
	    \renewcommand{\englishtitle}{bachelor's thesis}
	\else
	    \ifmaster%
	        \renewcommand{\englishtitle}{master's thesis}
	    \fi
	\fi
\fi

% ------ assertion ------
\newcounter{AuthorNumber}
\newcommand{\makestatement}[1]{
    \clearpage
    \setcounter{AuthorNumber}{#1}

    \ifenglish
        \begin{LARGE}
        \noindent
        Statement\\[5mm]
        \end{LARGE}

        \noindent
        I declare that I have written the 
        \ifthesis\englishtitle~\else
            \ifseminar%
                seminar paper
            \else
                \ifresearchlab%
                    research lab report
                \else
                    \PackageError{SEthesis}{Unsupported document type for creating statement}{Statement is only required for bachelor, master, seminar and researchlab}
                \fi
            \fi
        \fi
        independently and without unauthorized use of third parties.
        I have only used the indicated resources and I have clearly marked the passages taken verbatim or in the sense of these resources as such. 
        The assurance of independent work also applies to any drawings, sketches or graphical representations. 
        The work has not previously been submitted in the same or similar form to the same or another examination authority and has not been published. 
        By submitting the electronic version of the final version of the \englishtitle, I acknowledge that it will be checked by a plagiarism detection service to check for plagiarism and that it will be stored exclusively for examination purposes.\\[.5cm]
    \else
        \begin{LARGE}
        \noindent
        Erkl{\"a}rung\\[5mm]
        \end{LARGE}

        \noindent
        Ich erkl\"are, dass ich die
        \ifthesis\germantitle~\else
            schriftliche Ausarbeitung zum
            \ifseminar%
                Seminar
            \else
                \ifresearchlab%
                    Fachpraktikum
                \else
                    \PackageError{SEthesis}{Unsupported document type for creating statement}{Statement is only required for bachelor, master, seminar and researchlab}
                \fi
            \fi
        \fi
        selbstst\"andig und ohne unzul\"assige Inanspruchnahme Dritter verfasst habe.
        Ich habe dabei nur die angegebenen Quellen und Hilfsmittel verwendet und die aus diesen w\"ortlich oder sinngem\"a\ss\ entnommenen Stellen als solche kenntlich gemacht. 
        Die Versicherung selbstst\"andiger Arbeit gilt auch für enthaltene Zeichnungen, Skizzen oder graphische Darstellungen.
        Die \germantitle~ wurde bisher in gleicher oder \"ahnlicher Form weder derselben noch einer anderen Pr\"ufungsbeh\"orde vorgelegt und auch nicht ver\"offentlicht.
        Mit der Abgabe der elektronischen Fassung der endgültigen Version der \germantitle~ nehme ich zur Kenntnis, dass diese mit Hilfe eines Plagiatserkennungsdienstes auf enthaltene Plagiate gepr\"uft werden kann und ausschlie\ss lich für Pr\"ufungszwecke gespeichert wird.\\[.5cm]
    \fi
    \ifthesis%
        \ifenglish%
            I explicitly agree to have this thesis published on the webpage of
            the chair of software engineering and endorse its public availability.
        \else
            Der Ver\"offentlichung dieser Arbeit auf der Webseite des
            Lehrstuhls für Software Engineering und damit dem freien Zugang zu dieser Arbeit stimme ich ausdr\"ucklich zu.
        \fi\\[.5cm]
        \ifenglish%
            Software created for this work has been made available as open source; a corresponding link to the sources is included in this work. The same applies to any research data.
        \else
            F\"ur diese Arbeit erstellte Software wurde quelloffen verf\"ugbar gemacht, ein entsprechender Link zu den Quellen ist in dieser Arbeit enthalten. Gleiches gilt f\"ur angefallene Forschungsdaten.
        \fi\\[.9cm]
    \fi
    \vspace*{\fill}
    \noindent
    \loop\ifnum\theAuthorNumber>0
    \printauthorline
    \addtocounter{AuthorNumber}{-1}
    \repeat%
    \vspace{2em}
}

\newcommand{\printauthorline}{%
  \par\vspace{1.5cm}%
  \noindent\dotfill\par
  {\small
    \noindent
    \ifenglish%
      (Place, Date)\hfill(Signature)%
    \else
      (Ort, Datum)\hfill(Unterschrift)%
    \fi
    \par
  }%
}

% ---- Abstract ------
\newcommand{\makeabstract}{
    \selectlanguage{english}
    \begin{center}
        \begin{large}
            \bfseries{Abstract}
        \end{large}
    \end{center}
    \englishabstract%
    \relax
    \par\bigskip
    \par\bigskip
    \ifgermanabstractgiven
     \selectlanguage{ngerman}
     \begin{center}
         \begin{large}
             \bfseries{Zusammenfassung}
         \end{large}
     \end{center}
     \germanabstract%
     \ifenglish
      \selectlanguage{english}
     \fi
    \fi
    % --- reset language ---
    \ifenglish
        \selectlanguage{english}
    \else
        \selectlanguage{ngerman}
    \fi
}


% redefine \maketitle
\renewcommand{\maketitle}{
\ifenglish%
    \selectlanguage{english}
\else
    \selectlanguage{ngerman}
\fi

% ----- titlepage ------
    \begin{center}
        \renewcommand{\arraystretch}{.8}
        \begin{minipage}{.5\textwidth}
            \includegraphics[height=1.0cm]{figures/Uni_hagen_logo.png}\\[0.1cm]
            \begin{footnotesize}
                \ifenglish%
                    Faculty of Mathematics and Computer Science
                \else
                    Fakultät für Mathematik und Informatik
                \fi
            \end{footnotesize}
        \end{minipage}%
        \hfill%
        \begin{minipage}{.5\textwidth}
            \raggedleft
            \includegraphics[height=1.085cm]{figures/logo-se-fuh-2026-lang-transparent}\\[0.1cm]
            \begin{footnotesize}
                \ifenglish%
                    Chair of Software Engineering
                \else
                    Lehrstuhl für Softwaretechnik
                \fi
            \end{footnotesize}
        \end{minipage}\\
        \renewcommand{\arraystretch}{1.0} %reset arraystretch to default

        \ifthesis
            \vspace*{1.75cm}
            \begin{huge}
                \textbf{\thetitle}\\[1.75cm]
                \ifbachelor%
                    \ifenglish%
                        Bachelor's Thesis
                    \else
                        Bachelorarbeit
                    \fi
                \else
                    \ifmaster%
                        \ifenglish%
                            Master's Thesis
                        \else
                            Masterarbeit
                        \fi
                    \else
                        \PackageError{SEthesis}{It is required to set the type of document}{document type must be one of: bachelor, master, seminar, researchlab, proposal}
                        >>SET TYPE (seminar, bachelor...) IN DOCUMENTCLASS OPTIONS<<
                    \fi
                \fi
                \\[.2cm]
            \end{huge}
            \ifenglish%
                in partial fulfilment of the requirements for\\
                the degree of
            \else
                zur Erlangung des Grades
            \fi
            \ifbachelor%
                \emph{Bachelor of Science (B.Sc.)}     
            \else
                \ifmaster%
                    \emph{Master of Science (M.Sc.)}
                \else
                    >>SET GRADE (bachelor or master) IN DOCUMENTCLASS OPTIONS<<
                \fi
            \fi
            \linebreak
            \ifenglish%
                in
            \else
                im Studiengang
            \fi
            \degreecourse\\
        \else
            % Title for seminar, proposal or researchlab paper
            \vspace*{0.9cm}
            \begin{LARGE}
                \textbf{\thetitle}\\[0.5cm]
            \end{LARGE}
            \begin{large}
                    \ifseminar%
                        \ifenglish%
                            Seminar Paper
                        \else
                            Seminararbeit
                        \fi
                    \else
                        \ifproposal%
                            \ifenglish%
                                Thesis Proposal
                            \else
                                Exposé
                            \fi
	                    \else
		                    \ifcfp%
	                    		\ifenglish%
	                    			Call for Proposals
	                    		\else
	                    			Ausschreibung einer Abschlussarbeit
	                    		\fi
		                    \else
		                        \ifresearchlab%
		                            \ifenglish%
		                                Research Lab Report
		                            \else
		                                Fachpraktikumsbericht
		                            \fi 
		                        \else
		                            \PackageError{SEpaper}{It is required to set the type of document}{document type must be one of: seminar, researchlab, proposal}
		                            >>SET TYPE (seminar, proposal, researchlab) IN DOCUMENTCLASS OPTIONS<<
		                        \fi
		                    \fi
		                \fi
		            \fi
            \end{large}
			\par
        \fi
        
        \ifstudent\par\vspace{1em}%
	        \begin{large}
	            \ifenglish%
	                submitted by\\
	            \else
	                vorgelegt von\\
	            \fi
	        \end{large}
	        \ifthesis%
	            \begin{Large}
	                \theauthor\\[3.79cm]
	            \end{Large}
	        \else
	            \begin{Large}
	                \theauthor\\[0.5cm]
	            \end{Large}
	        \fi
	    \fi
    \end{center}

    \ifthesis%
        \vspace*{\fill}
        \begin{tabular}{ll}
            \ifenglish%
                First examiner:
            \else
                Erstgutachter:
            \fi
            & \firstreviewer\\
            \empty & \firstreviewerinfo ~\\

            \ifsecondreviewergiven
                \ifenglish%
                    Second examiner:
                \else
                    Zweitgutachter:
                \fi
                 & \secondreviewername\\
                \empty & \secondreviewerinfo ~\\
            \fi
            
           	\ifadvisorgiven
           		\ifenglish%
           		Advisor:
           	\else
           		Betreuer:
           	\fi
           	& \advisorname\\
           	\empty & \advisorinfo\\
           	\fi
        \end{tabular}
    \else
        \relax
    \fi

\ifthesis%
    \thispagestyle{empty}
    \cleardoublepage
\fi

% No abstract in cfps
\ifcfp\else
	\makeabstract
	\ifthesis%
	    \cleardoublepage
	\fi
\fi
}

\ifthesis% Statement at the end of a thesis
	\AtEndDocument{%
	  \thispagestyle{empty}%
	  \makestatement{1}
	  \cleardoublepage
	}
\fi

\ifthesis% In theses we start each section on a new page
	\AddToHook{cmd/section/before}{\clearpage}
\fi

