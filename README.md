# dotfiles

I use Rex + Pi for vibe coding, Peekaboo when Pi needs to click around macOS, and Zed when I want to work through the code myself. Zed is also my shell editor (`zed --wait`).

## Set up the Mac

1. Install Rex, Peekaboo, and Zed in `/Applications`. Set up the Rex and Zed CLIs so `rex` and `zed` work in a new shell. Open Peekaboo and grant the macOS permissions its Bridge needs.
2. With Node and npm installed, run `npm install -g @earendil-works/pi-coding-agent`. Sign in from Pi. The optional Gemini setup uses `pi-acp-provider` and a local `agy acp` sign-in; neither is required for Peekaboo.
3. Run `./rebuild.sh` from this checkout (`~/github/dotfiles`). It applies the macOS Nix configuration and installs the Peekaboo CLI via Homebrew. It doesn't uninstall unlisted Homebrew apps or tools.
4. Open Pi in Rex and check `pi mcp list` from the shell. Peekaboo should connect through the desktop app's Bridge, with its tools exposed through `codemode`.

## What gets managed

- `home/AGENTS.md` is Pi's global instructions. If `~/.pi/agent/AGENTS.md` already exists as a local file, back it up before the first rebuild and merge in any instructions you still want. If `~/.agents/skills` already exists as a manually created symlink to `home/skills`, remove just that symlink before rebuilding so Home Manager can manage it. Don't delete a real skills directory; back it up and keep any local skills you want.
- Pi's `settings.json` and `mcp.json`, and Zed's `settings.json`, are copied only if missing. On an existing setup, merge the `skills` array from [`home/.pi/agent/settings.json`](home/.pi/agent/settings.json) to get the smaller default. It leaves Rex and BrowserOS neo (if installed) available, without deleting any skills. For Peekaboo, keep a working local MCP entry or merge [`home/.pi/agent/mcp.json`](home/.pi/agent/mcp.json) after rebuilding.
- The WezTerm, Herdr, Neovim, and Claude configs are still in the repo for reference, but new rebuilds no longer link them into the home directory. Vorssaint still handles the menu bar utilities.
- Credentials, local agent and desktop permissions, sessions, synced skills, and `~/context/` stay out of the repo.
