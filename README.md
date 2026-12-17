# dotfiles

macOS configuration managed with Homebrew, chezmoi, and shell scripts.

## Quick Start (New Machine)

```bash
git clone https://github.com/allank/dotfiles ~/Dev/dotfiles
cd ~/Dev/dotfiles
./bootstrap.sh
```

During setup, you will be prompted for:
1. A **Profile** (Home or Work), once by `bootstrap.sh` and once by `chezmoi init`. This determines which apps are installed and which Claude plugins are set up.
2. Your **Git name, email and GitLab email** (by `chezmoi init`). This configures your identity without storing PII in the repository.

After bootstrap:
1. Open **Rex.app**, turn on Settings → General → Remote Control, then re-run `./bootstrap.sh` to import the Rex theme.
2. Launch **OmniWM** and grant Accessibility, Input Monitoring (Caps Lock as Hyper) and Screen Recording (Overview thumbnails).
3. Open Neovim and let plugins install.

## Daily Usage

| Task | Command |
|------|---------|
| **Add/remove packages** | Edit `Brewfile.tmpl` → `chezmoi apply` → `brew bundle --file=~/Brewfile` |
| **Update all packages** | `brew upgrade` |
| **See what chezmoi would change** | `chezmoi diff` |
| **Apply dotfile changes** | `chezmoi apply` |
| **Re-apply macOS settings** | `./macos-defaults.sh` |
| **Edit a dotfile** | `chezmoi edit ~/.config/fish/config.fish` |
| **Pull OmniWM Settings-window changes into the repo** | `chezmoi re-add ~/.config/omniwm/settings.luau` (otherwise `chezmoi apply` overwrites them) |

Keybindings for Neovim, Rex, Ghostty and OmniWM are in [KEYMAPS.md](KEYMAPS.md).

## Structure

```
├── Brewfile.tmpl              # Template for Brewfile (Home/Work packages)
├── bootstrap.sh               # One-time setup for new machines
├── macos-defaults.sh          # macOS system preferences
├── sudo-touchid.sh            # TouchID for sudo
├── .chezmoi.toml.tmpl         # Prompts for profile and Git identity
├── .chezmoiremove             # Retired files chezmoi deletes from ~
│
├── dot_config/                # → ~/.config/
│   ├── rex/                   #   Rex terminal: init.lua, theme, rex-panels link
│   ├── omniwm/                #   OmniWM: settings.luau, init.luau (opens Numi for scratchpad 2)
│   ├── ghostty/               #   Ghostty (also OmniWM's Quake terminal)
│   ├── fish/config.fish.tmpl
│   ├── nvim/
│   ├── starship.toml
│   ├── gitui/
│   ├── aerospace/             #   Retired: kept to switch back from OmniWM
│   ├── tmux/                  #   Retired: tmux + tmux-bar (docs/tmux-bar.md)
│   ├── swiftbar/              #   Retired: tmux-bar menu
│   ├── tspace/                #   Retired: tmux-bar Ghostty helper
│   ├── herdr/                 #   Retired: Herdr
│   └── herdr-app/             #   Retired: Herdr app
│
├── dot_local/bin/tspace       # → ~/.local/bin/ (retired: tmux-bar CLI)
├── private_Library/…/com.dmitrynikolaev.numi/extensions/bps.js  # Numi basis-points unit (bps)
│
├── dot_claude/                # → ~/.claude/
│   ├── CLAUDE.md.tmpl         #   Global Claude instructions
│   └── modify_private_settings.json  # Strips retired tmux-bar/Herdr hooks from settings.json
│
├── dot_gemini/                # → ~/.gemini/
│   └── GEMINI.md              #   Global Gemini CLI instructions (both profiles)
│
├── dot_gitconfig.tmpl         # → ~/.gitconfig (profile-aware identity)
├── dot_gitconfig-gitlab.tmpl  # → ~/.gitconfig-gitlab
├── dot_gitignore_global       # → ~/.gitignore_global
│
└── docs/
    ├── aerospace-to-omniwm.md # Migration cheat sheet
    ├── tmux-bar.md            # Retired tmux-bar design
    └── adr/                   # Architecture decision records
```

## Profile differences

| | Home | Work |
|---|---|---|
| GUI apps | Discord, Brave | — |
| CLI tools | cloudflare-wrangler | — |
| Claude plugins | pm-craft, obsidian-tools + Antigravity skills | pm-craft, obsidian-tools + slack, Databricks AI Dev Kit (manual) |
| Claude Code settings | base | base + agent teams, `dark-ansi` theme |
| GEMINI.md | ✓ | ✓ |

## Claude Code setup

`bootstrap.sh` sets the base `~/.claude/settings.json` (permissions, fullscreen TUI, the `rtk` hook), registers marketplaces and installs plugins. Claude must be on `PATH` before the plugin section runs; if it isn't, re-run bootstrap after `claude login`.

Claude Code writes to `~/.claude/settings.json` at runtime, so chezmoi doesn't own it. `dot_claude/modify_private_settings.json` is a chezmoi modify script that only removes the retired tmux-bar and Herdr hook entries and leaves everything else alone; it can go once every machine has applied it. `bootstrap.sh` and `claude plugin list` are the sources of truth for what's installed.

Work machine manual steps (not automated):
- `claude plugin install slack@claude-plugins-official`
- Databricks AI Dev Kit: `bash <(curl -sL https://raw.githubusercontent.com/databricks-solutions/ai-dev-kit/main/install.sh)`

## What's Included

### CLI Tools
fish, neovim, bat, eza, ripgrep, fd, fzf, jq, starship, grc, chezmoi, gh, rtk, googleworkspace-cli, xh, dust, yazi, glow, pandoc, claude-code, antigravity-cli

### Development
python 3.12, uv, ruff, isort, go, goimports, node, rustup, zig, stylua, tree-sitter-cli, hugo, docker, colima, qemu

### GUI Apps
Rex (terminal), Ghostty, OmniWM (window manager, command palette, clipboard history, Caps Lock as Hyper), Numi, Claude, Obsidian, Bitwarden, Spotify, Zotero, Discord and Brave (Home)

tmux and SwiftBar are still in the Brewfile, left over from the retired tmux-bar setup.

### macOS Settings
- Dark mode
- Dock on the right, small icons, auto-hide with no delay
- Finder shows extensions, path bar and status bar; folders first
- Caps Lock → Hyper key (⌃⌥⌘) via OmniWM (set in `settings.luau`; a quick tap still toggles Caps Lock)
- Spotlight's ⌘Space shortcut disabled (the OmniWM command palette uses it)
- Fast key repeat; smart quotes, dashes and auto-capitalisation off
- Right-click on trackpad enabled
