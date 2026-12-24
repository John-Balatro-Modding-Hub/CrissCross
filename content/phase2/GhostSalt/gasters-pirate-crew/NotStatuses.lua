SMODS.Atlas {
    key = "DicePotions",
    path = "phase2/GhostSalt/gasters-pirate-crew/CrissCrossPotions.png",
    px = 71,
    py = 95,
}

CrissCross.WingGaster.Potion {
	key = "mercury",
	atlas = "DicePotions",
	pos = { x = 0, y = 0 },
	config = { status = "crcr_wdg_s_weighted", max_highlighted = 1 },
	crcr_credits = {
		art = "GhostSalt",
		code = "GhostSalt"
	},
	mechanics = { "dice", "wdg_status" },
	cauldron_colours = { HEX "7d8e91", HEX "a2adae", HEX "c8cfce" }
}
