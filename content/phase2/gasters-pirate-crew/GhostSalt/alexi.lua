SMODS.Atlas {
	key = "alexi_dice",
	path = "phase2/gasters-pirate-crew/GhostSalt/alexi_dice.png",
	px = 41,
	py = 41
}

--#region Alexi Die
CrissCross.Dice.Die {
	key = "alexi",
	atlas = 'crcr_alexi_dice',
	display_size = {w=41,h=41},
	pixel_size = {w=41,h=41},
    cost = 10,
	crcr_die_pips = {
		{ key = "die_face_crcr_alexi_0",	pos = { x = 0, y = 1 }, no_init = true },
		{ key = "die_face_crcr_alexi_1",	pos = { x = 1, y = 1 }, },
		{ key = "die_face_crcr_alexi_2",	pos = { x = 2, y = 1 }, },
		{ key = "die_face_crcr_alexi_3",	pos = { x = 3, y = 1 }, },
		{ key = "die_face_crcr_alexi_paws",	pos = { x = 4, y = 1 }, rate = .1, no_display = true, no_init = true, no_midroll = true },
	},
    config = {
        extra = {
            h_size = 0
        }
    },
	calculate = function(self, die, context)
		if
			context.card_cached -- cached
			or (context.crcr_wdg_brew_potion and context.success) -- successfully brew a potion
			or (context.using_consumeable and context.consumeable.ability.set == "CrissCross_Keys") -- use a key
			or context.crcr_wheel_after -- wheel spun
			or (context.blind_defeated and G.GAME.blind.config.chunks_is_skip_blind) -- alt blind defeated
			or context.contraption_cranked -- contraption cranked
		then
			die:crcr_roll_die()
            return
		end

        if context.end_of_round and context.beat_boss and not context.game_over and context.main_eval and die.ability.extra.h_size > 0 then
            G.hand:change_size(-die.ability.extra.h_size)
            die.ability.extra.h_size = 0
            return {
                message = localize("k_reset")
            }
        end
	end,
    add_to_deck = function(self, card, from_debuff)
        G.hand:change_size(card.ability.extra.h_size)
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.hand:change_size(-card.ability.extra.h_size)
    end,
	crcr_credits = {
		art = "alexi",
		code = {"alexi", "slimestuff"},
		team = "gasters_pirate_crew"
	}
}

CrissCross.Dice.Face {
	key = "alexi_0",
	crcr_number = 0,
	config = { extra = { } },
	loc_vars = function(self, info_queue, face, config)
		return { vars = { } }
	end,
	apply = function(self, die, config) -- lol this is literally the exact same as intrusive
		if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
			G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
			G.E_MANAGER:add_event(Event({
				func = (function()
					SMODS.add_card {
						set = "Consumeables",
						key_append = 'crcr_dice_alexi_fucking_sadistic_pred'
					}
					G.GAME.consumeable_buffer = 0
					die:juice_up()
					return true
				end)
			}))
		end
	end
}

CrissCross.Dice.Face {
	key = "alexi_1",
	crcr_number = 1,
	config = { extra = { size = 1 } },
	loc_vars = function(self, info_queue, face, config)
		return { vars = { config.extra.size } }
	end,
	apply = function(self, die, config)
        G.E_MANAGER:add_event(Event({
            func = (function()
                die.ability.extra.h_size = die.ability.extra.h_size + config.extra.size
                G.hand:change_size(config.extra.size)
                SMODS.calculate_effect({ message = localize('k_upgrade_ex') }, die)
                return true
            end)
        }))
	end
}

CrissCross.Dice.Face {
	key = "alexi_2",
	crcr_number = 2,
	config = { extra = { times = 2 } },
	loc_vars = function(self, info_queue, face, config)
		return { vars = { config.extra.times } }
	end,
	apply = function(self, die, config)
		for i = 1, config.extra.times do
			die:crcr_roll_die()
		end
	end
}

CrissCross.Dice.Face {
	key = "alexi_3",
	crcr_number = 3,
	config = { extra = { count = 3, mult = 3 } },
	loc_vars = function(self, info_queue, face, config)
		return { vars = { config.extra.count, config.extra.mult } }
	end,
	apply = function(self, die, config)
		G.E_MANAGER:add_event(Event({func = function()
			local cards,tab = SMODS.shallow_copy(G.playing_cards),{}
			for i = 1, config.extra.count do
				local t,index = pseudorandom_element(cards,'crcr_alexi_3')
				if t then
					cards[index] = nil
					t.ability.perma_mult = (t.ability.perma_mult or 0) + config.extra.mult
					tab[#tab+1] = t
					SMODS.calculate_effect({ message = localize('k_upgrade_ex'), colour = G.C.MULT },t)
				end
			end
		return true end}))
	end
}

CrissCross.Dice.Face {
	key = "alexi_paws",
	config = { extra = { money = 20 } },
	loc_vars = function(self, info_queue, face, config)
		return { vars = { config.extra.money } }
	end,
	apply = function(self, die, config)
		G.E_MANAGER:add_event(Event({
			func = function()
				ease_dollars(config.extra.money)
				card_eval_status_text(die, "extra", nil, nil, nil, {
					message = localize("$") .. config.extra.money,
					dollars = config.extra.money,
					colour = G.C.MONEY
				})
				return true
			end
		}))
	end
}
--#endregion

--#region Sable Die
CrissCross.Dice.Die {
	key = "sable",
	atlas = 'crcr_alexi_dice',
	display_size = {w=41,h=41},
	pixel_size = {w=41,h=41},
	mechanics = {"dice","contraptions"},
	crcr_die_pips = {
		{ key = "die_face_crcr_sable_green", pos = { x = 0, y = 0 } },
		{ key = "die_face_crcr_sable_yellow", pos = { x = 1, y = 0 } },
		{ key = "die_face_crcr_sable_red", pos = { x = 2, y = 0 } },
		{ key = "die_face_crcr_sable_green", pos = { x = 3, y = 0 } },
		{ key = "die_face_crcr_sable_yellow", pos = { x = 4, y = 0 } },
		{ key = "die_face_crcr_sable_red", pos = { x = 5, y = 0 } }
	},
	crcr_credits = {
		art = "alexi",
		code = "slimestuff",
		team = "gasters_pirate_crew"
	}
}

CrissCross.Dice.Face {
	key = "sable_red",
	config = { extra = { discards = 1 } },
	loc_vars = function(self, info_queue, face, config)
		return { vars = { config.extra.discards } }
	end,
	calculate = function(self, die, config, context)
		if context.contraption_cranked then
			ease_discard(config.extra.discards)
		end
	end
}

CrissCross.Dice.Face {
	key = "sable_yellow",
	config = { extra = { money = 2 } },
	loc_vars = function(self, info_queue, face, config)
		return { vars = { config.extra.money } }
	end,
	calculate = function(self, die, config, context)
		if context.contraption_cranked then
			ease_dollars(config.extra.money)
		end
	end
}

CrissCross.Dice.Face {
	key = "sable_green",
	config = { extra = { } },
	loc_vars = function(self, info_queue, face, config)
		return { vars = { } }
	end,
	calculate = function(self, die, config, context)
		if context.contraption_cranked then
			return {additional_cranks = 1}
		end
	end
}
--#endregion
