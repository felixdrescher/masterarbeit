# Repository Agent Rules

- **Milestone Commits:** After completing a logical unit of thesis or prototype
  work, proactively propose a commit (proposed Conventional Commit message +
  affected files) and wait for explicit user approval before committing.
- **Git Workflow Skill:** Before staging, committing, tagging, or pushing any
  changes, always read and follow
  [thesis-git-workflow](.agents/skills/thesis-git-workflow/SKILL.md).
- **Thesis Writing Skill (`/write`):** When the user invokes `/write` or asks
  to draft/expand thesis `.tex` sections, always read and follow
  [write](.agents/skills/write/SKILL.md) (strict citation grounding, `% REF:`
  traceability comments, full acronym usage, and `doc-formatting` compliance).
- **Document Formatting Skill:** When creating or editing `.tex` or `.md`
  files, follow [doc-formatting](.agents/skills/doc-formatting/SKILL.md) (hard
  wrap prose at 100 chars, attach `~` directly before `\cite`/`\ref`/`\cref`,
  and ask before reformatting existing unwrapped docs).
- **Build Output Hygiene:** Never commit `latex/build/` or compiled thesis PDFs
  (`latex/build/main.pdf`).
