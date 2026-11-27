---
name: thesis-git-workflow
description: >-
  Defines when and how to stage, verify, commit, tag, and push changes in this
  Master's thesis repository (covering both LaTeX thesis files and DSR prototype
  code). Use this skill whenever proposing a commit at a milestone, preparing a
  commit, creating milestone tags, or pushing to GitHub.
---

# Thesis Git Workflow

Follow this procedure for every commit, tag, and push in this repository.

## 1. When to Commit (Milestone-Based, User-Approved)

Propose a commit after completing any cohesive unit of work, such as:
- Drafting or revising a thesis section or chapter
- Adding or updating bibliography entries (`latex/references.bib`)
- Adding or updating figures, diagram sources, tables, or listings
- Updating LaTeX template, preamble, or build/editor configuration
- Completing a prototype feature, bug fix, or evaluation script

**Approval rule:** Never run `git commit` or `git push` silently. Present the
proposed commit message(s) and staged/affected files, and wait for explicit
user approval before committing or pushing.

## 2. Commit Message Convention & Atomicity

Use **English Conventional Commits**:

```text
<type>(<scope>): <imperative lowercase summary>
```

- Subject line: <= 72 characters, imperative mood, no trailing period.
- Optional body: explain *why* (not just *what*) for non-obvious design or
  structural changes.

### Allowed Types

| Type | Use For |
| :--- | :--- |
| `docs` | Thesis prose, outlines, abstract, acronyms, documentation |
| `bib` | Bibliography entries (`references.bib`) and citation updates |
| `fig` | Diagrams, plots, and editable figure sources (`figures/`, `figures/src/`) |
| `tab` | Standalone tables (`tables/`) |
| `feat` | New prototype, Knowledge Base, or Recommendation Engine functionality |
| `fix` | Bug fixes in code, LaTeX macros, broken references, or typos |
| `refactor` | Restructuring chapters, LaTeX layout, or code without changing meaning |
| `test` | Prototype tests, benchmarks, and evaluation scripts |
| `chore` | Template updates, build/editor config, `.gitignore`, tooling, skills |

### Recommended Scopes

- Thesis: `ch01`–`ch08`, `frontmatter`, `appendix`, `latex`
- Prototype & Repo: `kb`, `engine`, `eval`, `git`

### Atomicity Rule

Keep every commit focused on a single concern. Do **not** mix thesis prose,
LaTeX/build config, and prototype code in the same commit — split them into
separate commits instead.

## 3. Mandatory Pre-Commit Quality Gates

Before asking for commit approval (and before running `git commit`):

1. **LaTeX Build Gate** *(required when `.tex`, `.bib`, `.cls`, or figure/table
   assets changed)*:
   - From `latex/`, run:
     ```powershell
     pdflatex -synctex=1 -interaction=nonstopmode -file-line-error -output-directory=build main.tex
     ```
   - Whenever `references.bib` or `\cite` commands changed, also run:
     ```powershell
     biber --input-directory=build --output-directory=build main
     pdflatex -synctex=1 -interaction=nonstopmode -file-line-error -output-directory=build main.tex
     pdflatex -synctex=1 -interaction=nonstopmode -file-line-error -output-directory=build main.tex
     ```
   - Verify `exit code 0` and zero LaTeX errors or unexpected undefined references.
2. **Code / Test Gate** *(required when prototype or evaluation code changed)*:
   - Run the relevant test suite / linter and verify it passes.
3. **Staging & Hygiene Check**:
   - Inspect `git status` and `git diff --staged`.
   - Confirm none of the following are staged:
     - `latex/build/` or compiled output PDFs (`latex/build/main.pdf`)
     - Stray auxiliary files (`*.aux`, `*.log`, `*.bbl`, `*.bcf`, `*.synctex.gz`, etc.)
     - Temporary archives, OS clutter, or secrets/credentials
   - Official chair forms in `latex/declarations/*.pdf` and exported vector
     figures in `latex/figures/*.pdf` **are** valid tracked assets.

## 4. Branching, Tagging & Push Policy

- **Trunk-based on `main`:** Commit thesis writing directly to `main` to avoid
  merge friction on `main.tex`, `references.bib`, and `acronyms.tex`.
- **Optional short-lived branches:** Use `feat/<name>` or `exp/<name>` only for
  larger prototype features or risky restructurings; merge cleanly back to `main`.
- **Milestone tags:** Mark significant milestones with annotated tags:
  ```powershell
  git tag -a <tag-name> -m "<description>"
  ```
  Examples: `v0.1-template`, `v0.2-outline`, `draft-advisor-1`, `final-submission`.
  Share compiled advisor PDFs via GitHub Releases rather than committing
  `latex/build/main.pdf`.
- **Push safety:**
  - Never force-push (`--force`) or rewrite published history on `main`.
  - Always ask for explicit user confirmation before `git push`.
  - When pushing after tagging, use `git push origin main --follow-tags`.
