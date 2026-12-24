SMODS.Joker {
    key = "artrush_lever",

    atlas = "crcr_artrush_phase1_lever",
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 5,

    sprite_args = {
        states = {
            up = {
                start_pos = { x = 0, y = 0 },
                frames = 1
            },
            down = {
                start_pos = { x = 1, y = 0 },
                frames = 1,
            },
        },
        default_state = 'up'
    },

    config = {
        contraption = true,
        extra = {
            is_up = true,
            mult = 0,
            mult_mod = 2,
        }
    },

    eternal_compat = true,
    blueprint_compat = true,
    perishable_compat = false,

    mechanics = { "contraptions", },
    attributes = { "mult", "scaling" },
    crcr_credits = {
        code = "notmario",
        art = "Lusha",
        team = "Artrush",
    },

    loc_vars = function(self, q, card)
		return {
			vars = { SMODS.signed(card.ability.extra.mult), SMODS.signed(card.ability.extra.mult_mod) },
		}
	end,
	calculate = function(self, card, context)
	    if context.joker_main and card.ability.extra.mult > 0 then
			return {
			    mult = card.ability.extra.mult
			}
		end
    end,
    crank = function(self, card, source)
        G.E_MANAGER:add_event(Event({
            func = function()
                card.ability.extra.is_up = not card.ability.extra.is_up
                card:set_sprite_state(card.ability.extra.is_up and 'up' or 'down')
                return true
            end
        }))
        SMODS.scale_card(card, {
    		ref_table = card.ability.extra,
    		ref_value = "mult",
    		scalar_value = "mult_mod",
    		message_key = "a_mult",
    		message_colour = G.C.RED,
    	})
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

SMODS.Joker {
    key = "artrush_large_cogwheel",

    atlas = "crcr_artrush_phase1",
    pos = { x = 3, y = 0 },
    rarity = 2,
    cost = 8,

    gear_pos = { 1.0, 0.5 },

    config = {
        contraption = true,
        extra = {
            h_size = 1,
        }
    },

    eternal_compat = true,
    blueprint_compat = true,
    perishable_compat = true,

    mechanics = { "contraptions", },
    attributes = { },
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { SMODS.signed(card.ability.extra.h_size) } }
    end,
    add_to_deck = function(self, card, from_debuff)
        G.hand:change_size(card.ability.extra.h_size)
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.hand:change_size(-card.ability.extra.h_size)
    end,
    crank = function(self, card, source)
        local other_joker = nil
        for i = 1, #G.jokers.cards do
            if G.jokers.cards[i] == card then other_joker = G.jokers.cards[i + 1] end
        end
        if other_joker then
            CrissCross.Teams.Artrush.crank(other_joker, card, 2)
        end
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

SMODS.Joker {
    key = "artrush_windmill",

    atlas = "crcr_artrush_phase1",
    pos = { x = 2, y = 1 },
    rarity = 1,
    cost = 7,

    gear_atlas = "crcr_artrush_gear_windmill",
    gear_pos = { 1.0, 0.5 },

    config = {
        contraption = true,
        extra = {
            discards = 1,
            mill = 3,
        }
    },

    eternal_compat = true,
    blueprint_compat = true,
    perishable_compat = true,

    mechanics = { "contraptions", },
    attributes = { "chips", "scaling", "discard", },
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { SMODS.signed(card.ability.extra.discards), card.ability.extra.mill } }
    end,
    calculate = function(self, card, context)
		if context.setting_blind then
    		local other_joker = nil
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then other_joker = G.jokers.cards[i + 1] end
            end
            if other_joker then
                CrissCross.Teams.Artrush.crank(other_joker, card, 1)
            end
		end
    end,
    crank = function(self, card, source)
        local other_joker = nil
        for i = 1, #G.jokers.cards do
            if G.jokers.cards[i] == card then other_joker = G.jokers.cards[i + 1] end
        end
        if other_joker then
            CrissCross.Teams.Artrush.crank(other_joker, card, 1)
        end

        if G.GAME.blind and G.GAME.blind.in_blind then
            ease_discard(card.ability.extra.discards)
            SMODS.calculate_effect ({ message = localize "k_mill_ex", colour = G.C.RED }, card)
            for i = 1, card.ability.extra.mill do
                draw_card(G.deck, G.discard, i * 100 / card.ability.extra.mill, 'down', nil)
            end
        end
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

SMODS.Joker {
    key = "artrush_hand_crank",

    atlas = "crcr_artrush_phase1",
    pos = { x = 3, y = 1 },
    pixel_size = { w = 39, h = 71 },
    rarity = 1,
    cost = 4,

    config = {
        extra = {
            chips = 25,
        }
    },

    eternal_compat = true,
    blueprint_compat = true,
    perishable_compat = true,

    mechanics = { "contraptions", },
    attributes = { "chips", "discard", },
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { SMODS.signed(card.ability.extra.chips) } }
    end,
    calculate = function(self, card, context)
        if context.joker_main and card.ability.extra.chips > 0 then
			return {
			    chips = card.ability.extra.chips
			}
		end
        if context.discard and not context.blueprint and #context.full_hand == 1 then
            local contraptions = {}
            for _, other_card in ipairs(G.jokers.cards) do
                if other_card.ability.contraption then
                    contraptions[#contraptions + 1] = other_card
                end
            end

            if #contraptions > 0 then
                local other_card = pseudorandom_element(contraptions, "hand_crank")
                CrissCross.Teams.Artrush.crank(other_card, card, 1)
            end
        end
    end,
}

SMODS.Joker {
    key = "artrush_water_wheel",

    atlas = "crcr_artrush_phase1",
    pos = { x = 4, y = 1 },
    rarity = 2,
    cost = 4,

    gear_atlas = "crcr_artrush_gear_waterwheel",
    gear_pos = { 1.0, 0.5 },

    config = {
        contraption = true,
        extra = {
            active = false
        }
    },

    eternal_compat = true,
    blueprint_compat = true,
    perishable_compat = true,

    mechanics = { "contraptions", },
    attributes = { "passive", "reset", },
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { localize(card.ability.extra.active and "k_active" or "k_inactive") } }
    end,
    calculate = function(self, card, context)
		if context.setting_blind then
    		local other_joker = nil
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then other_joker = G.jokers.cards[i + 1] end
            end
            if other_joker then
                CrissCross.Teams.Artrush.crank(other_joker, card, 1)
            end
		end
		if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint and card.ability.extra.active then
		    card.ability.extra.active = false
	        return {
                message = localize('k_reset'),
                colour = G.C.RED,
            }
		end
		if context.modify_scoring_hand and not context.blueprint and card.ability.extra.active then
            return {
                add_to_hand = true
            }
        end
    end,
    crank = function(self, card, source)
        local other_joker = nil
        for i = 1, #G.jokers.cards do
            if G.jokers.cards[i] == card then other_joker = G.jokers.cards[i + 1] end
        end
        if other_joker then
            CrissCross.Teams.Artrush.crank(other_joker, card, 1)
        end
        if not card.ability.extra.active then
            card.ability.extra.active = true
            SMODS.calculate_effect ({ message = localize "k_active_ex" }, card)
        end
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

SMODS.Joker {
    key = "artrush_time_sieve",

    atlas = "crcr_artrush_phase1",
    pos = { x = 0, y = 2 },
    rarity = 3,
    cost = 10,

    gear_pos = { 0.5, 0. },

    config = {
        contraption = true,
        extra = {
            ante_mod = -1,
            current = 0,
            requirement = 13,
            requirement_scale = 13,
        }
    },

    eternal_compat = true,
    blueprint_compat = true,
    perishable_compat = false,

    mechanics = { "contraptions", },
    attributes = { "ante", },
    crcr_credits = {
        code = "notmario",
        art = "Lusha",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { SMODS.signed(card.ability.extra.ante_mod), card.ability.extra.current, card.ability.extra.requirement, card.ability.extra.requirement_scale, } }
    end,
    crank = function(self, card, source)
        card.ability.extra.current = card.ability.extra.current + 1
        if card.ability.extra.current >= card.ability.extra.requirement then
            ease_ante(card.ability.extra.ante_mod)
            card.ability.extra.current = card.ability.extra.current - card.ability.extra.requirement
            card.ability.extra.requirement = card.ability.extra.requirement + card.ability.extra.requirement_scale
            SMODS.calculate_effect ({ message = localize "k_active_ex" }, card)
            SMODS.calculate_effect ({ message = localize "k_reset", colour = G.C.RED }, card)
        else
            SMODS.calculate_effect ({ message = card.ability.extra.current.."/"..card.ability.extra.requirement }, card)
        end
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

SMODS.Joker {
    key = "artrush_horse_plinko_tycoon",

    atlas = "crcr_artrush_phase1",
    pos = { x = 2, y = 2 },
    rarity = 2,
    cost = 8,

    gear_pos = { 0.5, 0. },

    config = {
        contraption = true,
        extra = {
            money_per = 1,
            increase_times = 1,
            times = 6,
            denominator = 3,
        }
    },

    eternal_compat = true,
    blueprint_compat = true,
    perishable_compat = true,

    mechanics = { "contraptions", },
    attributes = { "chance", "reset", "economy", },
    crcr_credits = {
        code = "notmario",
        art = "Lusha",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.denominator, "horse_plinko_tycoon")
        return { vars = { card.ability.extra.money_per, card.ability.extra.times, card.ability.extra.increase_times, new_numerator, new_denominator } }
    end,
    calculate = function(self, card, context)
		if context.end_of_round and context.game_over == false and context.main_eval then
		    local returns = {}
			local moneys = 0
		    for i = 1, card.ability.extra.times do
				if SMODS.pseudorandom_probability(card, 'horse_plinko_tycoon', 1, card.ability.extra.denominator) then
				    returns[#returns + 1] = { dollars = card.ability.extra.money_per }
					moneys = moneys + card.ability.extra.money_per
				else
                    returns[#returns + 1] = { message = localize "k_nope_ex", colour = G.C.RED }
				end
			end
			if #returns >= 10 then
			    return { dollars = moneys }
			else
			    return SMODS.merge_effects(returns)
			end
		end
    end,
    crank = function(self, card, source)
        SMODS.scale_card(card, {
            ref_value = "times",
            scalar_value = "increase_times",
        })
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

SMODS.Joker {
    key = "artrush_bunny_beacon",

    atlas = "crcr_artrush_phase1",
    pos = { x = 3, y = 2 },
    rarity = 2,
    cost = 6,

    gear_pos = { 0.5, 0. },

    config = {
        contraption = true,
        extra = {
            csl = 0,
            csl_per = 2,
            hands = 0,
            hands_per = -1,
        }
    },

    eternal_compat = true,
    blueprint_compat = false,
    perishable_compat = false,

    mechanics = { "contraptions", },
    attributes = { "hands", "reset", "economy", },
    crcr_credits = {
        code = "notmario",
        art = "Lusha",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { SMODS.signed(card.ability.extra.csl_per), SMODS.signed(card.ability.extra.csl), SMODS.signed(card.ability.extra.hands_per),SMODS.signed(card.ability.extra.hands), } }
    end,
    calculate = function(self, card, context)
		if context.end_of_round and context.main_eval and context.beat_boss then
		    local old_csl = card.ability.extra.csl
            SMODS.reset_card(card, {
                ref_value = "csl",
    		})
            local change_csl = card.ability.extra.csl - old_csl
            SMODS.change_play_limit(change_csl)
            SMODS.change_discard_limit(change_csl)
            local old_hands = card.ability.extra.hands
            SMODS.reset_card(card, {
				ref_value = "hands",
				no_message = true,
            })
            local change_hands = card.ability.extra.hands - old_hands
            G.GAME.round_resets.hands = G.GAME.round_resets.hands + change_hands
		end
    end,
    crank = function(self, card, source)
        card.ability.extra.csl = card.ability.extra.csl + card.ability.extra.csl_per
        SMODS.change_play_limit(card.ability.extra.csl_per)
        SMODS.change_discard_limit(card.ability.extra.csl_per)

        SMODS.calculate_effect ({ message = localize "k_upgrade_ex", colour = G.C.GOLD }, card)

        if G.GAME.current_round.hands_left > 1 and G.GAME.round_resets.hands > 1 then
            card.ability.extra.hands = card.ability.extra.hands + card.ability.extra.hands_per
            G.GAME.round_resets.hands = G.GAME.round_resets.hands + card.ability.extra.hands_per
            ease_hands_played(card.ability.extra.hands_per)
        end
    end,
    add_to_deck = function(self, card, from_debuff)
        SMODS.change_play_limit(card.ability.extra.csl)
        SMODS.change_discard_limit(card.ability.extra.csl)

        local hands_to_take = card.ability.extra.hands
        if G.GAME.current_round.hands_left + hands_to_take <= 0 then hands_to_take = G.GAME.current_round.hands_left - 1 end
        if G.GAME.round_resets.hands + hands_to_take <= 0 then hands_to_take = G.GAME.round_resets.hands - 1 end
        card.ability.extra.hands = hands_to_take

        if card.ability.extra.hands ~= 0 then
            G.GAME.round_resets.hands = G.GAME.round_resets.hands + card.ability.extra.hands
            ease_hands_played(card.ability.extra.hands)
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        SMODS.change_play_limit(-card.ability.extra.csl)
        SMODS.change_discard_limit(-card.ability.extra.csl)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands - card.ability.extra.hands
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

SMODS.Joker {
    key = "artrush_ballista",

    atlas = "crcr_artrush_phase1",
    pos = { x = 4, y = 0 },
    rarity = 1,
    cost = 7,

    gear_atlas = "crcr_artrush_gear_ballista",
    gear_pos = { 1.0, 0.5 },

    config = {
        contraption = true,
        extra = {
            xblindsize = 0.5
        }
    },

    eternal_compat = true,
    blueprint_compat = true,
    perishable_compat = true,

    mechanics = { "contraptions", },
    attributes = { "xblindsize", },
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xblindsize } }
    end,
    calculate = function(self, card, context)
    end,
    crank = function(self, card, source)
        if G.GAME.blind and G.GAME.blind.in_blind then
            SMODS.calculate_effect ({ xblindsize = card.ability.extra.xblindsize }, card)
        end
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

local function get_random_hand(include_hidden, seed, in_pool, fallback)
    local hands = {}
    for _,name in ipairs(G.handlist) do
        if include_hidden or SMODS.is_poker_hand_visible(name) then
            hands[#hands+1] = name
        end
    end
    local hand = pseudorandom_element(hands, seed, {in_pool = in_pool})
    return hand or fallback or "High Card"
end

SMODS.Joker {
    key = "artrush_blow_a_fuse",

    atlas = "crcr_artrush_phase1",
    pos = { x = 1, y = 2 },
    rarity = 1,
    cost = 6,

    gear_pos = { 0.5, 0. },

    config = {
        contraption = true,
        extra = {}
    },

    eternal_compat = true,
    blueprint_compat = false,
    perishable_compat = false,

    mechanics = { "contraptions", },
    attributes = { "hand_level", },
    crcr_credits = {
        code = "notmario",
        art = "Lusha",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { } }
    end,
    crank = function(self, card, source)
        local random_hand = get_random_hand(false, "blow_a_fuse")
        SMODS.upgrade_poker_hands {
            hands = random_hand,
            from = card,
        }
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

SMODS.Joker {
    key = "artrush_damoclism",

    atlas = "crcr_artrush_phase1",
    pos = { x = 4, y = 2 },
    rarity = 3,
    cost = 10,

    gear_atlas = "crcr_artrush_gear_damoclism",
    gear_pos = { 0.5, 0. },

    config = {
        contraption = true,
        extra = {}
    },

    eternal_compat = true,
    blueprint_compat = false,
    perishable_compat = false,

    mechanics = { "contraptions", },
    attributes = { "destroy_card", "rank", "king", "modify_card", },
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { } }
    end,
    calculate = function(self, card, context)
        if context.destroy_card and context.cardarea == G.play and not context.blueprint then
            if context.destroy_card:get_id() == 13 then
                return { remove = true }
            end
        end
    end,
    crank = function(self, card, source)
        local chosen_card
        for _, other_card in ipairs(G.hand.cards) do
            if not other_card.kingmade and other_card:get_id() ~= 13 then
                chosen_card = other_card
            end
        end
        if chosen_card then
            chosen_card.kingmade = true
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    chosen_card:flip()
                    play_sound('card1', 1.15)
                    chosen_card:juice_up(0.3, 0.3)
                    return true
                end
            }))
            delay(0.2)
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    SMODS.change_base(chosen_card, nil, 'King')
                    chosen_card.kingmade = false
                    return true
                end
            }))
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    chosen_card:flip()
                    play_sound('tarot2', 1.15, 0.6)
                    chosen_card:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}
