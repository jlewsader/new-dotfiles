-- Programs
local terminal = "kitty"
local fileManager = terminal .. " -e yazi"
local runner = "wofi --show run"
local browser = "firefox"
local editor = terminal .. " -e nvim"

-- Modifiers
local mainMod = "SUPER"
local secondMod = "SUPER + SHIFT"

-- Utilities & System
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("rofi-rbw"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy"))
hl.bind(secondMod .. " + O", hl.dsp.exec_cmd('grim -g "$(slurp)" - | tesseract - - | wl-copy'))
hl.bind(mainMod .. " + Delete", hl.dsp.exec_cmd("makoctl dismiss"))
hl.bind(secondMod .. " + Delete", hl.dsp.exec_cmd("makoctl dismiss --all"))
hl.bind("Print", hl.dsp.exec_cmd(home .. "/.local/bin/rishot"))
hl.bind(secondMod .. " + M", hl.dsp.exec_cmd("~/.local/bin/hypr-mirror-toggle"))

-- Session
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(
	secondMod .. " + Escape",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("hyprlock"))
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("systemctl suspend"))
hl.bind("XF86PowerOff", hl.dsp.exec_cmd("systemctl suspend"))

-- Launchers
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(editor))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(home .. "/.local/bin/wofi-spotlight"))
hl.bind("XF86Search", hl.dsp.exec_cmd(home .. "/.local/bin/wofi-spotlight"))
hl.bind(secondMod .. " + Space", hl.dsp.exec_cmd(runner))

-- Window & Layout Toggles
hl.bind(secondMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = "maximized" }))

-- Focus & Movement
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

hl.bind("ALT + tab", hl.dsp.focus({ last = true }))
hl.bind("ALT + SHIFT + tab", hl.dsp.exec_cmd("~/.local/bin/wofi-window-switch"))

hl.bind(mainMod .. " + tab", function()
	local ws = hl.get_active_workspace()
	local current_id = (ws and ws.id) or 1
	if current_id >= 1 and current_id < 5 then
		hl.dispatch(hl.dsp.focus({ workspace = current_id + 1 }))
	end
end) -- Cycle workspaces 1–5 (stops at 5)

hl.bind(secondMod .. " + tab", function()
	local ws = hl.get_active_workspace()
	local current_id = (ws and ws.id) or 1
	if current_id > 1 and current_id <= 5 then
		hl.dispatch(hl.dsp.focus({ workspace = current_id - 1 }))
	end
end) -- Cycle backward workspaces 5–1 (stops at 1)

hl.bind(secondMod .. " + R", hl.dsp.exec_cmd("~/.local/bin/wofi-rename-workspace"))

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(secondMod .. " + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(secondMod .. " + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(secondMod .. " + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(secondMod .. " + J", hl.dsp.window.move({ direction = "down" }))

-- Resize Submap
hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
	hl.bind("right", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
	hl.bind("left", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
	hl.bind("up", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })
	hl.bind("down", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
	hl.bind("L", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
	hl.bind("H", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })
	hl.bind("J", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
	hl.bind("escape", hl.dsp.submap("reset"))
end)

-- Workspaces
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(secondMod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(secondMod .. " + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Mouse Drag
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })

-- Multimedia & Hardware Keys
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd(
		"swayosd-client --output-volume raise && eww update vol_val=$(~/.config/eww/scripts/cc-info vol-get)"
	),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd(
		"swayosd-client --output-volume lower && eww update vol_val=$(~/.config/eww/scripts/cc-info vol-get)"
	),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd(
		"swayosd-client --output-volume mute-toggle && eww update vol_val=$(~/.config/eww/scripts/cc-info vol-get)"
	),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd("swayosd-client --brightness raise && eww update bri_val=$(~/.config/eww/scripts/cc-info bri-get)"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd("swayosd-client --brightness lower && eww update bri_val=$(~/.config/eww/scripts/cc-info bri-get)"),
	{ locked = true, repeating = true }
)

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind(mainMod .. " + Backslash", hl.dsp.exec_cmd("~/.local/bin/toggle-layout")) -- Toggle Scrolling / Master layout

-- -- Layout toggle (Scrolling <-> Master)
-- local layouts = { "scrolling", "master" }
-- local current_layout_idx = 1
--
-- hl.bind(mainMod .. " + Backslash", function()
-- 	current_layout_idx = (current_layout_idx % #layouts) + 1
-- 	local next_layout = layouts[current_layout_idx]
-- 	hl.config({ general = { layout = next_layout } })
-- 	hl.exec_cmd(string.format('notify-send -t 1500 "Hyprland Layout" "Switched to %s"', next_layout))
-- end) -- Toggle Scrolling / Master layout

-- Promote active window to Master
hl.bind(secondMod .. " + Return", hl.dsp.layout("swapwithmaster master")) -- Promote active window to master
