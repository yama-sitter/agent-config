# Claude Code Guidelines

@AGENTS.md

## Claude-specific

- A subagent's or plan's recommendation does not override requirements the user has explicitly stated
- State the reason for any new abstraction, layer, or utility in the plan before asking for approval
- Brief each subagent precisely once and do not re-derive its findings after it reports back. Cap parallel subagents at roughly 5-8 unless the task genuinely requires more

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
