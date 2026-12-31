-- Copy the lines you want into ~/.config/hypr/bindings.lua.
-- Change the chords if your keymap already uses them.
o.bind("SUPER + ALT + O", "Open Lookscreen", "lookscreen")
o.bind("SUPER + ALT + ESCAPE", "Stop Lookscreen", "lookscreen --stop")

hl.window_rule({
    name = "lookscreen-bar",
    match = { title = "^Lookscreen$" },
    float = true,
    pin = true,
    move = { "monitor_w * 0.5 - window_w * 0.5", 40 },
})
hl.window_rule({
    name = "lookscreen-annotations",
    match = { title = "^Lookscreen Overlay$" },
    float = true,
    no_focus = true,
    no_initial_focus = true,
    move = { 0, 0 },
    size = { "monitor_w", "monitor_h" },
})
-- They have a round edge of their own, and blur would cover the whole screen.
hl.window_rule({
    name = "lookscreen-plain",
    match = { title = "^Lookscreen( Overlay)?$" },
    border_size = 0,
    no_shadow = true,
    no_blur = true,
})
