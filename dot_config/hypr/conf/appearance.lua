local colors = require("catppuccin-mocha")

hl.config({
	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 0,
		col = {
			active_border = colors.rosewater,
			inactive_border = colors.base,
		},
		resize_on_border = true,
		hover_icon_on_border = true,
		allow_tearing = false,
		layout = "scrolling",
	},

	decoration = {
		rounding = 0,
		rounding_power = 2,
		active_opacity = 1.0,
		inactive_opacity = 0.70,
		shadow = {
			enabled = true,
			range = 24,
			render_power = 3,
			color = 0xee11111b,
			color_inactive = 0x9911111b,
			offset = { 0, 4 },
			scale = 1.0,
		},
		blur = {
			enabled = true,
			size = 3,
			passes = 4,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},

	dwindle = {
		force_split = 2,
		preserve_split = true,
		smart_split = true,
		smart_resizing = true,
	},

	master = {
		orientation = "center",
		new_status = "master",
		mfact = 0.65,
		new_on_top = true,
		slave_count_for_center_master = 3,
	},

	scrolling = {
		fullscreen_on_one_column = true,
		column_width = 1,
		-- explicit_column_widths = "0.5, 0.667, 0.85, 1.0",
		focus_fit_method = 0,
		wrap_focus = true,
	},

	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		focus_on_activate = true,
		font_family = "SF Pro Display",
	},

	cursor = {
		inactive_timeout = 5,
		hide_on_key_press = true,
	},
})

-- Curves & Springs
hl.curve("iosEase", { type = "bezier", points = { { 0.22, 1.0 }, { 0.36, 1.0 } } })
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })

-- Leaf Animations
hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3.2, bezier = "iosEase" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, spring = "easy", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4.0, bezier = "iosEase", style = "slide top" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 3.0, bezier = "iosEase", style = "slide top" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.0, bezier = "iosEase", style = "slide" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 2.5, bezier = "iosEase", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 2.5, bezier = "iosEase", style = "slide" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })
