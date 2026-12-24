SMODS.Atlas {
	key = "wdg_jokers_phase2",
	path = "phase2/gasters-pirate-crew/jokers.png",
	px = 71,
	py = 95,
}

SMODS.Achievement {
	key = "wdg_wlwccs",
	bypass_all_unlocked = true,
	unlock_condition = function (self, args)
		return args.type == "wdg_wlwccs"
	end,
	hidden_name = true,
	hidden_text = true,
	--reset_on_startup = true
}

SMODS.Achievement {
	key = "wdg_tsen",
	bypass_all_unlocked = true,
	unlock_condition = function (self, args)
		return args.type == "wdg_tsen"
	end,
	hidden_name = false,
	hidden_text = false,
	--reset_on_startup = true
}