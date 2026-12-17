--!strict
-- OmniWM script config, managed by chezmoi. Loaded beside settings.luau; saving it reloads it.
-- Docs: https://omniwm.app/config/init-luau/

-- Numi lives in scratchpad 2 (Hyper+C, app rule in settings.luau), but a scratchpad
-- only shows a window that exists. Open Numi once, a few seconds after OmniWM loads
-- this file (at login, or on a reload), unless its window is already there.
-- A one-shot timer: it fires once and is gone.
local NUMI = "com.dmitrynikolaev.numi"
local hideNextNumiWindow = false

omniwm.timer({ afterSeconds = 3 }, function(ctx)
    for _, window in ctx.windows or {} do
        if window.bundleId == NUMI then
            return
        end
    end
    hideNextNumiWindow = true
    omniwm.openApp(NUMI)
end, { reads = { "windows" } })

-- Size every Numi window as a small centred panel (it floats in its scratchpad, but
-- otherwise keeps the half-screen size it had when tiled). Built-in display: 1440x870.
-- Then park the window that launch opens, so Numi starts hidden in its scratchpad.
-- The parking only acts once, after the timer opened Numi.
omniwm.on("window.open", function(e: ConfigWindowEdge)
    local id = e.id
    -- The scratchpad rule floats the window just after it opens, so size it a moment later.
    omniwm.timer({ afterSeconds = 1 }, function()
        omniwm.dispatch("window", "set-floating-frame", id, { x = 460, y = 225, width = 520, height = 420 })
    end)
    if hideNextNumiWindow then
        hideNextNumiWindow = false
        omniwm.dispatch(omniwm.cmd.scratchpad("toggle", 2))
    end
end, { filter = { bundleId = NUMI } })

-- Horde lives in scratchpad 3 (Hyper+A, app rule in settings.luau). Open it once,
-- a few seconds after OmniWM loads this file, unless its window is already there.
local HORDE = "com.allank.horde"
local hideNextHordeWindow = false

omniwm.timer({ afterSeconds = 3 }, function(ctx)
    for _, window in ctx.windows or {} do
        if window.bundleId == HORDE then
            return
        end
    end
    hideNextHordeWindow = true
    omniwm.openApp(HORDE)
end, { reads = { "windows" } })

-- Park the window that launch opens, so Horde starts hidden in its scratchpad.
omniwm.on("window.open", function()
    if hideNextHordeWindow then
        hideNextHordeWindow = false
        omniwm.dispatch(omniwm.cmd.scratchpad("toggle", 3))
    end
end, { filter = { bundleId = HORDE } })
