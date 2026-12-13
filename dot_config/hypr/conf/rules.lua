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
	animation = "slide top",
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
