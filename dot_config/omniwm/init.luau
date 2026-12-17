--!strict
-- OmniWM script config, managed by chezmoi. Loaded beside settings.luau; saving it reloads it.
-- Docs: https://omniwm.app/config/init-luau/

-- Numi lives in scratchpad 2 (Hyper+C, app rule in settings.luau), but a scratchpad
-- only shows a window that exists. Open Numi once, a few seconds after OmniWM loads
-- this file (at login, or on a reload), unless its window is already there.
-- A one-shot timer: it fires once and is gone.
local NUMI = "com.dmitrynikolaev.numi"

omniwm.timer({ afterSeconds = 3 }, function(ctx)
    for _, window in ctx.windows or {} do
        if window.bundleId == NUMI then
            return
        end
    end
    omniwm.openApp(NUMI)
end, { reads = { "windows" } })
