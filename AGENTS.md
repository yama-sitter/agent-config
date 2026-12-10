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

## Skills

Applies when creating or changing a skill under `skills/` in the claude-config repository (`~/.claude`).

- Skills are shared with Codex by default. Add every skill to either `SHARED_SKILLS` or `CLAUDE_ONLY_SKILLS` in `install.sh`
- Make a skill Claude-only only when its core function depends on a Claude Code-specific mechanism (Plan Mode, hooks, worktree tools, etc.) with no Codex equivalent. Write the reason as a one-line comment on its `CLAUDE_ONLY_SKILLS` entry. The reason `未移行` is reserved for existing skills; never use it for a new skill
- For a shared skill, create `agents/openai.yaml` with `interface.display_name`, and write each tool-specific step with both variants on the same line: `(Claude Code: …; Codex: …)`

<!--
Codex-only section. Claude Code strips block HTML comments before loading this file (it reads the rules by `paths:` instead), so this costs it no context.

## Shared rules

These rule files are shared with Claude Code and live in `~/.claude/rules/`. Read the matching file BEFORE starting the work described in the "When" column, and follow it.

| Rule file | When |
| --- | --- |
| `~/.claude/rules/module-coupling.md` | Editing `*.ts` `*.tsx` `*.mts` `*.cts` `*.js` `*.jsx` `*.mjs` `*.cjs` `*.sh` `*.bash` files |
| `~/.claude/rules/test-guidelines.md` | Editing test files: `*.test.*` `*.spec.*` `*_test.*`, or files under `__tests__/` `test/` `tests/` |
| `~/.claude/rules/citation-discipline.md` | Producing output with factual claims: replies, PR/issue bodies, commit messages, review findings |
| `~/.claude/rules/document-writing.md` | Creating or editing documents people read: design docs, proposals, reports, READMEs |

## Implementing an approved plan file

When: you are asked to implement an approved plan file (a Markdown plan with Goal / Changes / Verification sections).

- Implement only what the plan states. Do not commit.
- Stop condition: a choice would change the plan's Goal, the files listed in Changes, or the outcome of a Verification command, and the plan does not settle it. This includes the case where following the plan as written would not achieve its Goal, or would contradict an existing pattern in files of the same kind (for example, a different input format).
- When the stop condition holds: stop the whole task. Keep edits already made. Do not run Verification. End your final message with three parts: "Completed" (list), "Not started" (list), and the decision in this format:

  ### Design Decision: [topic]
  [What needs to be decided — one sentence]
  - **A)** [option and its concrete outcome]
  - **B)** [option and its concrete outcome]
  [Trade-offs — brief]

- For any other choice: follow the existing codebase pattern, decide, and list it under "Decisions made" in your final message.
- If you did not stop: run every Verification command and report each result.
-->
