# Repository Agent Rules

- **Milestone Commits:** After completing a logical unit of thesis or prototype
  work, proactively propose a commit (proposed Conventional Commit message +
  affected files) and wait for explicit user approval before committing.
- **Git Workflow Skill:** Before staging, committing, tagging, or pushing any
  changes, always read and follow
  [thesis-git-workflow](.agents/skills/thesis-git-workflow/SKILL.md).
- **Document Formatting Skill:** When creating or editing `.tex` or `.md`
  files, follow [doc-formatting](.agents/skills/doc-formatting/SKILL.md) (hard
  wrap prose at 100 chars, attach `~` directly before `\cite`/`\ref`/`\cref`,
  and ask before reformatting existing unwrapped docs).
- **Build Output Hygiene:** Never commit `latex/build/` or compiled thesis PDFs
  (`latex/build/main.pdf`).
