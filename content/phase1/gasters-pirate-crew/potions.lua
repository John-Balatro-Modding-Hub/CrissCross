CrissCross.WingGaster.Potion{ -- Placebo'ed | Mundane Potion
	key = "mundane",
	atlas = "wdg_potions",
	pos = {x = 1, y = 0},
	target_consumeables = true,
	config = {status = "crcr_wdg_s_placebo", max_highlighted = 1},
	crcr_credits = {
		art = "aikoyori",
		code = "foo54",
		team = "gasters_pirate_crew"
	},
	cauldron_colours = {HEX("3a66c5"), HEX("5d89e8"), HEX("92b4ff")}
}

CrissCross.WingGaster.Potion{ -- Burnt | Flaming Potion
	key = "flaming",
	atlas = "wdg_potions",
	pos = {x = 1, y = 1},
	config = {status = "crcr_wdg_s_burnt", max_highlighted = 2},
	crcr_credits = {
		art = "aikoyori",
		code = "foo54", -- I feel like I should have credit for these (unless they don't use the automatic can_use/use),
										-- but if you feel otherwise replace this
		team = "gasters_pirate_crew"
	},
	cauldron_colours = {HEX("ff8000"), HEX("ffff00"), HEX("ffffff")}
}

CrissCross.WingGaster.Potion{ -- Sticky | Glue Bottle
	key = "glue",
	atlas = "wdg_potions",
	pos = {x = 3, y = 0},
	config = {status = "crcr_wdg_s_sticky", max_highlighted = 1},
	crcr_credits = {
		art = "foo54",
		code = "foo54",
		team = "gasters_pirate_crew"
	},
	cauldron_colours = {HEX("e5a060"), HEX("ffcf91"), HEX("ffefc8")}
}

CrissCross.WingGaster.Potion{ -- Frozen | Frosted Potion
	key = "frozen",
	atlas = "wdg_potions",
	pos = {x = 3, y = 1},
	config = {status = "crcr_wdg_s_frozen", max_highlighted = 1, level = 3},
	crcr_credits = {
		art = "aikoyori",
		code = "foo54",
		team = "gasters_pirate_crew"
	},
	cauldron_colours = {HEX("79d0ff"), HEX("b0f5ed"), HEX("ffffff")}
}

CrissCross.WingGaster.Potion{ -- Infected | Miasma Vial
	key = "infected",
	atlas = "wdg_potions",
	pos = {x = 2, y = 0},
	config = {status = "crcr_wdg_s_infected", max_highlighted = 3},
	crcr_credits = {
		art = "aikoyori",
		code = "aikoyori",
		team = "gasters_pirate_crew"
	},
	can_use = function (self, card)
		if not G.hand or not G.hand.cards or #G.hand.cards == 0 then return false end
		local target_status = G.P_CENTERS[card.ability.status]
		local candidates = CrissCross.WingGaster.filter_table(G.hand.cards, function (item, index)
			return CrissCross.WingGaster.can_apply(item, target_status)
		end, true, true)
		return #candidates > 0
	end,
	use = function (self, card, area)
		if card.ability.status and card.ability.max_highlighted then
			---@type CrissCross.WingGaster.StatusClass
			local target_status = G.P_CENTERS[card.ability.status]
			local candidates = CrissCross.WingGaster.filter_table(G.hand.cards, function (item, index)
				return CrissCross.WingGaster.can_apply(item, target_status)
			end, true, true)
			local targets = CrissCross.WingGaster.pseudorandom_elements(candidates, card.ability.max_highlighted, "crcr_wdg_s_infected_select")
			if #targets > 0 then
				for _, _card in ipairs(targets) do
					CrissCross.WingGaster.add_status{
						card = _card,
						status = card.ability.status,
						amount = card.ability.level or 1
					}
				end
			end
		end
	end,
	cauldron_colours = {HEX("31462b"), HEX("3f5e31"), HEX("629d43")}
}

CrissCross.WingGaster.Potion{ -- Starry | Celestial Potion
	key = "celestial",
	atlas = "wdg_potions",
	config = {status = "crcr_wdg_s_starry", max_highlighted = 1},
	target_consumeables = true,
	crcr_credits = {
		art = "slimestuff",
		code = "foo54",
		team = "gasters_pirate_crew"
	},
	cauldron_colours = {HEX("160f1e"), HEX("251e35"), HEX("32314f")}
}

CrissCross.WingGaster.Potion{ -- Prophesized | Scarlixir
	key = "scarlixir",
	atlas = "wdg_potions",
	pos = {x = 2, y = 1},
	config = {status = "crcr_wdg_s_prophesized", max_highlighted = 1},
	target_consumeables = true,
	crcr_credits = {
		art = "aikoyori",
		code = "foo54",
		team = "gasters_pirate_crew"
	},
	cauldron_colours = {HEX("b35e1b"), HEX("ff9642"), HEX("ffc89d")}
}

CrissCross.WingGaster.Potion{ -- Suggestible | Trancing Tonic
	key = "trancing",
	atlas = "wdg_potions",
	pos = {x = 0, y = 1},
	config = {status = "crcr_wdg_s_suggestible", max_highlighted = 1},
	crcr_credits = {
		art = {"foo54", "slimestuff"},
		code = "foo54",
		team = "gasters_pirate_crew"
	},
	cauldron_colours = {HEX("d43db0"), HEX("ea57d1"), HEX("ff94ff")}
}