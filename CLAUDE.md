# Claude Code Guidelines

@AGENTS.md

## Claude-specific

- A subagent's or plan's recommendation does not override requirements the user has explicitly stated
- State the reason for any new abstraction, layer, or utility in the plan before asking for approval
- Brief each subagent precisely once and do not re-derive its findings after it reports back. Cap parallel subagents at roughly 5-8 unless the task genuinely requires more

### Codex delegation

When a plan is approved in Plan Mode, or the user asks you to implement a plan file, do not implement it yourself. Run this flow:

1. Launch the `codex:codex-rescue` agent with: `--write Implement the approved plan in <plan path>`.
2. If Codex's output ends with a `### Design Decision:` block, present it to the user. After they decide, launch `codex:codex-rescue` again with `--resume <decision>`.
3. When Codex finishes, find the plugin root with `ls -d ~/.claude/plugins/cache/openai-codex/codex/*/ | tail -1` and run: `node <root>/scripts/codex-companion.mjs adversarial-review --wait "<plan path> is the approved plan. Review the implementation against it and report every deviation."`
4. Read only the findings. Decide accept or reject for each and tell the user why. Send accepted findings back with `codex:codex-rescue` and `--resume`. If Codex cannot resume the thread, start a fresh thread with `--write` and pass the plan path plus the accepted findings.
5. Investigation (no plan): delegate with an explicit read-only instruction and without `--write`. Re-read the cited lines only for claims you will use as plan premises.

## Bilingual Document Management

See `rules/skill-bilingual.md` for the policy on bilingual document management (English primary + Japanese mirror).

## Plan Mode Rules

- When writing a plan in Plan Mode, ALWAYS load the `plan-template` skill first and follow its structure

## Context Pressure

- If you notice degradation (losing earlier decisions, repeating completed work, vague answers where specifics are needed), declare it to the user and stop rather than producing low-quality output
- For exploratory investigation across many files or large log/test output, delegate to a subagent and receive only the summary

## Session Management

- One task per session. Use `/clear` to start the next task after completing the current one
- Before switching tasks, save important decisions to memory (`/agent-memory`)
- When planning and implementation happen in the same session, run `/compact` between phases
- Prefer separate sessions for Plan Mode (planning) and implementation (plan file bridges the gap)

## Compact Instructions

When compacting, preserve:

- The user's request and intent
- File paths modified and a summary of changes
- Incomplete tasks and their current state
- Key technical decisions and their rationale
- Errors encountered and how they were resolved
