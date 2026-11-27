# LaTeX document class for theses, proposals, seminar papers and research lab reports written at the Software Engineering Group
The document class "SEpaper.cls" is based on "AIGpaper.cls". The document class provides a cover page template, a statement on source usage and publication, and some basic text formatting.

## Usage
The following command is used to include the document class in the .tex document.

    \documentclass[<options>]{SEpaper}

The following options are supported:

- `seminar|researchlab|proposal|bachelor|master|cfp` - seminar paper, research lab report, proposal, bachelor's thesis, master's thesis, or call for proposal (required)
- `english`                                          - Language of the document (optional, default: german)
- `palatino|times|computermodern`                    - used font (optional, default: palatino, discouraged: times and computermodern)
- `twoside`                                          - layout for two-sided print (optional, default: one-sided)
- `binding`                                          - adds 8mm on the left/right side for binding (optional, default: no binding)
- `frames`                                           - prints additional frames to check the document layout (optional, default: no frames)
- `student`                                          - prints the author (default: no author stated, for some internal work)
- `biblatex`                                         - uses biblatex with biber for citations. This supports the preferred citation style.

If the option `twoside` is used, blank pages are inserted after the cover page and its following statement(s).

The following commands are used to format the cover page. They must be used before `\begin{document}`.

    \title{thesis title}
    \author{author(s) name(s)}

The following commands are only required for bachelor and master theses.

    \degreecourse{degree course} % z.B. "Informatik"

    \firstreviewer{Name of the first reviewer (incl. academic title)}
    \firstreviewerinfo{institute/research group}

    \advisor{Name of the advisor (incl. academic title)}
    \advisorinfo{insititute/research group or external institution}

The following commands declare the abstract texts.

    \englishabstract{English abstract text.}
    \germanabstract{German abstract text.}

The following commands are used after the `\begin{document}` statement.

    \maketitle  % prints the cover page and a statement about used sources and publication

For theses the required statement is created before the '\end{document}' automatically with

    \makestatement

Seminar papers and lab reports also require a statement. The command has to be in the document, or if there are multiple authors, e.g. for 5 authors, use

    \makestatement{5}

## Examples
For an example see [SE_bachelorthesis.tex](SE_bachelorthesis.tex), [SE_masterthesis.tex](SE_masterthesis.tex), [SE_proposal.tex](SE_proposal.tex), [SE_seminar.tex](SE_seminar.tex) or [SE_call_for_proposal.tex](SE_call_for_proposal.tex).


This template is subject to the [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) license.
The logos are **not** subject to the [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) license. For the license for the FernUni logo please consult the FernUniversität in Hagen. For using the logo of the Chair of Software Engineering, please consult the [Chair of Software Engineering](https://fernuni-hagen.de/se/).

