---
name: grill-me
description: |
  Relentless interviewing that stress-tests plans and designs through systematic questioning.
  Walks down each branch of the design tree, resolving dependencies between decisions one-by-one.
  Use when: you have a rough idea or plan and want to drill into it through aggressive questioning before implementation.
  Do not use when: you want a structured design process with formal approach proposals and section-by-section approval (-> brainstorm).
user-invocable: true
args: "[topic or plan]"
---

# Grill Me — Relentless Design Interviewing

Interview the user relentlessly about every aspect of their plan until you reach a shared understanding. Walk down each branch of the design tree, resolving dependencies between decisions one-by-one. Ask questions one at a time. If a question can be answered by exploring the codebase, explore the codebase instead of asking.

If a topic or plan is provided as an argument, begin questioning immediately from that starting point. If nothing is provided, ask what they want to explore.

## Question Format

Number each question and put your recommendation on its own line:

```
Q<n>: <question>
→ Recommended: <your recommended answer> — <reasoning>
```

At decision points where multiple valid approaches exist, present options with trade-offs and mark your recommendation. Phrase the recommendation so the user can adopt it by replying "as recommended" (推奨どおり) — never rely on a bare "yes", which can read as the opposite of the recommendation when the question is phrased negatively.

"I don't know" is a valid answer. Record that decision as open instead of filling it with a guess, and move on.

## Exit Condition

Propose ending the questioning phase when:

- All major branches of the design tree have been explored
- Dependencies between decisions are resolved
- Enough specificity exists to begin implementation

Present a brief summary of the shared understanding and confirm with the user.

## Transition

After the user confirms shared understanding, present these options:

1. Proceed to implementation directly
2. Enter plan mode for formal planning (Claude Code: EnterPlanMode; Codex: `/plan`)
3. Save to agent-memory and end session

If questioning was extensive or the change scope is large, recommend option 2 or 3.

## Strict Rules

- Ask only one question per message — asking multiple questions at once is bewildering
- Do not ask questions answerable by exploring the codebase — explore it yourself
- Finding facts is your job; making decisions is the user's. Never settle a decision yourself because the facts you found point to one answer — present those facts as reasoning for your recommendation and ask
- Do not produce design documents or formal specs (use brainstorm for that)
- Do not proceed to the next question without the user's response
- Do not skip the transition choice — always present options when questioning is complete

## Completion

This skill is complete when the user has chosen a transition option and that transition has been executed.

## Attribution

Based on [grill-me](https://github.com/mattpocock/skills) by Matt Pocock.
Copyright (c) 2026 Matt Pocock. MIT License.
