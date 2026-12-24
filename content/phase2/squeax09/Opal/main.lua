-- 2 


-- Wheel Unfortunate

SMODS.Attribute{
    key = 'pz_sqx_misfortune'
}

SMODS.Sound({
    key = "sqx_meow",
    path = "/squeax09/meow.ogg",
})

SMODS.Atlas {
    key = "sqx_prizes",
    path = "phase2/squeax09/Opal/sqx_prizes.png",
    px = 30,
    py = 30,
}

SMODS.Atlas {
    key = "sqx_wheel_jkr",
    path = "phase2/squeax09/Opal/sqx_wheel_jkr.png",
    px = 86,
    py = 95,
}

SMODS.Atlas {
    key = "sqx_wheel_unf",
    path = "phase2/squeax09/Opal/sqx_wheel_unf.png",
    px = 100,
    py = 100,
}

CrissCross.Prize{
    key = 'sqx_dp_cat',
    atlas = 'crcr_sqx_prizes',
    pos = { x = 0, y = 0 },
    config = { extra = { } },
    attributes = {'pz_sqx_misfortune', 'inject'},
    loc_vars = function(self, info_queue, card)
        return {
            vars = {}
        }
    end,
    use = function(self, card, area)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                card:juice_up()
                play_sound('crcr_sqx_meow')
                return true
            end
        }))
    end
}

CrissCross.Prize{
    key = 'sqx_dp_wisconsin',
    atlas = 'crcr_sqx_prizes',
    pos = { x = 1, y = 0 },
    config = { extra = { inject_perc = .4 } },
    attributes = {'pz_sqx_misfortune', 'inject'},
    loc_vars = function(self, info_queue, card)
        return {
            vars = { card.ability.extra.inject_perc * 100 }
        }
    end,
    use = function(self, card, area)
        return {
            crcr_sqx_inject = card.ability.extra.inject_perc,
            from = {"dollars", G.GAME.dollars},
            to = {'discards', G.GAME.current_round.discards_left},
        }
    end
}

CrissCross.Prize{
    key = 'sqx_dp_mascot',
    atlas = 'crcr_sqx_prizes',
    pos = { x = 2, y = 0 },
    config = { extra = { xblind = 2 } },
    attributes = {'pz_sqx_misfortune', 'x_blindsize'},
    loc_vars = function(self, info_queue, card)
        return {
            vars = { card.ability.extra.xblind }
        }
    end,
    use = function(self, card, area)
        return {
            x_blindsize = card.ability.extra.xblind
        }
    end
}

CrissCross.Prize{
    key = 'sqx_dp_sand_bed',
    atlas = 'crcr_sqx_prizes',
    pos = { x = 3, y = 0 },
    config = { extra = {  } },
    attributes = {'pz_sqx_misfortune', 'enhancement', 'modify_card'},
    loc_vars = function(self, info_queue, card)
        return {
            vars = {  }
        }
    end,
    use = function(self, card, area)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        for i = 1, #G.hand.cards do
            local percent = 1.15 - (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.cards[i]:flip()
                    play_sound('card1', percent)
                    return true
                end
            }))
        end
        for i = 1, #G.hand.cards do
            G.E_MANAGER:add_event(Event({
                func = function()
                    local _card = G.hand.cards[i]
                    _card:set_ability('m_stone')
                    return true
                end
            }))
        end
        for i = 1, #G.hand.cards do
            local percent = 0.85 + (i - 0.999) / (#G.hand.cards - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.cards[i]:flip()
                    play_sound('tarot2', percent, 0.6)
                    return true
                end
            }))
        end
        delay(0.5)
    end
}

CrissCross.Prize{
    key = 'sqx_dp_open_mic',
    atlas = 'crcr_sqx_prizes',
    pos = { x = 1, y = 1 },
    config = { extra = { inject_perc = 1000 } },
    attributes = {'pz_sqx_misfortune', 'inject'},
    loc_vars = function(self, info_queue, card)
        return {
            vars = { card.ability.extra.inject_perc * 100 }
        }
    end,
    use = function(self, card, area)
        return {
            crcr_sqx_inject = card.ability.extra.inject_perc,
            from = {'hands', G.GAME.current_round.hands_left},
            to = {'blind_chips', G.GAME.blind.chips},
            override_death = true,
        }
    end
}

CrissCross.Prize{
    key = 'sqx_dp_car_wash',
    atlas = 'crcr_sqx_prizes',
    pos = { x = 2, y = 1 },
    config = { extra = { inject_perc = .8 } },
    attributes = {'pz_sqx_misfortune', 'inject'},
    loc_vars = function(self, info_queue, card)
        return {
            vars = { card.ability.extra.inject_perc * 100 }
        }
    end,
    use = function(self, card, area)
        return {
            crcr_sqx_inject = card.ability.extra.inject_perc,
            from = {'discards', G.GAME.current_round.discards_left},
            to = {'hand_chips', hand_chips},
        }
    end
}

CrissCross.Prize{
    key = 'sqx_dp_tow_yourself',
    atlas = 'crcr_sqx_prizes',
    pos = { x = 0, y = 1 },
    config = { extra = { dollars = 1 } },
    attributes = {'pz_sqx_misfortune', 'economy'}, -- or lack of economy rather
    loc_vars = function(self, info_queue, card)
        local dollars_tot = card.ability.extra.dollars * (G.jokers and #G.jokers.cards or 0) * -1
        return {
            vars = { card.ability.extra.dollars, dollars_tot }
        }
    end,
    use = function(self, card, area)
        local dollars_tot = card.ability.extra.dollars * (G.jokers and #G.jokers.cards or 0) * -1
        return {
            dollars = dollars_tot
        }
    end
}

SMODS.Joker{
    key = 'sqx_wheel_misfortune',
    atlas = 'sqx_wheel_jkr',
    pos = {x = 0, y = 0},
    display_size = { w = 86, h = 95 },
    pixel_size = { w = 86, h = 95 },
    rarity = 3,
    cost = 9,
    config = {extra = {}},
    mechanics = {'wheel', 'inject'},
    attributes = {''},
    calculate = function(self, card, context)
        if context.joker_main and not context.blueprint then
            CrissCross.Wheel.spin_wheel({
                card = card,
                ref_table = card.ability,
                ref_value = 'extra',
                atlas = 'crcr_sqx_wheel_unf',
                pos = {x = 1, y = 0},
                duration = 3,
                count = 8,
                offset = {
                    x = 0.2,
                    y = 1.5
                },
                forced_keys = {
                    'pz_crcr_sqx_dp_cat',
                    'pz_crcr_sqx_dp_car_wash',
                    'pz_crcr_sqx_dp_open_mic',
                    'pz_crcr_sqx_dp_sand_bed',
                    'pz_crcr_sqx_dp_mascot',
                    'pz_crcr_sqx_dp_wisconsin',
                    'pz_crcr_sqx_dp_tow_yourself'
                },
                context = context,
                attributes = {'pz_sqx_misfortune'}
            })
            
            if not (card.ability.extra and card.ability.extra.x_blindsize and not next(context.poker_hands["Straight"])) then
                return card.ability.extra
            end
        end
    end,
    -- immutable
    add_to_deck = function(self, card, from_debuff)
        G.hand:change_size(3)
        G.consumeables:change_size(1)
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.hand:change_size(-3)
        G.consumeables:change_size(-1)
    end
}