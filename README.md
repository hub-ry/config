# dotfiles

I use Rex with whichever native LLM CLI fits the task (`claude`, `codex`, `agy`) for fast coding sessions, and Zed when I want to work through the code myself. Zed is also my shell editor (`zed --wait`).

## Set up the Mac

1. Install Rex, Peekaboo, and Zed in `/Applications`. Set up the Rex and Zed CLIs so `rex` and `zed` work in a new shell.
2. Install the native LLM CLIs you use (`claude`, `codex`, `agy`) and sign in locally.
3. Run `./rebuild.sh` from this checkout (`~/github/dotfiles`). It applies the macOS Nix configuration and Homebrew packages without uninstalling unlisted apps.

## What gets managed

- `home/AGENTS.md` is the shared global instruction file symlinked into `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`, `~/.gemini/config/GEMINI.md`, and `~/.pi/agent/AGENTS.md`, with shared skills linked from `home/skills`.
- Zed's `settings.json` (and optional Pi config files) are seeded only if missing so local edits are not overwritten.
- The WezTerm, Herdr, and Neovim configs remain in the repo for reference. Vorssaint handles menu bar utilities.
- Credentials, local agent and desktop permissions, sessions, synced skills, and `~/context/` stay out of the repo.
