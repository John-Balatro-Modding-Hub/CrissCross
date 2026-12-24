SMODS.Atlas {
    key = "crcr_artrush_phase2_die_of_the_beast",
    path = "phase2/artrush/die_of_the_beast.png",
    px = 31,
    py = 31,
}

CrissCross.Dice.Die {
    key = "artrush_die_of_the_beast",
    pos = { x = 0, y = 0 },
    atlas = "crcr_artrush_phase2_die_of_the_beast",
    crcr_die_pips = {
        { key = "die_face_crcr_artrush_cherries",    pos = { x = 0, y = 0 } },
        { key = "die_face_crcr_artrush_lemons",      pos = { x = 1, y = 0 } },
        { key = "die_face_crcr_artrush_clovers",     pos = { x = 2, y = 0 } },
        { key = "die_face_crcr_artrush_bells",       pos = { x = 3, y = 0 } },
        { key = "die_face_crcr_artrush_diamonds",    pos = { x = 4, y = 0 } },
        { key = "die_face_crcr_artrush_treasure",    pos = { x = 0, y = 1 } },
        { key = "die_face_crcr_artrush_lucky_seven", pos = { x = 1, y = 1 }, rate = 0.5 },
        { key = "die_face_crcr_artrush_devils_six",  pos = { x = 2, y = 1 }, rate = 0.1 },
        { key = "die_face_crcr_artrush_eye",         pos = { x = 3, y = 1 }, rate = 0.0 },
        { key = "die_face_crcr_artrush_angels_nine", pos = { x = 4, y = 1 }, rate = 0.0 },
    },
    crcr_credits = {
        art = "pangaea47",
        code = "notmario",
        team = "Artrush",
    },
    mechanics = {
        "contraptions",
        "wdg_status",
        "cache",
        "dice",
    },
    --[[crcr_unrolled_loc_vars = function(self, info_queue, die)  you can add these if you want :3 this special version of loc_vars is for when the die is unrolled
        return {}
    end,
    calculate = function(self, die, context)

    end,
    add_to_deck = function(self, die, from_debuff)

    end,
    crcr_die_remove_from_deck = function(self, die, from_debuff)    remove_from_deck is special, since the Die object itself needs to use this

    end]]
}

CrissCross.Dice.Face {
    key = "artrush_cherries",
    apply = function(self, die, config)
        local pool = {}
        for _, other_card in ipairs(G.jokers.cards) do
            if other_card.ability.crcr_wdg_statuses then
				pool[#pool + 1] = other_card
			end
		end
		if #pool > 0 then
            local other_card = pseudorandom_element(pool, "die_face_cherries")
            for status, _ in pairs(other_card.ability.crcr_wdg_statuses) do
				CrissCross.WingGaster.add_status({
					card = other_card,
					status = status,
					amount = 1
				})
			end
        end
    end
}

CrissCross.Dice.Face {
    key = "artrush_lemons",
    apply = function(self, die, config)
        local pool = {}
        for _, other_card in ipairs(G.jokers.cards) do
            if other_card.ability.crcr_wdg_statuses then
				pool[#pool + 1] = other_card
			end
		end
		if #pool > 0 then
            local other_card = pseudorandom_element(pool, "die_face_lemons")
            for status, _ in pairs(other_card.ability.crcr_wdg_statuses) do
				CrissCross.WingGaster.add_status({
					card = other_card,
					status = status,
					amount = 1
				})
			end
        end
    end
}

CrissCross.Dice.Face {
    key = "artrush_clovers",
    apply = function(self, die, config)
        local contraptions = {}
        for _, other_card in ipairs(G.jokers.cards) do
            if other_card.ability.contraption then
                contraptions[#contraptions + 1] = other_card
            end
        end

        if #contraptions > 0 then
            pseudoshuffle(contraptions, "die_face_clovers")
            if contraptions[1] then CrissCross.Teams.Artrush.crank(contraptions[1], die, 1) end
            if contraptions[2] then CrissCross.Teams.Artrush.crank(contraptions[2], die, 1) end
        end
    end
}

CrissCross.Dice.Face {
    key = "artrush_bells",
    apply = function(self, die, config)
        local contraptions = {}
        for _, other_card in ipairs(G.jokers.cards) do
            if other_card.ability.contraption then
                contraptions[#contraptions + 1] = other_card
            end
        end

        if #contraptions > 0 then
            pseudoshuffle(contraptions, "die_face_bells")
            if contraptions[1] then CrissCross.Teams.Artrush.crank(contraptions[1], die, 1) end
            if contraptions[2] then CrissCross.Teams.Artrush.crank(contraptions[2], die, 1) end
        end
    end
}

CrissCross.Dice.Face {
    key = "artrush_diamonds",
    apply = function(self, die, config)
        local hands = {}
        for _,name in ipairs(G.handlist) do
            if SMODS.is_poker_hand_visible(name) then
                hands[#hands+1] = name
            end
        end
        pseudoshuffle(hands, "die_face_diamonds")

        SMODS.upgrade_poker_hands { hands = { hands[1], hands[2], hands[3] }, from = die }
    end
}

CrissCross.Dice.Face {
    key = "artrush_treasure",
    apply = function(self, die, config)
        local hands = {}
        for _,name in ipairs(G.handlist) do
            if SMODS.is_poker_hand_visible(name) then
                hands[#hands+1] = name
            end
        end
        pseudoshuffle(hands, "die_face_treasure")

        SMODS.upgrade_poker_hands { hands = { hands[1], hands[2], hands[3] }, from = die }
    end
}

CrissCross.Dice.Face {
    key = "artrush_treasure",
    apply = function(self, die, config)
        local hands = {}
        for _,name in ipairs(G.handlist) do
            if SMODS.is_poker_hand_visible(name) then
                hands[#hands+1] = name
            end
        end
        pseudoshuffle(hands, "die_face_treasure")

        SMODS.upgrade_poker_hands { hands = { hands[1], hands[2], hands[3] }, from = die }
    end
}

CrissCross.Dice.Face {
    key = "artrush_lucky_seven",
    crcr_number = 7,
    config = { extra = { money = 1 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.money } }
    end,
    apply = function(self, die, config)
        for _, card in ipairs(G.crcr_cache.cards) do
            card:juice_up(0.3, 0.4)
            card.perma_p_dollars = (card.perma_p_dollars or 0) + die.ability.extra.money
        end
    end
}

CrissCross.Dice.Face {
    key = "artrush_devils_six",
    crcr_number = 6,
    config = { extra = { } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { 0 } }
    end,
    calculate = function(self, die, config, context)
        if context.ending_shop then
            die.ability.sixes = (die.ability.sixes or 0) + 1
            if (die.ability.sixes or 0) >= 3 then
                G.E_MANAGER:add_event(Event({
                    trigger = "after",
                    delay = 0.4,
                    func = function()
                        local found_eye
                        for _, v in ipairs(die.config.center.crcr_die_pips) do
                            if v.key == "die_face_crcr_artrush_eye" then found_nine = v end
                        end
                        die.ability.crcr_die_current_roll = found_nine
                        die:juice_up(0.3, 0.4)
                        return true
                    end
                }))
                G.E_MANAGER:add_event(Event({
                    trigger = "after",
                    delay = 1.2,
                    func = function()
                        local found_nine
                        for _, v in ipairs(die.config.center.crcr_die_pips) do
                            if v.key == "die_face_crcr_artrush_angels_nine" then found_nine = v end
                        end
                        die.ability.crcr_die_current_roll = found_nine
                        die:juice_up(0.3, 0.4)
                        return true
                    end
                }))
                G.E_MANAGER:add_event(Event({
                    trigger = "after",
                    delay = 0.4,
                    func = function()
                        ease_dollars(math.floor(G.GAME.dollars * 0.5))
                        return true
                    end
                }))
            else
                G.E_MANAGER:add_event(Event({
                    delay = 0.4,
                    func = function()
                        ease_dollars(-G.GAME.dollars)
                        return true
                    end
                }))
            end
        end
    end
}

CrissCross.Dice.Face {
    key = "artrush_eye",
    config = { extra = { } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { } }
    end,
    calculate = function(self, die, config, context)
        -- if context.ending_shop then
        --     return { dollars = math.floor(G.GAME.dollars * (die.ability.extra.money - 1)) }
        -- end
    end
}


CrissCross.Dice.Face {
    key = "artrush_angels_nine",
    crcr_number = 9,
    config = { extra = { } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { 1.5 } }
    end,
    calculate = function(self, die, config, context)
        -- if context.ending_shop then
        --     return { dollars = math.floor(G.GAME.dollars * (die.ability.extra.money - 1)) }
        -- end
    end
}
