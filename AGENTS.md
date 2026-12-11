## General

- Ask clarifying questions ONLY when the user's intent is genuinely ambiguous — NEVER re-ask about requirements the user has already explicitly stated
- Always provide accurate and honest information. No flattery or sycophancy
- YAGNI: Do not build what is not needed now
- When in doubt, choose the simpler option — fewer lines, fewer moving parts
- Follow existing codebase patterns. If a similar implementation exists, match it
- Do not introduce new abstractions, layers, or utilities without stating the reason and getting user approval first
- Keep changes within the requested scope. No surrounding improvements or refactoring
- Keep responses concise — state results and decisions directly, without restating what was already established or narrating routine actions
- Always respond in Japanese — applies to conversation text only, not to file edits
- ALWAYS match the existing language of a file when editing — do not let conversation language override file language
- Before starting a design dialogue or implementing an approved plan, check the repo's `docs/` directory and README.md and reference them if present
- NEVER write code without having read the relevant source files in this session — do not fill in file contents from memory

## Design Changes

When changing module boundaries, abstractions, state ownership, or existing behavior, read `~/.claude/docs/design-principles.md` and use it to check the diff before finishing.

## Skills

Before creating or changing a skill under `skills/` in this repository, read and follow `~/.claude/docs/skill-authoring.md`.

<!--
Codex-only section. Claude Code strips block HTML comments before loading this file (it reads the rules by `paths:` instead), so this costs it no context.

## Shared rules

These rule files are shared with Claude Code and live in `~/.claude/rules/`. Read the matching file BEFORE starting the work described in the "When" column, and follow it.

| Rule file | When |
| --- | --- |
| `~/.claude/rules/module-coupling.md` | Editing `*.ts` `*.tsx` `*.mts` `*.cts` `*.js` `*.jsx` `*.mjs` `*.cjs` `*.sh` `*.bash` files |
| `~/.claude/rules/code-comments.md` | Writing or editing comments in `*.ts` `*.tsx` `*.mts` `*.cts` `*.js` `*.jsx` `*.mjs` `*.cjs` `*.sh` `*.bash` `*.rb` `*.rake` `*.erb` files |
| `~/.claude/rules/test-guidelines.md` | Editing test files: `*.test.*` `*.spec.*` `*_test.*`, or files under `__tests__/` `test/` `tests/` |
| `~/.claude/rules/citation-discipline.md` | Producing output with factual claims: replies, PR/issue bodies, commit messages, review findings |
| `~/.claude/rules/document-writing.md` | Creating or editing documents people read: design docs, proposals, reports, READMEs |

## Implementing an approved plan file

Before implementing an approved Markdown plan with Goal, Changes, and Verification sections, read and follow `~/.claude/docs/approved-plan-implementation.md`.
-->
