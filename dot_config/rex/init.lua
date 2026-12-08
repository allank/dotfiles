-- Migrated from tmux, Herdr and Ghostty. Conflicts resolved in favour of Herdr.
-- Theme: Rex has no init.lua theme setting; bootstrap.sh imports themes/Monokai Pro Machine into Rex.app.

-- tmux: repeat mode (for bind -r)
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+s>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

-- tmux
rex.bind("ctrl+s>ctrl+s", "pane.send_key", { key = "ctrl+s" })
rex.bind("repeat/ctrl+s", "pane.send_key", { key = "ctrl+s" })
rex.bind("ctrl+s>c", "client.tab.new")
rex.bind("ctrl+s>b", "pane.move_to_new_tab")
rex.bind("ctrl+s>ctrl+j", "session.switch")

-- Herdr
rex.bind("ctrl+s>w", "session.switch")
rex.bind("ctrl+s>alt+n", "session.next")
rex.bind("ctrl+s>alt+p", "session.previous")
rex.bind("ctrl+s>shift+4", "session.rename")
rex.bind("ctrl+s>,", "client.tab.rename")
rex.bind("ctrl+s>n", "client.tab.next")
rex.bind("alt+n", "client.tab.next")
rex.bind("ctrl+s>p", "client.tab.previous")
rex.bind("alt+p", "client.tab.previous")
rex.bind("ctrl+s>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+h", "pane.focus", { direction = "left" })
rex.bind("ctrl+s>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+j", "pane.focus", { direction = "down" })
rex.bind("ctrl+s>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+k", "pane.focus", { direction = "up" })
rex.bind("ctrl+s>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+l", "pane.focus", { direction = "right" })
rex.bind("ctrl+s>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+s>shift+'", "pane.split", { direction = "down" })

-- Spaces and tabs: cmd+n opens a new session in the sidebar (replaces New Window); cmd+t stays New Tab (Rex default)
rex.bind("cmd+n", "session.new")

-- rex-panels (~/.config/rex/rex-panels -> ~/Dev/rex-panels)
require("rex-panels")
rex.bind("ctrl+s>f", "rex_panels_files")
rex.bind("ctrl+s>g", "rex_panels_changes")
