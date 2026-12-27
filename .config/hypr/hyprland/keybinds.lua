require("hyprland.functions")
--require("hyprland.variables")
--if is_file_exists(HOME .. "/.config/hypr/custom/variables.lua") then
--    require("custom.variables")
--end
local mainMod = "SUPER + "


-- Move/Resize with mainMod + LMB/MMB -- Resize mainMod + RMB
-- Touchpad Binds see https://wiki.hypr.land/Configuring/Basics/Binds/#touchpad
hl.bind(mainMod .. "mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Window: Move"})
hl.bind(mainMod .. "mouse:274", hl.dsp.window.drag(), { mouse = true })--, description = "Window: Move"})
hl.bind(mainMod .. "mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Window: Resize" })


for i = 1, 4 do
    local arrowkey = { "h", "l", "k", "j" }
    local focusdir = { "left", "right", "up", "down" }
    hl.bind(mainMod .. arrowkey[i],
        hl.dsp.focus({ direction = focusdir[i] }),
        { description = "Focus: Move " .. arrowkey[i] })
    hl.bind(mainMod .. "SHIFT + " .. arrowkey[i],
        hl.dsp.window.move({ direction = focusdir[i] }),
        { description = "Window: Move " .. arrowkey[i] })
end
for i = 1, 2 do
    local arrowkey = { "BracketLeft", "BracketRight" }
    local focusdir = { "left", "right" }
    hl.bind(mainMod .. arrowkey[i],
        hl.dsp.focus({ direction = focusdir[i] }),
        { description = "Window: Move " .. arrowkey[i] })
end

-- Workspace Focus / Send to
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. key,
        hl.dsp.focus({ workspace = i }),
        { description = "Focus: Move to workspace " .. i })
    hl.bind(mainMod .. "SHIFT + " .. key,
        hl.dsp.window.move({ workspace = i, follow = false }),
        { description = "Window: Send to workspace " .. i })
end

hl.bind(mainMod .. "Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. "W", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. "E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. "R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. "A", hl.dsp.exec_cmd(codeEditor))
hl.bind(mainMod .. "S", hl.dsp.exec_cmd(textEditor))
hl.bind(mainMod .. "D", hl.dsp.exec_cmd(volumeMixer))

hl.bind(mainMod .. "ALT + O", hl.dsp.exec_cmd(colorpicker))


-- # Example binds, see https://wiki.hypr.land/Configuring/Binds/ for more

hl.bind(mainMod .. "C", hl.dsp.window.close(), { description = "Window: Close" })
hl.bind("SUPER + SHIFT + ALT + C", hl.dsp.exec_cmd("hyprctl kill"), { description = "Window: Forcefully zap a window" })

hl.bind(mainMod .. "ALT + H", hl.dsp.layout("splitratio -0.1"), { repeating = true })
hl.bind(mainMod .. "ALT + L", hl.dsp.layout("splitratio +0.1"), { repeating = true })

hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())


hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e+1" }))


hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), {description = ""})
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), {description = ""})
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), {description = ""})
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), {description = ""})
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), {description = ""})
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), {description = ""})

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { description = "next" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { description = "pause" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { description = "play" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { description = "previous" })

hl.bind(mainMod .. "SHIFT + S", hl.dsp.exec_cmd("hyprshot -m window"), { description = "Screenshots a Window" })
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m output"), { description = "Screenshots a Monitor" })
hl.bind(mainMod .. "ALT + S", hl.dsp.exec_cmd("hyprshot -m region"), { description = "Screenshots a Region" })
