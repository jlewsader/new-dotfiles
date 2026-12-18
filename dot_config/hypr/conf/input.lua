hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "ctrl:nocaps",
		kb_rules = "",
		repeat_rate = 25,
		repeat_delay = 300,
		follow_mouse = 1,
		sensitivity = 0,
		touchpad = {
			natural_scroll = true,
			scroll_factor = 0.2,
		},
	},

	cursor = {
		no_warps = true,
	},
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "scroll_move" })
hl.gesture({
	fingers = 3,
	direction = "up",
	action = function()
		hl.exec_cmd("nwg-drawer")
	end,
})
hl.gesture({ fingers = 2, direction = "pinchin", action = "fullscreen" })
hl.gesture({ fingers = 2, direction = "pinchout", action = "fullscreen" })
hl.gesture({ fingers = 4, direction = "up", action = "close" })

hl.device({
	name = "epic-mouse-v1",
	sensitivity = -0.5,
})
