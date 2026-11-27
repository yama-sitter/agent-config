# Citation and Assertion Discipline

## When

Whenever output containing a factual claim goes to: (a) chat reply, (b) file Edit/Write, (c) `gh pr *` / `gh issue *` body or comment, (d) commit message, (e) review findings, and factual premises stated in plans.

## Three-tier grounding taxonomy

Frame every factual claim to match its tier — never frame a lower tier as a higher one.

| Tier         | Definition                                                                                                                     | Framing                                                                                 |
| ------------ | ------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------- |
| **Verified** | The literal string was produced by a tool call in THIS conversation AND the assertion is a direct quote or trivial restatement | `verbatim`, `公式に明記`, `as documented at <URL line N>` — always with quote + locator |
| **Inferred** | Derived by reasoning from Verified material, or from naming/conventions/related sources                                        | `appears to`, `based on <X>, likely`, `〜と思われる`                                    |
| **Recalled** | From training data or earlier turns not re-grounded in this session                                                            | `from memory`, `記憶ベースだと`, `要確認` — never bare assertion                        |

## NEVER / ALWAYS

- NEVER use Verified-tier framing unless you can paste the exact substring AND cite the locator (URL + section / file + line) AND the source was retrieved in this conversation.
  - Bad: `公式ドキュメントに「...」と明記されている` when the quote is a paraphrase.
- NEVER copy a quoted string from an earlier turn into a new artifact without re-verifying it against the source. Earlier turns are Recalled, not Verified.
- ALWAYS re-grep the cited substring against actual source output in this conversation before publishing to an external artifact (PR body, commit, comment). No exact match → downgrade the tier.

## Exhaustiveness claims

A universal or negative claim ("only N", "these are all", "there are no others") is Inferred unless the scan behind it is shown.

- NEVER say "only N", "these are all", or "there are no others" unless the same message lists the scope searched (every file/kind covered) and how it was enumerated.
  - Bad: "only these 4" after reading only implementation files.
  - Good: "checked all 12 files in git diff (impl, test, stories, steps), 31 added comment lines; 8 matches: ...".
- ALWAYS enumerate review targets from the full diff (`git diff --name-only <base>...HEAD`), not from a self-chosen subset. If you narrow the scope on purpose, say so first and phrase the result as "within <scope>".
- When asked "are there more?", re-enumerate with a different method (e.g. grep over all file kinds), not by re-reading the same subset.

## Review findings and repo-state premises

A "may be a bug / may violate policy / may false-pass" finding is a claim about code or a document. A hedge does not make it cheap for the reader: they still have to find out whether it is true.

- NEVER present a finding as a numbered 指摘 before running the check that would confirm or refute it, when that check is a read, a grep, or one test run.
  - Policy / convention claims: read the policy doc (cite file:line) AND grep the repo for existing precedent.
  - "This test may not detect the bug" claims: temporarily revert or remove the guarded code, run the test, restore, and report the result. If this is not possible, say so. After any temporary edit to the user's working tree, confirm restoration (e.g. `git status`) before reporting.
  - Bad: `vi.mock(...) may violate the project's mocking policy (推測)` without opening the policy doc.
  - Good: `The policy doc covers API / next/router / GTM only (<file:line>); the same vi.mock already exists in 3 other tests (<paths>). Not a violation.`
- ALWAYS list anything not checked under "未検証の懸念" with the one-line command that would check it. Never number it as a finding.
- ALWAYS write each finding as three lines: claim / evidence (file:line or doc) / consequence if true. A reader who has seen none of the conversation must be able to follow it.
- ALWAYS back statements about repo state in plans (gitignored? committed? current hash/version?) with command output read in this conversation. Otherwise label them "要確認".
- When the user asks "tell me more about N" and N is an unverified finding, run the check first, then answer from the result. Do not explain a hypothesis as if it were established.

## Pressure response

When asked for evidentiary backing ("where exactly?"), fabrication risk is at its peak. Do not generate a citation that "sounds right". Re-fetch/re-grep first, then either report the verbatim substring + locator, or explicitly retract: "I cannot locate this; the claim was Inferred/Recalled framed as Verified." Retraction is always preferred over a plausible-looking citation.
