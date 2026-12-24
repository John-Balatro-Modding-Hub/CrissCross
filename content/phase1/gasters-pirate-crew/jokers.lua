SMODS.Joker {
	key = "wdg_doc",
	atlas = "wdg_jokers",
	pos = { x = 0, y = 0 },
	cost = 7,
	rarity = 2,
	config = {
		extra = { odds = 2 },
	},
	mechanics = { "wdg_status", },
	attributes = { "generation" },
	crcr_credits = {
		art = {"slimestuff", "azazel"},
		code = "slimestuff",
	},
	loc_vars = function(self, info_queue, card)
		local n, d = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "crcr_wdg_doc_brew")
		return { vars = { n, d } }
	end,
	calculate = function(self, card, context)
		if context.crcr_wdg_brew_potion and SMODS.pseudorandom_probability(card, "crcr_wdg_doc_brew", 1, card.ability.extra.odds) and
		#G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
			G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1 -- i copied all this from vremade lol
			return {
				extra = {
					message = localize('k_plus_tarot'),
					message_card = card,
					func = function()
						G.E_MANAGER:add_event(Event({
							func = (function()
								SMODS.add_card {
									set = 'Tarot',
									key_append = 'crcr_wdg_doc'
								}
								G.GAME.consumeable_buffer = 0
								return true
							end)
						}))
					end
				},
			}
		end
	end
}

-- Usually we discourage jokers making potions or giving statuses, but mundane potions are "special" so it's fair game ig
-- Same goes for placebo'ed imo
SMODS.Joker {
	key = "wdg_drago",
	atlas = "wdg_jokers",
	pos = { x = 1, y = 0 },
	cost = 4,
	rarity = 1,
	config = {
		extra = { },
	},
	mechanics = { "wdg_status", },
	attributes = { "generation" },
	crcr_credits = {
		art = "slimestuff",
		code = "slimestuff",
	},
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue+1] = G.P_CENTERS.c_crcr_wdg_potion_mundane
		return {}
	end,
	calculate = function(self, card, context)
		if context.setting_blind and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
			G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1 -- i also copied all this from vremade lol
			G.E_MANAGER:add_event(Event({
				func = (function()
					G.E_MANAGER:add_event(Event({
						func = function()
							SMODS.add_card {
								key = "c_crcr_wdg_potion_mundane" -- Optional, useful for manipulating the random seed and checking the source of the creation in `in_pool`.
							}
							G.GAME.consumeable_buffer = 0
							return true
						end
					}))
					SMODS.calculate_effect({ message = localize('k_plus_potion'), colour = G.C.SET.crcr_wdg_Potion },
						context.blueprint_card or card)
					return true
				end)
			}))
			return nil, true -- This is for Joker retrigger purposes
		end
	end
}

if CardPronouns and not Lemniscate then
	CardPronouns.Pronoun {
		colour = HEX("5084be"),
		text_colour = G.C.UI.TEXT_DARK,
		pronoun_table = { "It", "They" },
		in_pool = function()
			return false
		end,
		key = "crcr_wdg_kori_pronouns"
	}
end

SMODS.Joker {
	key = "wdg_kori",
	atlas = "wdg_jokers",
	pronouns = Lemniscate and "lem_kori_pronouns" or "crcr_wdg_kori_pronouns",
	pos = { x = 2, y = 0 },
	cost = 8,
	rarity = 3,
	mechanics = { "wdg_status", },
	attributes = { "passive" },
	crcr_credits = {
		art = "alexi",
		code = "alexi",
	},
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue+1] = G.P_CENTERS.crcr_wdg_s_frozen
		return {}
	end,
	in_pool = function(self, args)
		for _, joker in ipairs(G.jokers.cards) do
			if joker.ability.crcr_wdg_statuses.crcr_wdg_s_frozen then
				return true
			end
		end
	end,
}
