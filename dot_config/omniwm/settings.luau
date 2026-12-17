--!strict
-- OmniWM settings, managed by chezmoi. Only the keys below are set; omitted keys use OmniWM defaults.
-- Lists (workspaces, hotkeys, appRules) are the whole saved list, so anything not listed is unassigned.
-- Changes made in the OmniWM Settings window are written back here; commit them or `chezmoi apply` overwrites them.
-- Docs: https://omniwm.app/config/configuration/
local settings: OmniWMSettings = {
    -- OmniWM provides Hyper: holding Caps Lock acts as Control+Option+Command (needs
    -- Input Monitoring). A quick tap (<0.3s) toggles Caps Lock; OmniWM has no option to
    -- change that, Hyperkey.app or Karabiner would be needed for tap-to-Escape.
    -- Keep Shift out of Hyper: Hyper+Shift is the "move" variant of each binding.
    -- If Hyper included Shift, Settings would show Hyper+1 for both switch and move.
    general = {
        systemHyperTrigger = "Caps Lock",
        hyperKeyModifiers = "Control+Option+Command",
        defaultLayoutType = "dwindle",
        workspaceAutoBackAndForth = true,
        ipcEnabled = true, -- lets omniwmctl query and control OmniWM
    },
    -- Aerospace: inner 2, outer 0
    gaps = {
        size = 2.0,
        outer = {
            top = 0.0,
            bottom = 0.0,
            left = 0.0,
            right = 0.0,
        },
    },
    -- Active window border: Monokai Pro Machine yellow (#FFD76D) to match Ghostty
    borders = {
        enabled = true,
        width = 1.0,
        color = {
            red = 1.0,
            green = 0.843,
            blue = 0.427,
            alpha = 0.9,
        },
    },
    -- No workspace bar; the menu bar item shows the focused workspace instead (e.g. "T")
    workspaceBar = {
        enabled = false,
    },
    statusBar = {
        showWorkspaceName = true,
        showIcon = false,
    },
    -- Clipboard history lives in the command palette (Clipboard mode, replaces Alfred)
    clipboard = {
        historyEnabled = true,
    },
    -- One search box over windows, apps, commands and files; results show on open (so Clipboard lists history before typing)
    -- searchedModes leaves out Files: after typing, unified search holds Enter until
    -- every async search (Apps, Files) answers, and Files (Spotlight) is slow, so Enter
    -- looked dead. Files mode has its own key, Command+Shift+Space.
    -- Unified search: one box over windows, apps and commands. Mode keys (Cmd+1-6) do
    -- nothing here, so Files and Clipboard have their own keys (hotkeys below).
    commandPalette = {
        unifiedSearch = true,
        openExpanded = true,
        searchedModes = { "windows", "applications", "commands" },
    },
    -- Launcher entries show up in the palette (Launcher mode, or unified search)
    launcher = {
        entries = {
            { id = "E3F2415A-07C5-42AA-A7D8-6FBA5676C37C", name = "Strip clipboard formatting", keywords = "plain paste", kind = "command", command = "pbpaste | pbcopy", terminal = "background" },
        },
    },
    -- Blur (backgroundEffect) only shows when opacity is below 1.0
    quakeTerminal = {
        opacity = 0.9,
    },
    scratchpads = {
        labels = {
            ["1"] = "pad",
            ["2"] = "calc",
            ["3"] = "horde",
        },
    },

    -- Workspace names are positive integers; letters live in displayName.
    -- Letter workspaces start at 10. Hotkey ids are zero-based, so workspace 10 = switchWorkspace.9
    --   B=10  E=11  F=12  M=13  N=14  T=15
    workspaces = {
        -- Mail and Calendar
        {
            id = "AD36F001-C57E-41A5-AC1D-DF5249D007F0",
            name = "1",
            layoutType = "niri",
            monitorAssignment = { type = "main" },
        },
        -- Socials: Slack, Telegram, Discord, WhatsApp
        {
            id = "454CECD4-5E9D-4ED1-95D7-979D48817F5F",
            name = "2",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        -- Work: Jira
        {
            id = "BEB842B5-E894-4791-9FD1-397C3CDD3538",
            name = "3",
            layoutType = "dwindle",
            monitorAssignment = { type = "main" },
        },
        {
            id = "248AA883-2261-4D45-943C-79C0E46A232B",
            name = "4",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "8B8C45D6-CE9E-41D9-BD50-BE4989D5E3DE",
            name = "5",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "5953F2BF-A378-4266-91B2-287174C4FA4D",
            name = "6",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "A7D5E104-6985-4516-8ED5-07F144F2A33D",
            name = "7",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "0E18F6B0-345A-4078-8B21-33641F07A861",
            name = "8",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        {
            id = "8D4D711C-2B2F-4FEC-86BF-FA952037738A",
            name = "9",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        -- Browser: Brave, Chrome
        {
            id = "780FF83F-6534-433B-BA4A-82538E30EC8B",
            name = "10",
            displayName = "B",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        -- External monitor
        {
            id = "153337F1-9875-404F-92ED-C49F519988F8",
            name = "11",
            displayName = "E",
            layoutType = "default",
            monitorAssignment = { type = "secondary" },
        },
        -- Finder
        {
            id = "8CDF67AA-F892-40FE-AE59-06B2979E57A0",
            name = "12",
            displayName = "F",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        -- Music: Spotify
        {
            id = "FE0530BD-0800-4979-9476-FF0D1D66A2A4",
            name = "13",
            displayName = "M",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        -- Notes: Obsidian
        {
            id = "3A49CE3E-0FE9-4167-B1F8-171339934C97",
            name = "14",
            displayName = "N",
            layoutType = "default",
            monitorAssignment = { type = "main" },
        },
        -- Terminal: Ghostty
        {
            id = "3919E41A-E6A9-4784-B76F-D02FBCB5F5A6",
            name = "15",
            displayName = "T",
            layoutType = "dwindle",
            monitorAssignment = { type = "main" },
        },
    },

    -- Hyper = Control+Option+Command (hold Caps Lock)
    hotkeys = {
        { id = "toggleWorkspaceLayout", binding = "Control+Option+Command+Slash" }, -- Dwindle <-> Niri
        { id = "toggleFullscreen", binding = "Control+Option+Command+Comma" }, -- fill the workspace (either layout)
        { id = "cycleSizeForward", binding = "Control+Option+Command+Period" }, -- Niri: column width 1/3 -> 1/2 -> 2/3
        { id = "toggleFloatingFocus", binding = "Control+Option+Shift+Command+Comma" }, -- jump to floating windows (Preview, prefs); press again to return
        { id = "balanceSizes", binding = "Control+Option+Command+0" },
        { id = "focus.left", binding = "Control+Option+Command+H" },
        { id = "focus.down", binding = "Control+Option+Command+J" },
        { id = "focus.up", binding = "Control+Option+Command+K" },
        { id = "focus.right", binding = "Control+Option+Command+L" },
        { id = "move.left", binding = "Control+Option+Shift+Command+H" },
        { id = "move.down", binding = "Control+Option+Shift+Command+J" },
        { id = "move.up", binding = "Control+Option+Shift+Command+K" },
        { id = "move.right", binding = "Control+Option+Shift+Command+L" },
        { id = "resizeFocusedWindow.shrink", binding = "Control+Option+Command+Minus" },
        { id = "resizeFocusedWindow.grow", binding = "Control+Option+Command+Equal" },
        { id = "resizeContainerPrimarySpan.shrink", binding = "Control+Option+Shift+Command+Minus" },
        { id = "resizeContainerPrimarySpan.grow", binding = "Control+Option+Shift+Command+Equal" },
        { id = "switchWorkspace.0", binding = "Control+Option+Command+1" },
        { id = "switchWorkspace.1", binding = "Control+Option+Command+2" },
        { id = "switchWorkspace.2", binding = "Control+Option+Command+3" },
        { id = "switchWorkspace.3", binding = "Control+Option+Command+4" },
        { id = "switchWorkspace.4", binding = "Control+Option+Command+5" },
        { id = "switchWorkspace.5", binding = "Control+Option+Command+6" },
        { id = "switchWorkspace.6", binding = "Control+Option+Command+7" },
        { id = "switchWorkspace.7", binding = "Control+Option+Command+8" },
        { id = "switchWorkspace.8", binding = "Control+Option+Command+9" },
        { id = "moveToWorkspace.0", binding = "Control+Option+Shift+Command+1" },
        { id = "moveToWorkspace.1", binding = "Control+Option+Shift+Command+2" },
        { id = "moveToWorkspace.2", binding = "Control+Option+Shift+Command+3" },
        { id = "moveToWorkspace.3", binding = "Control+Option+Shift+Command+4" },
        { id = "moveToWorkspace.4", binding = "Control+Option+Shift+Command+5" },
        { id = "moveToWorkspace.5", binding = "Control+Option+Shift+Command+6" },
        { id = "moveToWorkspace.6", binding = "Control+Option+Shift+Command+7" },
        { id = "moveToWorkspace.7", binding = "Control+Option+Shift+Command+8" },
        { id = "moveToWorkspace.8", binding = "Control+Option+Shift+Command+9" },
        { id = "switchWorkspace.9", binding = "Control+Option+Command+B" }, -- B
        { id = "switchWorkspace.10", binding = "Control+Option+Command+E" }, -- E
        { id = "switchWorkspace.11", binding = "Control+Option+Command+F" }, -- F
        { id = "switchWorkspace.12", binding = "Control+Option+Command+M" }, -- M
        { id = "switchWorkspace.13", binding = "Control+Option+Command+N" }, -- N
        { id = "switchWorkspace.14", binding = "Control+Option+Command+T" }, -- T
        { id = "moveToWorkspace.9", binding = "Control+Option+Shift+Command+B" }, -- B
        { id = "moveToWorkspace.10", binding = "Control+Option+Shift+Command+E" }, -- E
        { id = "moveToWorkspace.11", binding = "Control+Option+Shift+Command+F" }, -- F
        { id = "moveToWorkspace.12", binding = "Control+Option+Shift+Command+M" }, -- M
        { id = "moveToWorkspace.13", binding = "Control+Option+Shift+Command+N" }, -- N
        { id = "moveToWorkspace.14", binding = "Control+Option+Shift+Command+T" }, -- T
        { id = "workspaceBackAndForth", binding = "Control+Option+Command+Tab" },
        { id = "moveWorkspaceToMonitor.right", binding = "Control+Option+Shift+Command+Tab" }, -- no wrap-around; switch to .left if the external sits left
        { id = "toggleQuakeTerminal", binding = "Control+Option+Command+Grave" },
        { id = "toggleScratchpad.1", binding = "Control+Option+Command+S" },
        { id = "assignFocusedWindowToScratchpad.1", binding = "Control+Option+Shift+Command+S" }, -- press again to return the window to the layout
        { id = "toggleScratchpad.2", binding = "Control+Option+Command+C" }, -- Numi calculator (app rule below)
        { id = "toggleScratchpad.3", binding = "Control+Option+Command+A" }, -- Horde
        { id = "openCommandPalette", binding = "Command+Space" }, -- was Alfred's key; fall back to Control+Option+Command+Space if rejected
        { id = "openCommandPalette.clipboard", binding = "Command+Option+V" }, -- was Alfred's clipboard key; Shift+Enter pastes, row menu has Paste Without Formatting
        { id = "openCommandPalette.files", binding = "Command+Shift+Space" }, -- Files mode (not in unified search; mode keys like Cmd+6 do nothing there)
        { id = "toggleOverview", binding = "Control+Option+Command+O" },
    },

    -- assignToWorkspace takes the numeric workspace name
    appRules = {
        { bundleId = "com.tinyspeck.slackmacgap", assignToWorkspace = "2" },
        { bundleId = "ru.keepcoder.Telegram", assignToWorkspace = "2" },
        { bundleId = "com.hnc.Discord", assignToWorkspace = "2" },
        { bundleId = "net.whatsapp.WhatsApp", assignToWorkspace = "2" },
        { bundleId = "com.mitchellh.ghostty", assignToWorkspace = "15" }, -- T
        { bundleId = "com.spotify.client", assignToWorkspace = "13" }, -- M
        { bundleId = "md.Obsidian", assignToWorkspace = "14" }, -- N
        { bundleId = "com.apple.Preview", layout = "float" },
        { bundleId = "com.dmitrynikolaev.numi", scratchpad = 2 }, -- calculator, toggled with Hyper+C
        { bundleId = "com.allank.horde", scratchpad = 3 }, -- Horde, toggled with Hyper+A
    },
}
return settings
