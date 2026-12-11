# Skill Authoring

Use this guide when creating or changing a skill in the agent-config repository.

- Skills are shared with Codex by default. Add every skill to either `SHARED_SKILLS` or `CLAUDE_ONLY_SKILLS` in `install.sh`
- Make a skill Claude-only only when its core function depends on a Claude Code-specific mechanism (Plan Mode, hooks, worktree tools, etc.) with no Codex equivalent. Write the reason as a one-line comment on its `CLAUDE_ONLY_SKILLS` entry. The reason `未移行` is reserved for existing skills; never use it for a new skill
- For a shared skill, create `agents/openai.yaml` with `interface.display_name`, and write each tool-specific step with both variants on the same line: `(Claude Code: …; Codex: …)`
