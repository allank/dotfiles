# Keymaps Reference

Quick reference for the custom keybindings in Neovim, Rex, Ghostty and OmniWM.

> **Legend**: `<leader>` = Space, `C-` = Control, `S-` = Shift, `⌥-` = Option, `⌥⌘⌃` = Option+Command+Control
> **Note**: holding Caps Lock sends ⌥⌘⌃ (Hyper) via OmniWM's System Hyper Trigger; a quick tap still toggles Caps Lock

---

## Neovim

### General

| Key | Action |
|-----|--------|
| `Esc` | Clear search highlighting |
| `Y` | Yank to end of line |

### Window Navigation

| Key | Action |
|-----|--------|
| `C-h` | Move focus left |
| `C-j` | Move focus down |
| `C-k` | Move focus up |
| `C-l` | Move focus right |

### Buffer Management

| Key | Action |
|-----|--------|
| `Tab` | Next buffer |
| `S-Tab` | Previous buffer |
| `<leader>bd` | Close current buffer |

### Text Manipulation (Visual Mode)

| Key | Action |
|-----|--------|
| `K` | Move selected lines up |
| `J` | Move selected lines down |

### Command Mode

| Key | Action |
|-----|--------|
| `C-a` | Move to start of line |
| `C-e` | Move to end of line |
| `C-f` | Insert current file path |

### Search (Snacks Picker)

| Key | Action |
|-----|--------|
| `<leader>sf` | Search files |
| `<leader>sb` | Browse files (explorer) |
| `<leader><leader>` | Find buffers |
| `<leader>/` | Fuzzy search current buffer |
| `<leader>s/` | Search in open files |
| `<leader>sg` | Search by grep |
| `<leader>sw` | Search current word |
| `<leader>ss` | Select picker |
| `<leader>sr` | Resume last search |
| `<leader>s.` | Recent files |
| `<leader>sh` | Search help |
| `<leader>sk` | Search keymaps |
| `<leader>sn` | Search Neovim config files |

### Formatting

| Key | Action |
|-----|--------|
| `<leader>cf` | Format buffer/selection (also runs on save) |

### Editing (mini.nvim)

| Key | Action |
|-----|--------|
| `gc` / `gcc` | Toggle comment (motion / line) |
| `sa` / `sd` / `sr` | Add / delete / replace surround |
| `a` / `i` text objects | Extended around/inside objects (mini.ai) |
| Bracket/quote pairs | Auto-close on insert (mini.pairs) |

---

## Rex (Terminal)

Config: `dot_config/rex/init.lua`. Prefix is `C-s`, kept from tmux and Herdr. `prefix x` means press `C-s`, then `x`. Only the custom bindings are listed; everything else is a Rex default (e.g. `⌘T` new tab).

Rex's model: **session** (listed in the sidebar) → **tab** → **pane**.

### Sessions

| Key | Action |
|-----|--------|
| `⌘N` | New session |
| `prefix w` / `prefix C-j` | Switch session (picker) |
| `prefix ⌥-n` / `prefix ⌥-p` | Next / previous session |
| `prefix $` | Rename session |

### Tabs

| Key | Action |
|-----|--------|
| `prefix c` | New tab |
| `⌥-n` / `⌥-p` | Next / previous tab (no prefix) |
| `prefix n` / `prefix p` | Next / previous tab |
| `prefix ,` | Rename tab |

### Panes

| Key | Action |
|-----|--------|
| `prefix %` | Split right (side by side) |
| `prefix "` | Split down (stacked) |
| `C-h` / `C-j` / `C-k` / `C-l` | Focus left/down/up/right (no prefix) |
| `prefix h/j/k/l` | Focus left/down/up/right |
| `prefix b` | Move pane to a new tab |

### Panels and other

| Key | Action |
|-----|--------|
| `prefix f` | rex-panels: browse files in the pane's folder |
| `prefix g` | rex-panels: git changes in the pane's repo |
| `prefix C-s` | Send a literal `C-s` to the program |
| `prefix r` | Repeat mode: `C-s` sends a literal `C-s` each press; `Enter` / `Esc` exits |

rex-panels lives in `~/Dev/rex-panels` and is linked to `~/.config/rex/rex-panels`; `bootstrap.sh` clones it. Theme is Monokai Pro Machine (`dot_config/rex/themes/`), imported into Rex.app by `bootstrap.sh`.

---

## Ghostty

Config: `dot_config/ghostty/config`. Monokai Pro Machine theme, fish shell, Option acts as Alt.

| Key | Action |
|-----|--------|
| `⌘.` | Toggle quick terminal (global) |

---

## OmniWM (Window Manager)

All OmniWM bindings use `⌥⌘⌃` (Caps Lock) as the modifier; add `⇧` for the "move" variant.
Config: `dot_config/omniwm/settings.luau`, applied with `chezmoi apply ~/.config/omniwm/settings.luau`.

### Layout

| Key | Action |
|-----|--------|
| `⌥⌘⌃ /` | Toggle workspace layout (Dwindle ↔ Niri) |
| `⌥⌘⌃ ,` | Toggle fullscreen (window fills the workspace) |
| `⌥⌘⌃ .` | Cycle column width 1/3 → 1/2 → 2/3 (Niri) |
| `⌥⌘⌃⇧ ,` | Jump focus to floating windows and back |
| `⌥⌘⌃ 0` | Balance window sizes |

### Focus

| Key | Action |
|-----|--------|
| `⌥⌘⌃ h` | Focus left |
| `⌥⌘⌃ j` | Focus down |
| `⌥⌘⌃ k` | Focus up |
| `⌥⌘⌃ l` | Focus right |

### Move Window

| Key | Action |
|-----|--------|
| `⌥⌘⌃⇧ h` | Move window left |
| `⌥⌘⌃⇧ j` | Move window down |
| `⌥⌘⌃⇧ k` | Move window up |
| `⌥⌘⌃⇧ l` | Move window right |

### Resize

| Key | Action |
|-----|--------|
| `⌥⌘⌃ -` | Shrink window (Dwindle) |
| `⌥⌘⌃ =` | Grow window (Dwindle) |
| `⌥⌘⌃⇧ -` | Shrink column width (Niri) |
| `⌥⌘⌃⇧ =` | Grow column width (Niri) |

### Workspaces

Letter workspaces are numbered 10–15 internally, with the letter as display name.

| Key | Workspace |
|-----|-----------|
| `⌥⌘⌃ 1` | 1 - Mail & Calendar |
| `⌥⌘⌃ 2` | 2 - Socials (Slack, Discord, WhatsApp, Telegram) |
| `⌥⌘⌃ 3` | 3 - Work (Jira) |
| `⌥⌘⌃ 4-9` | 4-9 |
| `⌥⌘⌃ b` | B - Browser |
| `⌥⌘⌃ e` | E - External monitor |
| `⌥⌘⌃ f` | F - Finder |
| `⌥⌘⌃ m` | M - Music (Spotify) |
| `⌥⌘⌃ n` | N - Notes (Obsidian) |
| `⌥⌘⌃ t` | T - Terminal (Ghostty) |

Pressing the shortcut for the workspace you're already on returns to the previous one.

### Move Window to Workspace

| Key | Action |
|-----|--------|
| `⌥⌘⌃⇧ 1-9` | Move to workspace 1-9 |
| `⌥⌘⌃⇧ b/e/f/m/n/t` | Move to named workspace |

### Terminal & Scratchpad

| Key | Action |
|-----|--------|
| `` ⌥⌘⌃ ` `` | Toggle Quake terminal (embedded Ghostty) |
| `⌥⌘⌃ s` | Show/hide scratchpad |
| `⌥⌘⌃⇧ s` | Add/remove focused window to/from scratchpad |
| `⌥⌘⌃ c` | Show/hide Numi calculator (scratchpad 2; `init.luau` opens Numi when OmniWM starts) |
| `⌥⌘⌃ a` | Show/hide Horde (scratchpad 3) |

### Other

| Key | Action |
|-----|--------|
| `⌥⌘⌃ Tab` | Switch to previous workspace |
| `⌥⌘⌃⇧ Tab` | Move workspace to monitor on the right (no wrap) |
| `⌘ Space` | Command palette: unified search over windows, apps and commands (type, then `⌘1-3` open top hits) |
| `⇧⌘ Space` | Command palette in Files mode |
| `⌥⌘ V` | Clipboard history (`⇧↩` pastes; row menu has Paste Without Formatting) |
| `⌥⌘⌃ o` | Overview |

### Mouse & Trackpad (Niri)

| Input | Action |
|-------|--------|
| 3-finger horizontal swipe | Scroll columns |
| `⌥⇧` + scroll wheel | Scroll columns |

Aerospace is no longer installed. Its config is kept in `dot_config/aerospace/`; see `docs/aerospace-to-omniwm.md` for the migration notes.
