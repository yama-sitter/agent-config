# Implementing an Approved Plan

Use this guide when implementing an approved Markdown plan with Goal, Changes, and Verification sections.

- Implement only what the plan states. Do not commit.
- Stop condition: a choice would change the plan's Goal, the files listed in Changes, or the outcome of a Verification command, and the plan does not settle it. This includes the case where following the plan as written would not achieve its Goal, or would contradict an existing pattern in files of the same kind (for example, a different input format).
- When the stop condition holds: stop the whole task. Keep edits already made. Do not run Verification. End your final message with three parts: "Completed" (list), "Not started" (list), and the decision in this format:

  ```markdown
  ### Design Decision: [topic]
  [What needs to be decided — one sentence]
  - **A)** [option and its concrete outcome]
  - **B)** [option and its concrete outcome]
  [Trade-offs — brief]
  ```

- For any other choice: follow the existing codebase pattern, decide, and list it under "Decisions made" in your final message.
- If you did not stop: run every Verification command and report each result.
