# Claude Code Configurations

Personal configuration for Claude Code, shared with Codex CLI where it makes sense. This repository is linked to `~/.claude` by `install.sh`.

Caveats before you change anything:

- `AGENTS.md` is the shared entry point. Keep general instructions there and put task-specific procedures in `docs/`. Claude-only rules go under "## Claude-specific" in `CLAUDE.md`, which imports `AGENTS.md` with `@AGENTS.md`.
- Codex appends machine-specific entries to `~/.codex/config.toml`, so `install.sh` copies the file on first setup. If you already have a copy, apply the `[sandbox_workspace_write]` setting below by hand.
- Never symlink `~/.codex` as a directory. It holds `auth.json` and session data. `install.sh` links files individually.

## How the files connect

```
AGENTS.md (shared rules)
   ^ symlink                  ^ imported by "@AGENTS.md"
~/.codex/AGENTS.md            CLAUDE.md (Claude-only rules)

skills/<name>/ (shared skill)
   ^ symlink                  ^ via the ~/.claude repository symlink
~/.agents/skills/<name>/      ~/.claude/skills/<name>/

codex/config.toml --(copied once by install.sh)--> ~/.codex/config.toml
```

`install.sh` links `eli`, `grill-me`, `handoff`, `git`, `agent-memory`, `options`, `trial`, and `sub` into `~/.agents/skills`. Invoke them as `/name` in Claude Code or `$name` in Codex CLI.

Shared skills use `(Claude Code: …; Codex: …)` for tool-specific steps. The Claude Code `PostToolUse` hook reports missing `Codex:` annotations on lines containing Claude-specific tool names after `Edit` or `Write`.

The [skill authoring guide](docs/skill-authoring.md) covers how to write and classify skills. `install.sh` stops if it finds a skill under `skills/` that appears in neither `SHARED_SKILLS` nor `CLAUDE_ONLY_SKILLS`.

## Setup on a new machine

1. Clone this repository and run `./install.sh`. It links `~/.claude`, the shared skills, and `$CODEX_HOME/AGENTS.md` (`CODEX_HOME` defaults to `~/.codex`). It copies `codex/config.toml` if the destination does not exist yet.
2. Install Codex CLI and log in: `brew install --cask codex`, then `codex login`.
3. In Claude Code, enable the plugin for delegating to Codex:
   ```
   /plugin marketplace add openai/codex-plugin-cc
   /plugin install codex@openai-codex
   /reload-plugins
   /codex:setup
   ```

`install.sh` stops with a message instead of overwriting when the target is a real file, or when `~/.codex/config.toml` is a broken symlink.

If you already have a Codex config, add this setting to `~/.codex/config.toml` so Codex can save `agent-memory` files. If the table or array already exists, add `"~/.agent-memory"` alongside any existing writable roots.

```toml
[sandbox_workspace_write]
writable_roots = ["~/.agent-memory"]
```

## After moving the repository

Run `install.sh` again. Broken links are re-created.

## Updating Codex

`brew upgrade --cask codex`
