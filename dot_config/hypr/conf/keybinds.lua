-- ============================================================================
-- Helper Functions
-- ============================================================================
local function enter_submap(name, title, body)
	return function()
		hl.dispatch(
			hl.dsp.exec_cmd(
				string.format(
					"notify-send -u low -t 0 -a 'submap-help' -p '%s' '%s' > /tmp/submap_notif_id",
					title,
					body
				)
			)
		)
		hl.dispatch(hl.dsp.submap(name))
	end
end

local function run_and_dismiss(cmd)
	return function()
		hl.dispatch(hl.dsp.exec_cmd('makoctl dismiss -n "$(cat /tmp/submap_notif_id 2>/dev/null)"'))
		hl.dispatch(hl.dsp.exec_cmd(cmd))
	end
end

local function exit_submap()
	return function()
		hl.dispatch(hl.dsp.exec_cmd('makoctl dismiss -n "$(cat /tmp/submap_notif_id 2>/dev/null)"'))
		hl.dispatch(hl.dsp.submap("reset"))
	end
end

-- ============================================================================
-- Variables & Modifiers
-- ============================================================================
local home = os.getenv("HOME")
local terminal = "kitty"
local fileManager = "thunar"
local runner = "wofi --show run"
local browser = "firefox"
local editor = terminal .. " -e nvim"

local mainMod = "SUPER" -- I have keyd setup to map the SPACEBAR with a 200ms delay as SUPER
local secondMod = "SUPER + SHIFT"

-- ============================================================================
-- Applications & Launchers
-- ============================================================================
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal)) -- Open terminal
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd("~/.local/bin/wofi-keybinds")) -- Open wofi keybind list
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser)) -- Open web browser
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager)) -- Open file manager
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(editor)) -- Open editor
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(home .. "/.local/bin/wofi-spotlight")) -- Open app launcher
hl.bind("XF86Search", hl.dsp.exec_cmd("nwg-drawer")) -- Open app drawer
hl.bind(secondMod .. " + Space", hl.dsp.exec_cmd(runner)) -- Open command runner

-- Toggle scratchpad with SUPER + ` (grave/tilde) — Right Alt + ` with keyd
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("scratchpad")) -- Toggle scratchpad (magic workspace)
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
hl.bind(
	mainMod .. " + R",
	enter_submap(
		"Resize",
		"Resize Windows",
		"h or  : Narrow  |  l or  : Widen\nj or  : Decrease height  |  k or  : Increase Height\n Esc: Cancel"
	),
	{ description = "Resize menu" }
)

hl.define_submap("Resize", function()
	hl.bind("right", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true }) -- Widen window
	hl.bind("left", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true }) -- Narrow window
	hl.bind("up", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true }) -- Increase window height
	hl.bind("down", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true }) -- Decrease window height
	hl.bind("L", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true }) -- Widen window (Vim)
	hl.bind("H", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true }) -- Narrow window (Vim)
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true }) -- Increase window height (Vim)
	hl.bind("J", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true }) -- Decrease window height (Vim)
	hl.bind("Escape", exit_submap())
	hl.bind("Return", exit_submap())
	hl.bind("catchall", exit_submap())
end)

-- ============================================================================
-- WORKSPACE NAVIGATION SUBMAP (SUPER + W)
-- ============================================================================
hl.bind(
	mainMod .. " + W",
	enter_submap(
		"Workspaces",
		"Workspaces Mode",
		"1-0: Select Workspace\nSHIFT+1-0: Move active window to workspace\nTab/SHIFT+Tab: Cycle through active workspaces\nh or  : Step Up through workspaces\n l or  : Step Down through workspaces\n`: Jump to previous workspace\ns: Show Scratchpad (hidden) workspace\nSHIFT+s:Move active window to scratchpad\nr: Rename active workspace\nESC: Cancel"
	),
	{ description = "Enter workspaces submap" }
)

hl.define_submap("Workspaces", function()
	-- 1–9 and 0 (workspace 10): jump to workspace, or Shift + 1–0 to move active window there
	for i = 1, 10 do
		local key = tostring(i % 10) -- 10 maps to key "0"

		-- Jump to workspace and exit submap immediately
		hl.bind(key, function()
			hl.dispatch(hl.dsp.focus({ workspace = i }))
			hl.dispatch(exit_submap())
		end)

		-- Move active window to workspace (keeps submap open so you can follow or move more)
		hl.bind("SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
	end

	-- R to rename workspace
	hl.bind("R", hl.dsp.exec_cmd("~/.local/bin/wofi-rename-workspace")) -- Rename active workspace

	-- S to show scratchpad workspace and SHIFT + S to move active window to scratchpad
	hl.bind("S", hl.dsp.workspace.toggle_special("magic")) -- Toggle scratchpad (magic workspace)
	hl.bind("SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" })) -- Send active window to scratchpad

	-- Cycle through existing workspaces (stays in submap)
	hl.bind("Tab", hl.dsp.focus({ workspace = "e+1" }), { repeating = true })
	hl.bind("SHIFT + Tab", hl.dsp.focus({ workspace = "e-1" }), { repeating = true })

	-- Relative step with Vim / Arrow keys (including empty workspaces)
	hl.bind("l", hl.dsp.focus({ workspace = "r+1" }), { repeating = true })
	hl.bind("h", hl.dsp.focus({ workspace = "r-1" }), { repeating = true })
	hl.bind("right", hl.dsp.focus({ workspace = "r+1" }), { repeating = true })
	hl.bind("left", hl.dsp.focus({ workspace = "r-1" }), { repeating = true })

	-- Jump to previous workspace (toggle back and forth)
	hl.bind("grave", hl.dsp.focus({ workspace = "previous" }))

	-- Exit back to normal keybinds
	hl.bind("Escape", exit_submap())
	hl.bind("Return", exit_submap())
	hl.bind("catchall", exit_submap())
end)

-- ============================================================================
-- Utilities, Clipboard & Screenshots
-- ============================================================================
hl.bind(secondMod .. " + B", hl.dsp.exec_cmd("rofi-rbw")) -- Open Bitwarden password picker
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy")) -- Open clipboard history
hl.bind("Print", hl.dsp.exec_cmd(home .. "/.local/bin/rishot")) -- Take screenshot (Rishot)
hl.bind(secondMod .. " + O", hl.dsp.exec_cmd('grim -g "$(slurp)" - | tesseract - - | wl-copy')) -- OCR screen region to clipboard
hl.bind(mainMod .. " + Delete", hl.dsp.exec_cmd("makoctl dismiss")) -- Dismiss latest notification
hl.bind(secondMod .. " + Delete", hl.dsp.exec_cmd("makoctl dismiss --all")) -- Dismiss all notifications

-- --------------------------------------------
-- POWER / SESSION SUBKEY MENU (SUPER + Escape)
-- --------------------------------------------
hl.bind(
	mainMod .. " + Escape",
	enter_submap("Power", "Power Menu", "s: Suspend\nr: Reboot\np: Power Off\ne: Exit Hyprland\nEsc: Cancel"),
	{ description = "Power/session menu" }
)

hl.define_submap("Power", "reset", function()
	hl.bind("s", run_and_dismiss("systemctl suspend"))
	hl.bind("r", run_and_dismiss("systemctl reboot"))
	hl.bind("p", run_and_dismiss("systemctl poweroff"))
	hl.bind(
		"e",
		run_and_dismiss("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
	)

	hl.bind("Escape", exit_submap())
	hl.bind("catchall", exit_submap())
end)

hl.bind("XF86PowerOff", hl.dsp.exec_cmd("systemctl suspend")) -- Suspend system (Power button)
hl.bind("Ctrl + Alt + Delete", hl.dsp.exec_cmd("hyprlock")) -- CTRL+ALT+DEL Lockscreen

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

-- ============================================================================
-- DISPLAY / MONITOR SUBMAP (SUPER + P / Laptop Project Key)
-- ============================================================================
local internal = "eDP-1" -- Replace if your laptop panel differs
local external = "HDMI-A-1" -- Replace with HDMI-A-1 / DP-1 / etc.

hl.bind(
	mainMod .. " + P",
	enter_submap(
		"Display",
		"Display Mode",
		"e: Extend  |  m: Mirror\nl: Laptop Only  |  o: External Only\np: Toggle Laptop  |  r: Reset\nEsc: Cancel"
	),
	{ description = "Display/monitor switcher" }
)

hl.define_submap("Display", "reset", function()
	-- Extend: both active side-by-side (external positioned automatically)
	-- Extend: reload to clear any mirror state, then extend external cleanly
	hl.bind("e", run_and_dismiss("~/.local/bin/hypr-mirror-toggle extend"))

	-- Mirror: reload to native eDP-1 first, then mirror external FROM eDP-1
	hl.bind("m", run_and_dismiss("~/.local/bin/hypr-mirror-toggle mirror"))

	-- Laptop Only: reload back to native laptop config and disable external
	hl.bind("l", run_and_dismiss("~/.local/bin/hypr-mirror-toggle laptop"))

	-- External Only: disable laptop, enable external natively
	hl.bind("o", run_and_dismiss("~/.local/bin/hypr-mirror-toggle external"))
	-- Reset to default saved monitor config

	hl.bind("r", run_and_dismiss("~/.local/bin/hypr-mirror-toggle reset"))

	hl.bind("Escape", exit_submap())
	hl.bind("catchall", exit_submap())
end)

-- Lid Switch function depending on monitors
local lid_script = os.getenv("HOME") .. "/.config/hypr/scripts/lid-close.sh"
hl.bind("switch:on:Lid Switch", function()
	hl.dispatch(hl.dsp.exec_cmd(lid_script .. " close"))
end, { locked = true, description = "Handle lid close (docked vs suspend)" })
hl.bind("switch:off:Lid Switch", function()
	hl.dispatch(hl.dsp.exec_cmd(lid_script .. " open"))
end, { locked = true, description = "Re-enable eDP-1 on lid open" })
