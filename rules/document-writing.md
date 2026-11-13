# Writing Documents for Human Readers

## When

Whenever you create or edit a file that people read to understand or decide something: design docs, proposals, experiment designs, reports, RFCs, READMEs. Does not apply to code, config, Plan Mode plans (`plan-template`), or notes only Claude reads.

The chat-length rule in CLAUDE.md ("Keep responses concise") does not apply to the file. Length is set by what the reader needs; a short summary up front plus detail later is not redundancy.

## Before writing

Fix three things first, one line each: who reads it, what they already know, what they should be able to decide or do afterwards. Assume only what that reader knows; when unsure, assume they know nothing about the topic.

## Structure

- **Order by the reader's questions, not by the order you learned things.** Default order: why this matters → what we do → how → what it can and cannot show → details. Introduce a definition or number where the reader first needs it, not before. When a number moves, its source marker moves with it.
- **Put the caveat that could cause a wrong decision near the top.** Method limits, preconditions, and unresolved questions go in the opening section in one or two sentences, even if the detail lives later.
- **Draw flows and arrangements.** For a sequence of steps, a cause-effect chain, or an experiment layout (groups, conditions), put a small diagram (ASCII or Mermaid) in the first section that introduces it.
- **Analogies are optional.** Use one short analogy only where the reader would otherwise stall on an abstract idea.

## Editing an existing document

- **Read the whole document before adding to it.** Place new content where a reader would look for it. If it belongs inside an existing section, merge it there and delete what it makes redundant; do not append a new section at the end.
- **Keep added material to what the document's purpose needs.** Open it with what it means for the document's decision, not with a summary of the source. Link raw material (interview notes, long data) instead of pasting it.
- **After any structural change (add, remove, move, renumber a section), re-list the headings and the cross-references.** Numbers must run in sequence, and every reference ("chapter N", "§N.N", "appendix", "see N.N", or the equivalent in the document's language) must point to a section that exists and says what the reference claims. While the document is still changing, refer to sections by title, not number.

## Final check

Before reporting a document as done: (1) the opening section alone states the reader, the decision, and the key caveat; (2) no term or number appears before the point where it matters; (3) headings are in order and every reference resolves.
