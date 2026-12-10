---
name: options
description: |
  Have a fresh subagent lay out options for one decision, with pros/cons and a recommendation, free of this conversation's leanings.
  Use when: the user invokes it (`/options [question]` in Claude Code, `$options [question]` in Codex), or asks for options compared with pros/cons and a recommendation for a single decision.
  Do not use when: designing a feature end to end before implementation (-> brainstorm), or delegating a task that is not a decision (-> sub).
user-invocable: true
args: "[question]"
---

# Options — Compare Options via a Subagent

Question: $ARGUMENTS

If a question is given, build the brief from it, adding conversation context only where the question depends on it. If not, take the decision under discussion in the preceding conversation. If neither yields a decision, ask what to decide.

## Brief

The subagent cannot see this conversation and cannot ask the user. Write the brief in English, terse.

Include:

- **Question**: the decision to make and why it matters.
- **Premises**: constraints and decisions already settled. Omit what the subagent can learn from the repo.
- **Candidates**: options named in this conversation, listed neutrally with "include these among the options and evaluate them on equal footing with your own". Omit if none.
- **Output format**: the block below, verbatim.
- **Scope boundary**: read-only; no file edits, git commit/push, `gh`, network writes, or memory saves.

Never include leanings: who proposed a candidate, which option the user or you prefer, or any evaluation made so far ("seems good", "I'd like to").

Expand every ID or symbol (e.g. U1, S-3, RQ3) into its body text.

```
Output format (follow exactly):

## Options
### <letter>. <name>
<one-line description>
- Pros: at most 3 bullets, one sentence each
- Cons: at most 3 bullets, one sentence each
(2-4 options)
One-sentence bullet example: - Cons: The two copies already differ in wording (skills/sub/SKILL.md:19 "cannot ask the user").

## Recommendation
<letter>. <reason: at most 3 sentences. Count the sentences before finishing.>

## Unverified
- <claim you relied on but did not check> — `<one-line command that would check it>` (if no command can check it, name the source that would, e.g. a doc URL)
(write "None" if none)

Evidence rule: cite every claim about the repo as `path:line` followed by a quoted substring copied from that line, e.g. skills/sub/SKILL.md:19 "Write the brief in English, terse".
```

## Launch

Launch a fresh subagent with no conversation history (Claude Code: Agent tool, `general-purpose`; Codex: `spawn_agent` with `fork_turns: "none"`) right away, without asking for confirmation.

After launching (Claude Code: reply with one line saying it was launched, then end the turn. Do not poll. Continue when the completion notification arrives; Codex: wait for it with `wait_agent`, then continue).

## Relay

When the subagent finishes, relay its report to the user in Japanese as-is, keeping its structure. Do not shorten, re-rank, re-verify, or add your own opinion.
