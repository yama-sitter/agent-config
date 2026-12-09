# Claude Code Configurations

Personal configuration for Claude Code, shared with Codex CLI where it makes sense. This repository is linked to `~/.claude` by `install.sh`.

Caveats before you change anything:

- `AGENTS.md` is the single source of the shared rules. Edit shared rules there only. Claude-only rules go under "## Claude-specific" in `CLAUDE.md`, which imports `AGENTS.md` with `@AGENTS.md`.
- `~/.codex/config.toml` is copied once, not linked, because Codex appends machine-specific entries to it. Changing `codex/config.toml` does not update machines that already have a copy.
- Never symlink `~/.codex` as a directory. It holds `auth.json` and session data. `install.sh` links files individually.

## How the files connect

```
AGENTS.md (shared rules)
   ^ symlink                  ^ imported by "@AGENTS.md"
~/.codex/AGENTS.md            CLAUDE.md (Claude-only rules)

codex/config.toml --(copied once by install.sh)--> ~/.codex/config.toml
```

## Setup on a new machine

1. Clone this repository and run `./install.sh`. It links `~/.claude` and `$CODEX_HOME/AGENTS.md` (`CODEX_HOME` defaults to `~/.codex`), and copies `codex/config.toml` if `~/.codex/config.toml` does not exist yet.
2. Install Codex CLI and log in: `brew install --cask codex`, then `codex login`.
3. In Claude Code, enable the plugin for delegating to Codex:
   ```
   /plugin marketplace add openai/codex-plugin-cc
   /plugin install codex@openai-codex
   /reload-plugins
   /codex:setup
   ```

`install.sh` stops with a message instead of overwriting when the target is a real file, or when `~/.codex/config.toml` is a broken symlink.

## After moving the repository

Run `install.sh` again. Broken links are re-created.

## Updating Codex

`brew upgrade --cask codex` (not yet exercised: the installed 0.174.0 was the latest when checked).
