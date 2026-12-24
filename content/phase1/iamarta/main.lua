if not CrissCross.C then CrissCross.C = {} end
CrissCross.C.CACHE = HEX("7540d8")
G.ARGS.LOC_COLOURS.crcr_cache = CrissCross.C.CACHE

SMODS.Atlas {
    key = "crcr_iamarta_jokers",
    path = "phase1/iamarta/jokers.png",
    px = 71,
    py = 95,
}

CrissCross.Developer {
    name = "iamarta",
    atlas = "crcr_iamarta_jokers",
    pos = {x = 4, y = 1},
    colour = CrissCross.C.CACHE,
}

CrissCross.Mechanic {
    key = "cache",
    colour = CrissCross.C.CACHE,
    atlas = "crcr_iamarta_jokers",
    pos = {x = 5, y = 0},
    crcr_credits = {
        code = "iamarta",
        art = "iamarta"
    },
    custom_card_areas = function(game)
        game.crcr_cache = CardArea(
            game.deck.T.x,
            game.deck.T.y - 2.2,
            game.deck.T.w,
            game.consumeables.T.h * 0.6,
            {
                card_limit = 5,
                type = "joker",
                highlight_limit = 5,
                bg_colour = {0, 0, 0, 0},
                card_w = G.CARD_W * 0.5
            }
        )
        local align_cards_ref = G.crcr_cache.align_cards
        function G.crcr_cache:align_cards()
            align_cards_ref(self)
            if self.cards then
                for i, card in ipairs(self.cards) do
                    card.T.w = G.CARD_W * 0.5
                    card.T.h = G.CARD_H * 0.5
                end
            end
        end
        local emplace_ref = G.crcr_cache.emplace
        function G.crcr_cache:emplace(card, ...)
            emplace_ref(self, card, ...)
            SMODS.calculate_context({
                card_cached = true,
                other_card = card
            })
        end
        local remove_card_ref = G.crcr_cache.remove_card
        function G.crcr_cache:remove_card(card, ...)
            remove_card_ref(self, card, ...)
            card.T.w = G.CARD_W
            card.T.h = G.CARD_H
        end
    end
}

local get_card_areas_ref = SMODS.get_card_areas
function SMODS.get_card_areas(_type, _context)
    local t = get_card_areas_ref(_type, _context)
    if _type == 'playing_cards' and _context ~= "end_of_round" and G.crcr_cache then
        t[#t + 1] = G.crcr_cache
    end
    return t
end

-- mf was here. Evil
local lu = love.update
function love.update(dt, ...)
    lu(dt, ...)
    if G and G.crcr_cache then
        G.crcr_cache.config.no_card_count = not (G.GAME.crcr_enabled_mechanics or {})["cache"]
    end
end

SMODS.Consumable {
    key = "arta_catacomb",
    set = "Tarot",
    mechanics = { "cache" },
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    },
    atlas = "crcr_iamarta_jokers",
    pos = {x = 3, y = 1},
    config = { max_highlighted = 3 },
    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.max_highlighted}}
    end,
    use = function(self, card, area, copier)
        local highlighted = {}
        for i, _card in ipairs(G.hand.highlighted) do
            highlighted[i] = _card
        end

        for _, _card in ipairs(highlighted) do
            G.hand:remove_card(_card)
            G.crcr_cache:emplace(_card)
        end
    end,
    can_use = function(self, card)
        return #G.crcr_cache.cards + #G.hand.highlighted <= G.crcr_cache.config.card_limit
        and #G.hand.highlighted <= card.ability.max_highlighted
        and #G.hand.highlighted > 0
    end
}

SMODS.Consumable {
    key = "arta_great_work",
    set = "Tarot",
    mechanics = {"cache"},
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    },
    atlas = "crcr_iamarta_jokers",
    pos = {x = 2, y = 1},
    config = { extra = { max_highlighted = 3 } },
    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.extra.max_highlighted}}
    end,
    use = function(self, card, area, copier)
        local highlighted = {}
        for i, _card in ipairs(G.crcr_cache.highlighted) do
            highlighted[i] = _card
        end

        for _, _card in ipairs(highlighted) do
            G.crcr_cache:remove_card(_card)
            G.hand:emplace(_card)
        end
    end,
    can_use = function(self, card)
        return #G.crcr_cache.highlighted > 0 and #G.crcr_cache.highlighted <= card.ability.extra.max_highlighted
        and G.hand and #G.hand.cards > 0
    end
}

SMODS.Joker {
    key = "arta_castled",
    mechanics = {"cache"},
    attributes = {"face", "enhancements", "modify_card"},
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    },
    blueprint_compat = false,
    rarity = 1,
    cost = 5,
    atlas = "crcr_iamarta_jokers",
    pos = {x = 0, y = 0},
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
    end,
    calculate = function(self, card, context)
        if context.card_cached and context.other_card:is_face() and not context.blueprint then
            context.other_card:set_ability('m_stone', nil, true)
            card:juice_up()
            context.other_card:juice_up(0.3, 0.3)
        end
    end
}

SMODS.Joker {
    key = "arta_mitosis",
    mechanics = {"cache"},
    attributes = {"generation"},
    blueprint_compat = true,
    rarity = 3,
    cost = 9,
    atlas = "crcr_iamarta_jokers",
    pos = {x = 1, y = 0},
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    },
    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval then
            if #G.crcr_cache.cards < G.crcr_cache.config.card_limit and #G.crcr_cache.cards > 0 then
                local target = pseudorandom_element(G.crcr_cache.cards, "crcr_arta_mitosis")
                local copy = SMODS.copy_card(target, {area = G.crcr_cache})
                copy.states.visible = nil
                G.E_MANAGER:add_event(Event({
                    func = function()
                        copy:start_materialize()
                        return true
                    end
                }))
                return {
                    message = localize('k_copied_ex'),
                    colour = G.C.CHIPS
                }
            end
        end
    end
}

SMODS.Joker {
    key = "arta_naneinf",
    mechanics = {"cache"},
    attributes = {"enhancements"},
    blueprint_compat = false,
    rarity = 2,
    cost = 6,
    atlas = "crcr_iamarta_jokers",
    pos = {x = 2, y = 0},
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    },
    calculate = function(self, card, context)
        if context.first_hand_drawn and not context.blueprint then
            local targets = {}
            for _, _card in pairs(G.crcr_cache.cards) do
                if next(SMODS.get_enhancements(_card)) then
                    table.insert(targets, _card)
                end
            end
            if next(targets) then
                return {
                    func = function()
                        G.E_MANAGER:add_event(Event({
                            trigger = "after",
                            delay = 0.45,
                            func = function()
                                for _, _card in ipairs(targets) do
                                    G.crcr_cache:remove_card(_card)
                                    G.hand:emplace(_card)
                                    _card:juice_up(0.3, 0.3)
                                end
                                play_sound("card1")
                                card:juice_up()
                                return true
                            end
                        }))
                    end
                }
            end
        end
    end
}

SMODS.Joker {
    key = "arta_trashman",
    mechanics = {"cache"},
    attributes = {"discard", "position"},
    blueprint_compat = false,
    rarity = 1,
    cost = 5,
    atlas = "crcr_iamarta_jokers",
    pos = {x = 3, y = 0},
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    },
    calculate = function(self, card, context)
        target = G.crcr_cache.cards[1]
        if context.discard and context.other_card == context.full_hand[#context.full_hand] and target and not context.blueprint then
            return {
                func = function()
                    G.E_MANAGER:add_event(Event({
                        trigger = "after",
                        delay = 0.45,
                        func = function()
                            G.crcr_cache:remove_card(target)
                            G.hand:emplace(target)
                            play_sound("card1")
                            card:juice_up()
                            return true
                        end
                    }))
                end
            }
        end
    end
}

SMODS.Joker {
    key = "arta_leftovers",
    mechanics = {"cache"},
    attributes = {"position"},
    blueprint_compat = false,
    rarity = 1,
    cost = 4,
    atlas = "crcr_iamarta_jokers",
    pos = {x = 4, y = 0},
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    },
    calculate = function(self, card, context)
        if context.modify_scoring_hand and context.in_scoring and #G.crcr_cache.cards < G.crcr_cache.config.card_limit and not context.blueprint and context.other_card == context.full_hand[#context.full_hand] then
            G.play:remove_card(context.other_card)
            G.crcr_cache:emplace(context.other_card)
            card:juice_up()
            play_sound("card1")
            return { remove_from_hand = true }
        end
    end
}

SMODS.Joker {
    key = "arta_mirror",
    mechanics = {"cache"},
    attributes = {"mult"},
    blueprint_compat = true,
    rarity = 1,
    cost = 6,
    atlas = "crcr_iamarta_jokers",
    pos = {x = 1, y = 1},
    config = {extra = {
        mult = 3
    }},
    loc_vars = function(self, info_queue, card)
        return {
            vars = { card.ability.extra.mult }
        }
    end,
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    },
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            matches = 0
            for _, card in ipairs(G.crcr_cache.cards) do
                if card:get_id() == context.other_card:get_id() then
                    matches = matches + 1
                end
            end
            if matches > 0 then
                return {mult = card.ability.extra.mult * matches}
            end
        end
    end
}

SMODS.Joker {
    key = "arta_knife_game",
    mechanics = {"cache"},
    attributes = {"chance", "destroy_card"},
    blueprint_compat = true,
    rarity = 2,
    cost = 6,
    atlas = "crcr_iamarta_jokers",
    pos = {x = 0, y = 1},
    config = {extra = {
        odds = 5
    }},
    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "crcr_arta_knife_game")
        return {vars = {numerator, denominator}}
    end,
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    },
    calculate = function(self, card, context)
        if context.cardarea == G.crcr_cache and context.individual and SMODS.pseudorandom_probability(card, "crcr_knife_game", 1, card.ability.extra.odds) then
            return {
                func = function()
                    SMODS.destroy_cards(context.other_card)
                end
            }
        end
    end
}
