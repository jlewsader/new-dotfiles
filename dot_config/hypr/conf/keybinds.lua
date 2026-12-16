-- ============================================================================
-- Variables & Modifiers
-- ============================================================================
local home = os.getenv("HOME")
local terminal = "kitty"
local fileManager = "thunar"
local runner = "wofi --show run"
local browser = "firefox"
local editor = terminal .. " -e nvim"

local mainMod = "SUPER"
local secondMod = "SUPER + SHIFT"
local subMod = "CTRL + SHIFT + ALT"

-- ============================================================================
-- Applications & Launchers
-- ============================================================================
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal)) -- Open terminal (Kitty)
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd("~/.local/bin/wofi-keybinds")) -- Open wofi keybinds search
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser)) -- Open web browser (Firefox)
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager)) -- Open file manager (Yazi)
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(editor)) -- Open editor (Neovim)
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(home .. "/.local/bin/wofi-spotlight")) -- Open app launcher (Wofi Spotlight)
hl.bind("XF86Search", hl.dsp.exec_cmd(home .. "/.local/bin/wofi-spotlight")) -- Open app launcher (Search key)
hl.bind(secondMod .. " + Space", hl.dsp.exec_cmd(runner)) -- Open command runner (Wofi Run)

-- ============================================================================
-- Window Management & Layout
-- ============================================================================
hl.bind(mainMod .. " + Q", hl.dsp.window.close()) -- Close active window
hl.bind(mainMod .. " + semicolon", hl.dsp.exec_cmd("~/.local/bin/toggle-layout")) -- Toggle Scrolling / Master layout
hl.bind(mainMod .. " + M", hl.dsp.layout("swapwithmaster master")) -- Promote active window to Master
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true }) -- Drag / move window with mouse
hl.bind(secondMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

-- ============================================================================
-- Focus & Window Movement
-- ============================================================================
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd("snappy-switcher next --mod super")) -- Window Switcher (Global)
hl.bind("ALT + Tab", hl.dsp.exec_cmd("snappy-switcher next --workspace --mod alt")) -- Window Switcher (Workspace)
hl.bind("ALT + SHIFT + tab", hl.dsp.exec_cmd("~/.local/bin/wofi-window-switch")) -- Searchable window switcher

-- Focus direction (Arrows & Vim keys)
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" })) -- Focus window left
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" })) -- Focus window right
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" })) -- Focus window up
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" })) -- Focus window down
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" })) -- Focus window left (Vim)
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" })) -- Focus window right (Vim)
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" })) -- Focus window up (Vim)
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" })) -- Focus window down (Vim)

-- Move window direction (Arrows & Vim keys)
hl.bind(secondMod .. " + left", hl.dsp.window.move({ direction = "left" })) -- Move window left
hl.bind(secondMod .. " + right", hl.dsp.window.move({ direction = "right" })) -- Move window right
hl.bind(secondMod .. " + up", hl.dsp.window.move({ direction = "up" })) -- Move window up
hl.bind(secondMod .. " + down", hl.dsp.window.move({ direction = "down" })) -- Move window down
hl.bind(secondMod .. " + H", hl.dsp.window.move({ direction = "left" })) -- Move window left (Vim)
hl.bind(secondMod .. " + L", hl.dsp.window.move({ direction = "right" })) -- Move window right (Vim)
hl.bind(secondMod .. " + K", hl.dsp.window.move({ direction = "up" })) -- Move window up (Vim)
hl.bind(secondMod .. " + J", hl.dsp.window.move({ direction = "down" })) -- Move window down (Vim)

-- ============================================================================
-- Resize Submap
-- ============================================================================
hl.bind(subMod .. " + R", hl.dsp.submap("resize")) -- Enter window resize mode
hl.define_submap("resize", function()
	hl.bind("right", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true }) -- Widen window
	hl.bind("left", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true }) -- Narrow window
	hl.bind("up", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true }) -- Increase window height
	hl.bind("down", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true }) -- Decrease window height
	hl.bind("L", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true }) -- Widen window (Vim)
	hl.bind("H", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true }) -- Narrow window (Vim)
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true }) -- Increase window height (Vim)
	hl.bind("J", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true }) -- Decrease window height (Vim)
	hl.bind("escape", hl.dsp.submap("reset")) -- Exit window resize mode
end)

-- ============================================================================
-- Workspaces
-- ============================================================================
for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i })) -- Switch to workspace 1–10
	hl.bind(secondMod .. " + " .. key, hl.dsp.window.move({ workspace = i })) -- Move active window to workspace 1–10
end

-- hl.bind(mainMod .. " + tab", function()
-- 	local ws = hl.get_active_workspace()
-- 	local current_id = (ws and ws.id) or 1
-- 	if current_id >= 1 and current_id < 5 then
-- 		hl.dispatch(hl.dsp.focus({ workspace = current_id + 1 }))
-- 	end
-- end) -- Next workspace (1–5)

hl.bind(secondMod .. " + tab", function()
	local ws = hl.get_active_workspace()
	local current_id = (ws and ws.id) or 1
	if current_id > 1 and current_id <= 5 then
		hl.dispatch(hl.dsp.focus({ workspace = current_id - 1 }))
	end
end) -- Previous workspace (5–1)

hl.bind(secondMod .. " + R", hl.dsp.exec_cmd("~/.local/bin/wofi-rename-workspace")) -- Rename active workspace
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic")) -- Toggle scratchpad (magic workspace)
hl.bind(secondMod .. " + S", hl.dsp.window.move({ workspace = "special:magic" })) -- Send active window to scratchpad

-- ============================================================================
-- Utilities, Clipboard & Screenshots
-- ============================================================================
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("rofi-rbw")) -- Open Bitwarden password picker
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy")) -- Open clipboard history
hl.bind("Print", hl.dsp.exec_cmd(home .. "/.local/bin/rishot")) -- Take screenshot (Rishot)
hl.bind(secondMod .. " + O", hl.dsp.exec_cmd('grim -g "$(slurp)" - | tesseract - - | wl-copy')) -- OCR screen region to clipboard
hl.bind(mainMod .. " + Delete", hl.dsp.exec_cmd("makoctl dismiss")) -- Dismiss latest notification
hl.bind(secondMod .. " + Delete", hl.dsp.exec_cmd("makoctl dismiss --all")) -- Dismiss all notifications
hl.bind(secondMod .. " + M", hl.dsp.exec_cmd("~/.local/bin/hypr-mirror-toggle")) -- Toggle monitor mirror mode

-- ============================================================================
-- Session & Power
-- ============================================================================
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("hyprlock")) -- Lock screen (Hyprlock)
hl.bind(
	secondMod .. " + Escape",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
) -- Exit Hyprland session
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("systemctl suspend")) -- Suspend system
hl.bind("XF86PowerOff", hl.dsp.exec_cmd("systemctl suspend")) -- Suspend system (Power button)

-- ============================================================================
-- Multimedia & Hardware Keys
-- ============================================================================
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd(
		"swayosd-client --output-volume raise && eww update vol_val=$(~/.config/eww/scripts/cc-info vol-get)"
	),
	{ locked = true, repeating = true }
) -- Volume up
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd(
		"swayosd-client --output-volume lower && eww update vol_val=$(~/.config/eww/scripts/cc-info vol-get)"
	),
	{ locked = true, repeating = true }
) -- Volume down
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd(
		"swayosd-client --output-volume mute-toggle && eww update vol_val=$(~/.config/eww/scripts/cc-info vol-get)"
	),
	{ locked = true, repeating = true }
) -- Toggle audio mute
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"),
	{ locked = true, repeating = true }
) -- Toggle microphone mute
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd("swayosd-client --brightness raise && eww update bri_val=$(~/.config/eww/scripts/cc-info bri-get)"),
	{ locked = true, repeating = true }
) -- Screen brightness up
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd("swayosd-client --brightness lower && eww update bri_val=$(~/.config/eww/scripts/cc-info bri-get)"),
	{ locked = true, repeating = true }
) -- Screen brightness down
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true }) -- Next media track
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true }) -- Pause media playback
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true }) -- Play / pause media
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true }) -- Previous media track
