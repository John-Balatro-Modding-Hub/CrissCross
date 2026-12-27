SMODS.Joker {
    key = 'delrice_idea5',
    atlas = 'delrice_cards_phase2',
    pos = { x = 0, y = 1 },
      crcr_credits = {
        art = "EDriGO",
        code = "cheekyrotter",
        team = { "Delicious Rice" }
    },

    mechanics = {'delrice_imbue', 'wheel', 'chunks_alt_blinds'},
    attributes = {"crcr_delrice_imbuing", "crcr_imbue_stackable", "mult"},
    config = {max_highlighted = 4, max_stacks = 5, extra = {mult = 2}},
    rarity = 1,
    cost = 3,
    blueprint_compat = false,
    loc_vars = function(self, info_queue, card)
        local ex = card.ability.extra
        return { 
            vars = {
                ex.mult
            }
        }
    end,
    calculate = function(self, card, context)
        local ex = card.ability.extra
        local game = G.GAME
        if context.first_hand_drawn and game.chunks_alt_score then
            local _cards = {}
            for i, v in ipairs(context.hand_drawn) do
                print(i)
                if CrissCross.Developers.cheekyrotter.can_stack(card, v) then
                    table.insert(_cards, v)
                end
            end
            if #_cards > 0 then
                CrissCross.Developers.cheekyrotter.imbue({}, card, nil, nil, _cards, nil, 1)
            end
        end
        if context.individual and context.cardarea == G.play and CrissCross.Developers.cheekyrotter.is_imbued_by(card, context.other_card) then
            return {mult = ex.mult * context.other_card.crcr_delrice_imbues[card.ability.delrice_imbue_id]}
        end
    end,
    set_ability = function(self, card, initial, delay_sprites)
        card.ability.delrice_imbued = true
    end,
    add_to_deck = function(self, card, from_debuff)
        CrissCross.Developers.cheekyrotter.imbue({}, card, nil, nil, {}, true, 0)
    end
}