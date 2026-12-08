-- #######################################################################################
-- HYPRLAND CONFIG (Lua)
-- Migrated from hyprland.conf to the new Lua config (hyprlang -> lua, deprecated since 0.55).
-- Docs: https://wiki.hypr.land/Configuring/
--
-- NOTE: Hyprland loads THIS file (hyprland.lua) if it exists; otherwise it falls back to
-- hyprland.conf. The old hyprland.conf has been left in place as a fallback: to revert,
-- just rename or remove this file.
-- #######################################################################################


----------------------------------------------------------------------------------------
-- VARIABLES (were $vars in hyprlang; now just Lua locals)
----------------------------------------------------------------------------------------
local terminal    = "kitty"
local fileManager = "nautilus"
local menu        = "wofi --show drun"
local mainMod     = "SUPER" -- "Windows" key as main modifier

-- Colours of the active theme; switch with `theme <name>`
local theme = dofile(os.getenv("HOME") .. "/.config/themes/current/hyprland.lua")


----------------------------------------------------------------------------------------
-- MONITORS -- https://wiki.hypr.land/Configuring/Core/Monitors/
----------------------------------------------------------------------------------------
hl.monitor({ output = "eDP-1", mode = "1920x1080@60", position = "1920x0", scale = 1 })
hl.monitor({ output = "DP-1",  mode = "1920x1080@60", position = "0x0",    scale = 1 })

-- Bind workspaces to monitors (was `workspace = N, monitor:X`)
hl.workspace_rule({ workspace = "1",  monitor = "eDP-1" })
hl.workspace_rule({ workspace = "2",  monitor = "eDP-1" })
hl.workspace_rule({ workspace = "3",  monitor = "eDP-1" })
hl.workspace_rule({ workspace = "4",  monitor = "eDP-1" })
hl.workspace_rule({ workspace = "5",  monitor = "eDP-1" })

hl.workspace_rule({ workspace = "6",  monitor = "DP-1" })
hl.workspace_rule({ workspace = "7",  monitor = "DP-1" })
hl.workspace_rule({ workspace = "8",  monitor = "DP-1" })
hl.workspace_rule({ workspace = "9",  monitor = "DP-1" })
hl.workspace_rule({ workspace = "10", monitor = "DP-1" })


----------------------------------------------------------------------------------------
-- MY PROGRAMS / STARTUP EXECS
----------------------------------------------------------------------------------------
-- GTK/GTK4 theme (was `exec` -> runs on every config load, same as before)
hl.exec_cmd('gsettings set org.gnome.desktop.interface gtk-theme "' .. theme.gtk_theme .. '"')
hl.exec_cmd('gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"')


----------------------------------------------------------------------------------------
-- AUTOSTART (was `exec-once` -> runs once at startup)
-- https://wiki.hypr.land/Configuring/Core/Autostart/
----------------------------------------------------------------------------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar & swaync & hyprpaper & hypridle & hyprsunset")

    -- Fix wayland screen sharing
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)


----------------------------------------------------------------------------------------
-- ENVIRONMENT VARIABLES -- https://wiki.hypr.land/Configuring/Core/Environment-variables/
----------------------------------------------------------------------------------------
hl.env("XCURSOR_SIZE",   "24")
hl.env("HYPRCURSOR_SIZE", "24")


----------------------------------------------------------------------------------------
-- LOOK AND FEEL, INPUT, MISC (was the general/decoration/input/misc/master sections)
-- https://wiki.hypr.land/Configuring/Core/Config-options/
----------------------------------------------------------------------------------------
hl.config({
    general = {
        gaps_in    = 4,
        gaps_out   = 6,
        border_size = 0,

        -- Set to true to enable resizing windows by clicking and dragging on borders/gaps
        resize_on_border = false,

        -- See https://wiki.hypr.land/Configuring/Extra/Tearing/ before turning this on
        allow_tearing = false,

        layout = "dwindle",

        col = {
            active_border   = theme.active_border,
            inactive_border = theme.inactive_border,
        },
    },

    decoration = {
        rounding = 0,

        -- Transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = theme.shadow,
        },

        blur = {
            enabled  = true,
            size     = 3,
            passes   = 4,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    -- Dwindle layout -- https://wiki.hypr.land/Configuring/Layouts/Dwindle-layout/
    -- dwindle = {
    --     pseudotile     = true, -- Master switch for pseudotiling (bound to mainMod + P below)
    --     preserve_split = true, -- You probably want this
    -- },

    -- Master layout -- https://wiki.hypr.land/Configuring/Layouts/Master-layout/
    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true, -- Disables the random hyprland logo / anime girl background. :(
    },

    input = {
        kb_layout  = "us",
        kb_variant = "intl",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification

        touchpad = {
            natural_scroll = false,
        },
    },

    -- Gestures -- https://wiki.hypr.land/Configuring/Core/Binds/Gestures/
    -- (The old global `gestures { workspace_swipe }` block is gone. Define swipes with
    --  hl.gesture({ ... }) if you want them, e.g.:)
    -- hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
})


----------------------------------------------------------------------------------------
-- PER-DEVICE INPUT CONFIG -- https://wiki.hypr.land/Configuring/Core/Devices/
----------------------------------------------------------------------------------------
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


----------------------------------------------------------------------------------------
-- ANIMATIONS -- https://wiki.hypr.land/Configuring/Core/Animations/
----------------------------------------------------------------------------------------
hl.curve("easeOutQuint",   { type = "bezier", points = { { 0.23, 1 },   { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear",         { type = "bezier", points = { { 0, 0 },      { 1, 1 } } })
hl.curve("almostLinear",   { type = "bezier", points = { { 0.5, 0.5 },  { 0.75, 1.0 } } })
hl.curve("quick",          { type = "bezier", points = { { 0.15, 0 },   { 0.1, 1 } } })

hl.animation({ leaf = "global",         enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",         enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",        enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",      enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",     enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",         enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",        enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",           enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",         enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",       enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",      enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",   enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut",  enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",     enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",   enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut",  enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })


----------------------------------------------------------------------------------------
-- KEYBINDINGS -- https://wiki.hypr.land/Configuring/Core/Binds/
----------------------------------------------------------------------------------------
hl.bind(mainMod .. " + T",     hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q",     hl.dsp.window.close())
hl.bind(mainMod .. " + E",     hl.dsp.exit())
hl.bind(mainMod .. " + N",     hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V",     hl.dsp.window.float())
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd(menu))

-- NOTE: the original config used an *undefined* $SUPER_SHIFT variable for these 4 binds.
-- Translated to the evident intent: SUPER + SHIFT. Adjust if that wasn't the intention.
hl.bind("SUPER + SHIFT + l", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("hyprctl keyword monitor DP-1, disable"))
hl.bind("SUPER + SHIFT + E", hl.dsp.exec_cmd("hyprctl keyword monitor DP-1, enable"))

hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd("bash -ic 'pkill -x hyprpaper 2>/dev/null || true; sleep 0.25; hyprpaper &'"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("bash -ic 'pkill -x waybar 2>/dev/null || true; sleep 0.2; waybar &'"))

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())

hl.bind("print",         hl.dsp.exec_cmd("hyprshot -m region -o " .. os.getenv("HOME") .. "/Pictures/Screenshots"))
hl.bind("SHIFT + print", hl.dsp.exec_cmd("hyprshot -m window -o " .. os.getenv("HOME") .. "/Pictures/Screenshots"))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("zen-browser"))

hl.bind(mainMod .. " + P", hl.dsp.window.pseudo()) -- dwindle
-- hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle

-- Move focus with mainMod + hjkl
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "d" }))

-- Switch workspaces with mainMod + [0-9]
for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = tostring(i) }))
end
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = "10" }))

-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 9 do
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = tostring(i), follow = true }))
end
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = "10", follow = true }))

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness (repeat + works while locked)
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),   { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),   { repeating = true, locked = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),   { repeating = true, locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s 10%+"),                         { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"),                         { repeating = true, locked = true })

-- Requires playerctl (works while locked)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- hyprwhspr - Toggle mode (added by hyprwhspr setup): press once to start, again to stop
hl.bind("SUPER + ALT + D", hl.dsp.exec_cmd("/usr/lib/hyprwhspr/config/hyprland/hyprwhspr-tray.sh record"),
    { description = "Speech-to-text" })


----------------------------------------------------------------------------------------
-- WINDOW RULES -- https://wiki.hypr.land/Configuring/Core/Rules/Window-rules/
----------------------------------------------------------------------------------------
-- Fix some dragging issues with XWayland
hl.window_rule({ match = { xwayland = true }, no_initial_focus = true })

-- Ignore maximize requests from apps (uncomment if you like):
-- hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- "Smart gaps" / "No gaps when only" (uncomment to use):
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, border_size = 0 })
-- hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, rounding = 0 })
-- hl.window_rule({ match = { float = false, workspace = "f[1]" },   border_size = 0 })
-- hl.window_rule({ match = { float = false, workspace = "f[1]" },   rounding = 0 })
