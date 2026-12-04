---
name: doc-formatting
description: >-
  Formatting rules for editing and reviewing LaTeX (.tex) and Markdown (.md)
  documents in this repository. Use this skill whenever creating, editing, or
  inspecting documentation or thesis text files.
---

# Document Formatting Rules

Follow these formatting conventions whenever working with `.tex` or `.md` files
in this repository.

## 1. Hard Wrap at 100 Characters

- When creating or editing prose in `.tex` or `.md` files, hard-wrap lines to a
  maximum length of **100 characters per line**.
- Preserve paragraph boundaries (blank lines) and never break inside a word,
  URL, or LaTeX command name.
- Exceptions where a single unbreakable token exceeds 100 characters (e.g.,
  long URLs, Markdown tables, or code fences) may stay unwrapped.

## 2. Proactive Check on Existing Documents

- Whenever you read or stumble upon an existing `.tex` or `.md` document whose
  prose lines exceed 100 characters (and you were not already asked to reformat
  it), rewrap it and give a short notice about it.

## 3. LaTeX Citation & Cross-Reference Hygiene (`chktex`)

- Always attach a non-breaking space (`~`) directly to the preceding word right
  before `\cite{...}`, `\ref{...}`, and `\cref{...}` with **no space or
  newline** before `~` (e.g., `systems~\cite{key}`,
  `Section~\ref{sec:motivation}` — never `systems \cite{key}` or
  `systems ~\cite{key}`).
- Never place a line break immediately before `\cite{...}` or `~\cite{...}` (a
  newline acts as a breaking space and triggers `chktex` Warning 2). Keep the
  preceding word and `~\cite{...}` on the same line; multi-key citations may
  wrap after commas inside `\cite{key1, key2}`.
- Combine consecutive citations into one comma-separated command
  (`~\cite{key1, key2}`) instead of `\cite{key1} \cite{key2}`.
- If you encounter existing `.tex` files missing `~` before `\cite`, ask the
  user whether to fix them alongside wrapping.

## 4. Verification

After wrapping a `.tex` or `.md` file, verify no edited prose line exceeds 100
characters (and for `.tex` files, confirm zero `chktex` Warning 2 messages).
