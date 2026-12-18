hl.monitor({
	output = "eDP-1",
	mode = "preferred",
	position = "0x0",
	scale = "auto",
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "preferred",
	position = "auto",
	scale = "auto",
})

-- hl.bind("switch:Lid Switch", hl.dsp.exec_cmd("hyprlock"), { locked = true })
-- hl.bind("switch:on:Lid Switch", function()
-- 	hl.monitor({ output = "eDP-1", disabled = true })
-- end, { locked = true })
-- hl.bind("switch:off:Lid Switch", function()
-- 	hl.monitor({ output = "eDP-1", disabled = false })
-- end, { locked = true })
