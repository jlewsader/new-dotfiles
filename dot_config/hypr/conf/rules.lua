-- ============================================================================
-- WORKSPACE MONITOR RULES (1-5 -> eDP-1, 6-10 -> HDMI-A-1 with fallback)
-- ============================================================================

local internal = "eDP-1"
local external = "HDMI-A-1"

-- Pin workspaces 1–5 to the laptop screen
for i = 1, 5 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = internal,
		default = (i == 1),
	})
end

-- Pin workspaces 6–10 to HDMI-A-1 (falls back to eDP-1 automatically when unplugged)
for i = 6, 10 do
	hl.workspace_rule({
		workspace = tostring(i),
		monitor = external,
		default = (i == 6),
	})
end

-- ============================================================================
-- Window Rules (Hyprland 0.57.2 Named Blocks)
-- ============================================================================
-- Core Rules
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },
	move = "20 monitor_h-120",
	float = true,
})

-- Audio, Network & Password Utilities (Float + Center)
hl.window_rule({
	name = "float-pavucontrol",
	match = { class = "^(org\\.pulseaudio\\.pavucontrol|pavucontrol)$" },
	float = true,
	center = true,
	size = "820 560",
})

hl.window_rule({
	name = "float-system-utilities",
	match = { class = "^(blueman-manager|nm-connection-editor|nwg-look)$" },
	float = true,
	center = true,
	size = "780 520",
})

hl.window_rule({
	name = "float-rofi-rbw",
	match = { class = "^(rofi-rbw)$" },
	float = true,
	center = true,
})

-- File Portals & Modal Dialogs (Float + Center)
hl.window_rule({
	name = "float-xdg-portals",
	match = {
		class = "^(xdg-desktop-portal-gtk|xdg-desktop-portal-hyprland|org\\.freedesktop\\.impl\\.portal\\.desktop\\.kde)$",
	},
	float = true,
	center = true,
	size = "900 620",
})

hl.window_rule({
	name = "float-file-dialogs",
	match = {
		title = "^(Open File|Open Files|Save File|Save As|Select a File|Choose Files|File Upload|Confirm|Authentication Required)$",
	},
	float = true,
	center = true,
})

hl.window_rule({
	name = "float-modal-windows",
	match = { modal = true },
	float = true,
	center = true,
})

-- Picture-in-Picture (Float + Pin + Bottom-Right Corner)
hl.window_rule({
	name = "float-pip",
	match = { title = "^(Picture-in-Picture|Picture in picture)$" },
	float = true,
	pin = true,
	keep_aspect_ratio = true,
	size = "480 270",
	move = "monitor_w-w-24 monitor_h-h-24",
	no_initial_focus = true,
})

-- Image & Media Viewers (Float + Center)
hl.window_rule({
	name = "float-media-viewers",
	match = { class = "^(imv|mpv)$" },
	float = true,
	center = true,
})

-- ============================================================================
-- Layer Rules (Preserved)
-- ============================================================================
hl.layer_rule({
	name = "blur-wofi",
	match = { namespace = "^wofi$" },
	blur = true,
	ignore_alpha = 0.2,
	animation = "popin 85%",
})

hl.layer_rule({
	name = "mako-notifications",
	match = { namespace = "notifications" },
	animation = "slide right",
	blur = true,
	ignore_alpha = 0.2,
})

hl.layer_rule({
	name = "eww-control-center",
	match = { namespace = "gtk-layer-shell" },
	animation = "slide top",
	blur = true,
	ignore_alpha = 0.2,
})

hl.layer_rule({
	name = "snappy-switcher",
	match = { namespace = "snappy-switcher" },
	blur = true,
	ignore_alpha = 0.01,
})

hl.layer_rule({
	match = { namespace = "nwg-dock" },
	blur = true,
	ignore_alpha = 0.2,
})

-- Float & size Thunar dialogs (Custom Actions, Preferences, File Operations, Rename)
hl.window_rule({
	name = "thunar-dialogs",
	match = {
		class = "^(Thunar|thunar)$",
		title = "^(Custom Actions|Create Action|Edit Action|File Operation Progress|Rename.*|.*Preferences|Create .*|Attention|Confirm.*)$",
	},
	float = true,
	center = true,
	size = "680 540",
})

hl.window_rule({
	name = "scratchpad-kitty",
	match = { class = "kitty-scratchpad" },
	float = true,
	size = { "75%", "70%" },
	center = true,
	workspace = "special:scratchpad silent",
})
