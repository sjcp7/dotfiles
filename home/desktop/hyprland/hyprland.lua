-- Hyprland, with windows on a horizontal strip you scroll through.
-- Keep the shortcuts in step with ../sway.nix. Colours come from Stylix.

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

hl.config({
    general = {
        layout = "scrolling",
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
    },
    scrolling = {
        column_width = 0.5,
        fullscreen_on_one_column = true,
    },

    -- A VM draws much of this on the CPU, so keep it plain.
    decoration = {
        rounding = 4,
        blur = { enabled = false },
        shadow = { enabled = false },
    },
    animations = { enabled = false },

    input = {
        kb_layout = "us",
        kb_variant = "altgr-intl",
        follow_mouse = 1,
    },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        force_default_wallpaper = 0,
    },
})

local mod = "SUPER"
local function run(keys, command)
    hl.bind(mod .. " + " .. keys, hl.dsp.exec_cmd(command))
end

-- Programs
run("Return", "ghostty")
run("SHIFT + Return", "foot") -- backup terminal: works without 3D
run("D", "fuzzel")
run("B", "xdg-open https://")
run("E", "foot yazi")
run("A", "foot wiremix")
run("SHIFT + S", "screenshot")
run("SHIFT + E", "hyprctl dispatch 'hl.dsp.exit()'")

-- Windows
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + R", hl.dsp.layout("colresize +conf")) -- next column width

-- Focus with h j k l, move with Shift. Super Ctrl h/l stacks a window into
-- the column next to it, or takes it out again.
hl.bind(mod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + SHIFT + H", hl.dsp.layout("swapcol l"))
hl.bind(mod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(mod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mod .. " + SHIFT + L", hl.dsp.layout("swapcol r"))
hl.bind(mod .. " + CTRL + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mod .. " + CTRL + L", hl.dsp.window.move({ direction = "right" }))

-- Workspaces
for i = 1, 9 do
    hl.bind(mod .. " + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- Mouse: drag with Super held
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
