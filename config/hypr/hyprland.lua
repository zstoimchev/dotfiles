require("modules.input")
require("modules.appearance")
require("modules.bindings")
require("modules.autostart")

-- Keep the screen awake for any fullscreen app, including paused video.
hl.window_rule({
    name = "fullscreen-keep-awake",
    match = { class = ".*" },
    idle_inhibit = "fullscreen",
})

-- Use only one display configuration. Switch to DMS only after it
-- generates monitor rules in ~/.config/hypr/dms/outputs.lua.
local use_dms_displays = false
if use_dms_displays then
    require("dms.outputs")
else
    require("modules.display")
end
