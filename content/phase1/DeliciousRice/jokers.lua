local reset_hands_discards = function() -- function for Quicksilver Reload
     G.E_MANAGER:add_event(Event({
        trigger = 'immediate',
        func = function()
            G.GAME.current_round.discards_left = math.max(0, G.GAME.round_resets.discards + G.GAME.round_bonus.discards)
            G.GAME.current_round.hands_left = (math.max(1, G.GAME.round_resets.hands + G.GAME.round_bonus.next_hands))
            local discard_area = G.HUD:get_UIE_by_ID('discard_UI_count') or {}
            attention_text({
                text = localize("k_reset", "dictionary"),
                scale = 0.8, 
                hold = 0.7,
                cover = discard_area.parent,
                cover_colour = G.C.FILTER,
                align = 'cm',
            })
            return true
        end
    }))
    delay(0.4)
    G.E_MANAGER:add_event(Event({
        trigger = 'immediate',
        func = function()
            local hand_area = G.HUD:get_UIE_by_ID('hand_UI_count') or {}
            attention_text({
                text = localize("k_reset", "dictionary"),
                scale = 0.8, 
                hold = 0.7,
                cover = hand_area.parent,
                cover_colour = G.C.FILTER,
                align = 'cm',
            })
            return true
        end
    }))
end

SMODS.Joker {
    mechanics = {"delrice_imbue"},
    atlas = "crcr_delrice_cards",
    crcr_credits = {
        art = "EDriGO",
        code = "cheekyrotter",
        team = { "Delicious Rice" }
    },

    key = "delrice_qsr",
    attributes = {"crcr_delrice_imbuing", "xmult", "hands", "discards"},
    pos = {x = 0, y = 1},
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,

    config = {delrice_can_imbue = true, max_highlighted = 3, extra = {xmult = 3, triggered = false} },
    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.extra.xmult}}
    end,
    calculate = function(self, card, context)
        if context.individual and not card.ability.extra.triggered and CrissCross.Developers.cheekyrotter.is_imbued_by(card, context.other_card) and context.cardarea == G.play then
            card.ability.extra.triggered = true
            return {xmult = card.ability.extra.xmult, func = reset_hands_discards}
        end
        if context.end_of_round then
            card.ability.extra.triggered = false
        end
    end
}


SMODS.Joker {
    mechanics = {"delrice_imbue"},
    atlas = "crcr_delrice_cards",
    crcr_credits = {
        art = "EDriGO",
        code = "cheekyrotter",
        team = { "Delicious Rice" }
    },


    key = "delrice_merc",
    attributes = {"crcr_delrice_imbuing", "chips", "mult", "hands", "discards"},
    pos = {x = 1, y = 1},
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,

    config = {delrice_can_imbue = true, max_highlighted = 3, extra = {triggered = false, scoored = false} },
    -- loc_vars = function(self, info_queue, card)
    --     return {vars = {card.ability.extra.xmult}}
    -- end,
    calculate = function(self, card, context)
        if context.individual and not card.ability.extra.triggered and context.cardarea == G.play then
            if CrissCross.Developers.cheekyrotter.is_imbued_by(card, context.other_card) then
                if not card.ability.extra.triggered then
                    card.ability.extra.triggered = true
                    ease_hands_played(1)
                    ease_discard(1)
                    return {message = localize("crcr_delrice_reload", "dictionary")}
                end
            end
            if card.ability.extra.triggered then
                return {mult =  G.GAME.current_round.discards_left + 1, chips = G.GAME.current_round.hands_left + 1}
            end
        end
        if context.end_of_round then
            card.ability.extra.triggered = false
        end
    end
}
