-- 2

SMODS.Atlas {
    key = "sqx_potions",
    path = "phase2/squeax09/gasters-pirate-crew/sqx_potions.png",
    px = 71,
    py = 95,
}


-- Accelerated Status
CrissCross.WingGaster.Status{
	key = "sqx_accel",
	atlas = G.ASSET_ATLAS["Joker"],
	pos = { x = 0 , y = 0 },
	prefix_config = { atlas = false },
	can_apply = function(self, card)
		return card.config.center.set == "Joker"
	end,
	badge_colour = G.C.SQX_INJECT_ORANGE,
	max_level = 5,
    config = {
        repetitions = 1,
        decrease = 1,
    },
	loc_vars = function(self, info_queue, card, info_queue_only)
		if info_queue_only then return end
		local data = CrissCross.WingGaster.get_status_data(card, self)
		local config = data.config
		return {vars = {config.repetitions, config.decrease}}
	end,
	calculate = function(self, card, context, level)
		local data = CrissCross.WingGaster.get_status_data(card, self)
		local config = data.config
		if context.repetition and context.cardarea == G.play then
			return {
				repetitions = math.max(1, (config.repetitions * data.amt)),
				message_card = card,
			}
		end
		if context.end_of_round and context.main_eval then
            CrissCross.WingGaster.remove_status{card = card, status = self.key, amount = config.decrease}
            return nil, true
		end
	end,
	crcr_credits = {
		art = 'squeax09',
		code = 'squeax09',
	},
}

-- Bouncy Status

CrissCross.WingGaster.Status{
	key = "sqx_bouncy",
	atlas = G.ASSET_ATLAS["Joker"],
	pos = { x = 0 , y = 0 },
	prefix_config = { atlas = false },
	can_apply = function(self, card)
		return card.config.center.set == "Joker"
	end,
	badge_colour = G.C.SQX_INJECT_BLUE,
	max_level = 5,
    config = {
        inject_perc = 0,
		inject_gain = .03,
    },
	loc_vars = function(self, info_queue, card, info_queue_only)
		if info_queue_only then return end
		local data = CrissCross.WingGaster.get_status_data(card, self)
		data.config.inject_perc = data.config.inject_gain * (data.amt or 0)
		return {vars = {data.config.inject_perc * 100, data.config.inject_gain * 100}}
	end,
	calculate = function(self, card, context, level)
		local data = CrissCross.WingGaster.get_status_data(card, self)
		local config = data.config
		if context.individual and (context.cardarea == G.play or context.cardarea == G.hand) and not context.end_of_round and not context.blueprint then
			config.inject_perc = config.inject_gain * (data.amt or 0)
			return {
                crcr_sqx_inject = config.inject_perc,
                from = {'blind_chips', G.GAME.blind.chips},
                to = {'chips', G.GAME.chips},
            }
		end
	end,
	crcr_credits = {
		art = 'squeax09',
		code = 'squeax09',
	},
}


CrissCross.WingGaster.Status{
	key = "sqx_inverted",
	atlas = G.ASSET_ATLAS["Joker"],
	pos = { x = 0 , y = 0 },
	prefix_config = { atlas = false },
	can_apply = function(self, card)
		return card.config.center.set == "Joker"
	end,
	badge_colour = HEX("9f9f9f"),
	max_level = 1,
    config = {
		active = false
    },
	loc_vars = function(self, info_queue, card, info_queue_only)
		if info_queue_only then return end
	end,
	calculate = function(self, card, context, level)
		local data = CrissCross.WingGaster.get_status_data(card, self)
		local config = data.config
		if context.before or context.after then
			config.active = not config.active
		end
		if config.active and context.post_trigger and context.other_card == card then
			return {
                swap = true
            }
		end
	end,
	crcr_credits = {
		art = 'squeax09',
		code = 'squeax09',
	},
}

CrissCross.WingGaster.Potion{ -- Accelerated | Propulsion Gel
	key = "sqx_propulsion",
	atlas = "sqx_potions",
	pos = {x = 1, y = 0},
	config = {status = "crcr_wdg_s_sqx_accel", max_highlighted = 1, level = 3},
	crcr_credits = {
		art = 'squeax09',
		code = 'squeax09',
	},
	cauldron_colours = {HEX("f2ccb3"), G.C.SQX_INJECT_ORANGE}
}

CrissCross.WingGaster.Potion{ -- Bouncy | Repulsion Gel
	key = "sqx_repulsion",
	atlas = "sqx_potions",
	pos = {x = 0, y = 0},
	config = {status = "crcr_wdg_s_sqx_bouncy", max_highlighted = 1, level = 1},
	crcr_credits = {
		art = 'squeax09',
		code = 'squeax09',
	},
	cauldron_colours = {HEX("79d0ff"), G.C.SQX_INJECT_BLUE}
}

CrissCross.WingGaster.Potion{ -- Inverted | Conversion Gel
	key = "sqx_conversion",
	atlas = "sqx_potions",
	pos = {x = 2, y = 0},
	config = {status = "crcr_wdg_s_sqx_inverted", max_highlighted = 1},
	crcr_credits = {
		art = 'squeax09',
		code = 'squeax09',
	},
	cauldron_colours = {HEX("a1a1a1"), HEX("9f9f9f")}
}