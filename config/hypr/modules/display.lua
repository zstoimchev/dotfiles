-- Fallback for external displays
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
})

-- Zenbook built-in display
hl.monitor({
    output = "eDP-1",
    mode = "2880x1800@90",
    position = "0x0",
    scale = 1.5,
})

-- Dell external monitor above the laptop
hl.monitor({
    output = "desc:Dell Inc. DELL S2721DS",
    mode = "2560x1440@59.95",
    position = "-320x-1440",
    scale = 1,
})

-- IFC Projector
hl.monitor({
    output = "desc:IFC Projector 0x01010101",
    mode = "1920x1080@60",
    position = "auto",
    scale = 1,
})
