---
name: write
description: >-
  Drafts and refines academic LaTeX prose for sections and paragraphs of this
  Master's thesis (.tex files). Use this skill whenever the user invokes /write
  or asks to write, draft, or expand a thesis section or paragraph.
---

# Thesis Writing Skill (`/write`)

Follow this procedure whenever drafting or expanding thesis prose in `.tex`
files.

## 1. Load Surrounding Context First

Before writing any prose:
1. Check for user-comments on certain points first
2. Read the target `.tex` file around the insertion point (at least the
   preceding and following paragraphs/subsections) to ensure smooth transitions
   and avoid duplicating nearby content.
3. Check `latex/frontmatter/acronyms.tex` for all defined acronyms.
4. Check `latex/references.bib` to verify exact citation keys before citing.
5. Consult `masterarbeit_proposal.pdf` or ealier chapters when aligning scope,
   terminology, or research questions.

## 2. Look into the Sources!
Before writing any prose:
1. Check for user-comments on certain points first and see if any references are mentioned
2. read the summaries of the papers under /references/summaries first to get an overview
3. decide on which papers are suitable to look into for writing the requested text
4. read the papers unter /references/... and only cite from the papers directly with page numbers
5. NEVER assume anything or cite anything if you didnt find it in these sources
6. NEVER cite or paraphrase anything which isn't part of the sources

## 3. Academic Voice and Structure

- Write **concise, formal, impersonal academic English** consistent with
  Chapters 1 and 2 (no contractions such as `don't` or `its` for `it is`, no
  colloquialisms, no filler).
- Dont use --- over-extensively
- Give every paragraph a clear topic sentence and tight logical progression.
- Connect naturally to the preceding and following paragraphs.

## 4. Strict Citation Grounding and `% REF:` Traceability

- **Never fabricate citations, factual claims, or page numbers.**
- Only cite keys verified in `latex/references.bib` or explicitly named by the
  user. If a requested key is missing from `references.bib`, flag it clearly in
  the post-write summary.
- add page numbers to the citations where possible.
- **Never invent `[p.~...]` page numbers** unless verified directly from a local
  source PDF or supplied by the user.
- Add concise `% REF: ...` traceability comments (wrapped at <= 100 chars)
  directly below cited sentences indicating which source backs each claim so
  the user can verify every statement quickly.
- Use BibLaTeX syntax:
  - Single citation: `~\cite{key}`
  - Multiple citations without individual page notes: `~\cite{key1, key2}`
  - Multiple citations with verified individual page notes:
    `~\cites[p.~...]{key1}[p.~...]{key2}`

## 5. Acronyms and Formatting (`doc-formatting`)

- Use `\ac{...}` and `\acp{...}` accurately for every acronym defined in
  `latex/frontmatter/acronyms.tex` (check singular/plural and match `a`/`an` to
  the rendered form). Never write plain-text abbreviations for defined acronyms.
- Follow `.agents/skills/doc-formatting/SKILL.md`:
  - Hard-wrap all drafted prose and `% REF:` comments at **<= 100 characters**.
  - Zero trailing whitespace.
  - Attach `~` directly to the preceding word before `\cite`/`\cites`/`\ref`/
    `\Cref` and before numbers (`Section~3`, `ISO/IEC~25010`).
  - Use `\enquote{...}` for quotations and `---` for em-dashes.
- Do **not** silently reformat untouched surrounding paragraphs; if you notice
  lines > 100 chars or missing `~` nearby, ask the user whether to fix them.

## 6. Edit Directly, Verify Statically, and Report

1. Write the drafted LaTeX directly into the target `.tex` file at the
   requested location.
2. Run a fast static check on the newly written lines:
   - Every new line <= 100 chars and zero trailing whitespace.
   - Every `\cite` / `\cites` directly preceded by `~` with no space/newline
     before `~`.
   - Zero bare acronyms that exist in `acronyms.tex`.
   *(Skip full `pdflatex` compilation on small paragraph drafts unless requested
   or preparing a commit milestone.)*
3. Present a concise review summary to the user listing:
   - What was drafted and where (with clickable file/line links).
   - Every citation key used and any claims, missing BibTeX keys, or structural
     seams (e.g., overlap with neighboring paragraphs) for the user to verify.
