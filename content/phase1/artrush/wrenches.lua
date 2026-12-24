SMODS.Consumable {
	set = "Wrench",
	name = "wrench",
	key = "artrush_wrench",
	pos = { x = 0, y = 0 },
	soul_pos = { x = 3, y = 0 },
	config = {},
	atlas = "crcr_artrush_wrenches",
	mechanics = { "contraptions", },
    attributes = { "joker", },
    crcr_credits = {
        code = "notmario",
        art = {"Lusha", "pangaea47"},
        team = "Artrush",
    },
    can_use = function(self, card)
        return #G.jokers.highlighted == 1
    end,
    use = function (self, card)
        CrissCross.Teams.Artrush.crank(G.jokers.highlighted[1], card, 1)

        G.jokers:unhighlight_all()
    end,
    in_pool = function (self, args)
        return true
    end,
   	get_weight = function(self, weight)
   		return weight * 3
   	end,
}

SMODS.Consumable {
	set = "Wrench",
	name = "lucky wrench",
	key = "artrush_lucky_wrench",
	pos = { x = 1, y = 0 },
	soul_pos = { x = 4, y = 0 },
	config = {
	    extra = {
			solo_times = 2,
			solo_odds = 3,
			all_odds = 5,
		}
	},
	atlas = "crcr_artrush_wrenches",
	mechanics = { "contraptions", },
    attributes = { "chance", },
    crcr_credits = {
        code = "notmario",
        art = {"Lusha", "pangaea47"},
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        local n1, d1 = SMODS.get_probability_vars(card, 1, card.ability.extra.solo_odds, "lucky_wrench_solo")
        local n2, d2 = SMODS.get_probability_vars(card, 1, card.ability.extra.all_odds, "lucky_wrench_all")
        return { vars = { card.ability.extra.solo_times, n1, d1, n2, d2 } }
    end,
    can_use = function(self, card)
        return true
    end,
    use = function (self, card)
        if G.jokers.highlighted[1] then
            if SMODS.pseudorandom_probability(card, 'lucky_wrench_solo', 1, card.ability.extra.solo_odds) then
                CrissCross.Teams.Artrush.crank(G.jokers.highlighted[1], card, card.ability.extra.solo_times)
            end
        else
            SMODS.calculate_effect ({ message = localize "k_nope_ex", colour = G.C.RED }, card)
        end

        if SMODS.pseudorandom_probability(card, 'lucky_wrench_all', 1, card.ability.extra.all_odds) then
            for _, other_card in ipairs(G.jokers.cards) do
                CrissCross.Teams.Artrush.crank(other_card, card, 1)
            end
        else
            SMODS.calculate_effect ({ message = localize "k_nope_ex", colour = G.C.RED }, card)
        end

        G.jokers:unhighlight_all()
    end,
    in_pool = function (self, args)
        return true
    end,
}

SMODS.Consumable {
	set = "Wrench",
	name = "golden wrench",
	key = "artrush_golden_wrench",
	pos = { x = 2, y = 0 },
	soul_pos = { x = 5, y = 0 },
	config = {
	    extra = {
			cost = 7,
			cranks = 3,
		}
	},
	atlas = "crcr_artrush_wrenches",
	mechanics = { "contraptions", },
    attributes = { "joker", "lose_economy", },
    crcr_credits = {
        code = "notmario",
        art = {"Lusha", "pangaea47"},
        team = "Artrush",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.cost, card.ability.extra.cranks, } }
    end,
    can_use = function(self, card)
        return (G.GAME.dollars - G.GAME.bankrupt_at) >= card.ability.extra.cost
    end,
    use = function (self, card)
        ease_dollars(-card.ability.extra.cost)

        local contraptions = {}
        for _, other_card in ipairs(G.jokers.cards) do
            if other_card.ability.contraption then
                contraptions[#contraptions + 1] = other_card
            end
        end

        if #contraptions > 0 then
            local other_card = pseudorandom_element(contraptions, "golden_wrench")
            CrissCross.Teams.Artrush.crank(other_card, card, 3)
        end

        G.jokers:unhighlight_all()
    end,
    in_pool = function (self, args)
        return true
    end,
}

SMODS.Consumable {
	set = "Wrench",
	name = "ceremonial wrench",
	key = "artrush_ceremonial_wrench",
	pos = { x = 0, y = 1 },
	soul_pos = { x = 3, y = 1 },
	config = {},
	atlas = "crcr_artrush_wrenches",
	mechanics = { "contraptions", },
    attributes = { "joker", "destroy_card", },
    crcr_credits = {
        code = "notmario",
        art = {"Lusha", "pangaea47"},
        team = "Artrush",
    },
    can_use = function(self, card)
        return #G.jokers.highlighted == 1 and not SMODS.is_eternal(G.jokers.highlighted[1], { destroy_cards = true })
    end,
    use = function (self, card)
        local highlight = G.jokers.highlighted[1]

        SMODS.destroy_cards({highlight})
        play_sound('slice1', 0.96+math.random()*0.08)

        for _, other_card in ipairs(G.jokers.cards) do
            if other_card ~= highlight then
                CrissCross.Teams.Artrush.crank(other_card, card, 1)
            end
        end

        G.jokers:unhighlight_all()
    end,
    in_pool = function (self, args)
        return true
    end,
}

SMODS.Consumable {
	set = "Wrench",
	name = "monkey wrench",
	key = "artrush_monkey_wrench",
	pos = { x = 1, y = 1 },
	soul_pos = { x = 4, y = 1 },
	config = { extra = { cranks = 2, h_size = -1 } },
	atlas = "crcr_artrush_wrenches",
	mechanics = { "contraptions", },
    attributes = { "joker", "hand_size", },
    crcr_credits = {
        code = "notmario",
        art = {"Lusha", "pangaea47"},
        team = "Artrush",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.cranks, SMODS.signed(card.ability.extra.h_size) } }
    end,
    can_use = function(self, card)
        return #G.jokers.highlighted == 1
    end,
    use = function (self, card)
        CrissCross.Teams.Artrush.crank(G.jokers.highlighted[1], card, card.ability.extra.cranks)

        G.hand:change_size(card.ability.extra.h_size)
        G.GAME.crcr_artrush_eoa_hand_size = (G.GAME.crcr_artrush_eoa_hand_size or 0) - card.ability.extra.h_size

        G.jokers:unhighlight_all()
    end,
    in_pool = function (self, args)
        return true
    end,
}

SMODS.Consumable {
	set = "Wrench",
	name = "scarab wrench",
	key = "artrush_scarab_wrench",
	pos = { x = 2, y = 1 },
	soul_pos = { x = 5, y = 1 },
	config = { extra = { cranks = 1, max_cranks = 5, consumeable_slot = -1 } },
	atlas = "crcr_artrush_wrenches",
	mechanics = { "contraptions", },
    attributes = { "joker", "hand_size", },
    crcr_credits = {
        code = "notmario",
        art = {"Lusha", "pangaea47"},
        team = "Artrush",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.cranks, card.ability.extra.max_cranks, SMODS.signed(card.ability.extra.consumeable_slot) } }
    end,
    can_use = function(self, card)
        return #G.jokers.highlighted == 1
    end,
    calculate = function(self, card, context)
        if context.using_consumeable and context.consumeable.config.center.set == "Spectral" and card.ability.extra.cranks < card.ability.extra.max_cranks then
            card.ability.extra.cranks = card.ability.extra.cranks + 1
            return {
                message = localize "k_upgrade_ex"
            }
        end
    end,
    use = function (self, card)
        CrissCross.Teams.Artrush.crank(G.jokers.highlighted[1], card, math.floor(card.ability.extra.cranks))

        G.consumeables:change_size(card.ability.extra.consumeable_slot)
        G.GAME.crcr_artrush_eoa_c_slot = (G.GAME.crcr_artrush_eoa_c_slot or 0) - card.ability.extra.consumeable_slot

        G.jokers:unhighlight_all()
    end,
    in_pool = function (self, args)
        return true
    end,
}
