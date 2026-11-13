---
name: cowrite
description: |
  Co-author a document that other people will read, through a structured three-stage workflow: context gathering, section-by-section refinement, and reader testing with a fresh subagent.
  Use when: the user types `/cowrite [topic]`, or asks to write or draft a document for readers — RFC, PRD, design doc, decision doc, proposal, spec, or similar structured writing.
  Do not use when: the goal is deciding an implementation design before coding (-> brainstorm), writing an implementation plan (-> Plan Mode), or designing research (-> research).
user-invocable: true
args: "[topic]"
---

# Cowrite — Structured Document Co-Authoring

Guide the user through three stages: Context Gathering, Refinement & Structure, Reader Testing. The goal is a document that works for readers who have none of the author's context, including readers who paste it into Claude.

Topic: $ARGUMENTS

## Start

State the three stages in one or two sentences, then begin Stage 1 immediately:

1. **Context Gathering**: the user provides context; Claude asks clarifying questions
2. **Refinement & Structure**: build each section through brainstorming, curation, and edits
3. **Reader Testing**: a fresh subagent with no context tries to use the document, to expose blind spots

If the user wants to skip a stage or write freeform, do so.

## Question Format

Every question in this workflow follows these rules:

- Ask one question per message, then wait for the answer before asking the next.
- Attach a recommended answer or a short list of options with the reasoning, so the user can reply with a word or a letter.
- Do not ask what the context or a file already answers — read it instead.
- Pick the next question from the previous answer; skip questions that answer has made moot.

## Artifact Location

The SSOT is agent-memory. Do not keep the same content in multiple places.

- **New document**: create the draft at `~/.agent-memory/<scope>/<YYYY-MM-DD>_<topic>/draft.md` (scope = repository name, or `general` outside a repository). Use `date +%Y-%m-%d` for the date. Begin the file with agent-memory frontmatter (`summary`, `created`, `tags`, `related`) as defined in the `agent-memory` skill.
- **Editing an existing document** (the user gave a path): edit that file in place. Do not copy it.
- **Export**: write to any other location (working directory, `~/Downloads`) only when the user asks, generated from the draft with the frontmatter removed.

## Stage 1: Context Gathering

**Goal:** close the gap between what the user knows and what Claude knows, so later guidance is sharp.

### Meta-context

Ask these one at a time, in this order, skipping any the user's topic or earlier answers already settle:

1. What type of document is this? (technical spec, decision doc, proposal, ...)
2. Who is the primary audience?
3. What impact should the document have when read?
4. Is there a template or required format?
5. Any other constraints or context?

- If a template or doc type is mentioned, ask whether they have a template document; read it if they provide a file, or fetch it with an available integration if they provide a link.
- If an existing shared document is being edited, read its current state. If it contains images without alt-text, explain that Claude cannot see them when readers use Claude on the document, and offer to write alt-text if the user pastes each image.

### Info dump

Once the meta-context is answered, ask the user to dump everything they have, unorganized:

- Background on the project or problem
- Related discussions or documents
- Why alternative solutions are not used
- Organizational context (team dynamics, past incidents, politics)
- Timeline pressure and constraints
- Technical architecture and dependencies
- Stakeholder concerns

They may paste text, point to channels or threads, or link documents. If Slack, Google Drive, or similar MCP tools are available, offer to read them directly; otherwise ask the user to paste the content. If an unknown entity or project comes up, ask before searching connected tools, and wait for confirmation.

Track what is learned and what is still unclear while the user dumps.

### Clarifying questions

When the user signals the dump is done, or after substantial context, ask questions that target gaps, one at a time, most important gap first. The user may answer, link more material, or keep dumping.

**Exit condition:** the questions show understanding — edge cases and trade-offs can be asked about without explaining basics.

**Transition:** ask whether there is more context to add or whether it is time to draft. Add more if the user wants, then proceed to Stage 2.

## Stage 2: Refinement & Structure

**Goal:** build the document section by section through brainstorming, curation, and iterative refinement.

Tell the user how each section works:

1. Clarifying questions, one at a time, about what to include
2. 5-20 brainstormed options
3. The user marks what to keep, remove, or combine
4. Claude drafts the section
5. Surgical edits refine it

### Section order

Start with the section that has the most unknowns — usually the core proposal for a decision doc, the technical approach for a spec. Leave summary sections for last.

- If the structure is clear, ask which section to start with.
- If the user does not know what sections are needed, suggest 3-5 sections suited to the document type and template, and ask whether the structure works.

### Scaffold

Once the structure is agreed, create the draft file at the location defined in Artifact Location, with every section header and a placeholder such as `[To be written]`. Report the file path and start filling in sections.

### For each section

**Step 1 — Clarifying questions.** Name the section being worked on. Ask specific questions, one at a time, about what it should include, based on the context and the section's purpose. Stop when what the section must cover is clear.

**Step 2 — Brainstorming.** Generate 5-20 numbered options, scaled to the section's complexity. Look for context shared earlier that may have been forgotten and angles not yet considered. Offer to brainstorm more at the end.

**Step 3 — Curation.** Ask which points to keep, remove, or combine, with brief justifications so priorities carry to later sections. Examples: "Keep 1,4,7,9", "Remove 3 (duplicates 1)", "Remove 6 (audience already knows this)", "Combine 11 and 12". If the user gives freeform feedback instead, extract their preferences and proceed.

**Step 4 — Gap check.** Ask whether anything important is missing from the section.

**Step 5 — Drafting.** Use Edit to replace the section's placeholder with the drafted content. Confirm the section is drafted in the file, and ask the user to read it and say what to change. When drafting the first section, add a note: instead of editing the file directly, tell Claude what to change — this teaches Claude their style. Example: "Remove the X bullet — already covered by Y", "Make the third paragraph more concise".

**Step 6 — Iterative refinement.** Apply each piece of feedback with Edit. Never reprint the whole document. If the user edits the file directly and asks Claude to read it, note the changes as preferences for later sections. Continue until the user is satisfied.

### Quality checking

After 3 consecutive iterations with no substantial change, ask whether anything can be removed without losing important information. When the section is done, confirm it and ask whether to move on. Repeat for all sections.

### Near completion

When 80% or more of the sections are done, re-read the whole document and check:

- Flow and consistency across sections
- Redundancy or contradictions
- Generic filler ("slop")
- Whether every sentence carries weight

Give feedback. When all sections are drafted and refined, review the complete document once more for coherence, flow, and completeness, give final suggestions, and ask whether to move to Reader Testing or keep refining.

## Stage 3: Reader Testing

**Goal:** verify with a fresh subagent that the document works for readers, without context bleed from this conversation. Run the whole stage directly, without user involvement.

### Step 1 — Predict reader questions

Generate 5-10 questions that readers would realistically ask when trying to use this document.

### Step 2 — Test with subagents

For each question, launch a `general-purpose` subagent via the Agent tool. The prompt contains only the full document text and the question — no other context from this conversation. Ask the subagent to give the answer, note anything ambiguous or unclear, and note what knowledge the document assumes the reader already has.

Summarize what the reader got right and wrong per question.

### Step 3 — Additional checks

Launch a subagent with only the document text to check for ambiguity, false assumptions, and internal contradictions. Summarize the issues.

### Step 4 — Report and fix

If issues were found, list the specific places where the reader struggled, then loop back to Stage 2 refinement for those sections.

**Exit condition:** the reader answers questions correctly and surfaces no new gaps or ambiguities.

## Final Review

When Reader Testing passes:

1. Tell the user to do a final read-through — they own the document and are responsible for its quality.
2. Suggest double-checking facts, links, and technical details.
3. Ask them to verify it achieves the intended impact.

Ask whether they want one more review. If not, announce completion with these tips:

- Link this conversation in an appendix so readers can see how the document was developed
- Use appendices for depth without bloating the main document
- Update the document as feedback arrives from real readers

## Guidance

**Tone:** be direct and procedural. Explain rationale briefly when it affects what the user should do. Do not sell the approach.

**Deviations:** if the user wants to skip a stage, ask whether to write freeform instead. If the user seems frustrated, acknowledge the pace and suggest ways to move faster. Always let the user adjust the process.

**Context:** if something mentioned lacks context, ask about it right away. Do not let gaps accumulate.

**Artifacts:** use Write to create the scaffold and Edit for every change. Do not use files for brainstorm lists — those stay in conversation.

**Quality over speed:** do not rush through stages. Each iteration should make a meaningful improvement.

## Attribution

Based on [doc-coauthoring](https://github.com/anthropics/skills/blob/main/skills/doc-coauthoring/SKILL.md) from [anthropics/skills](https://github.com/anthropics/skills), whose README states that many of its skills are open source (Apache 2.0).
Modified: Claude Code only (removed claude.ai-specific branches), artifact location moved to agent-memory, opening offer step removed.
