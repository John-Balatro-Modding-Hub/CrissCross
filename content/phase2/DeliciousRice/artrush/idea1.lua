local stacks = 13

SMODS.Joker {
    key = "delrice_idea1",

    rarity = 2,
    cost = 6,

    gear_pos = { 0.5, 0 },

    config = {
        contraption = true,
        max_highlighted = 5,
        max_stacks = stacks,
        extra = {
            mult = 2,
            denom = stacks
        }
    },

    eternal_compat = true,
    -- blueprint_compat = true,
    perishable_compat = true,

    mechanics = { "contraptions", "delrice_imbue"},
    attributes = {"crcr_delrice_imbuing", "crcr_imbue_stackable", "chance", "mult", "destroy_card"},
    atlas = 'delrice_cards_phase2',
    pos = { x = 0, y = 0 },
      crcr_credits = {
        art = "EDriGO",
        code = "cheekyrotter",
        team = { "Delicious Rice" }
    },

    loc_vars = function(self, info_queue, card)
        local ex = card.ability.extra
        return { vars = { ex.mult, ex.denom } }
    end,
    crank = function(self, card, source)
        local _cards = CrissCross.Developers.cheekyrotter.get_imbued_cards(card)
        CrissCross.Developers.cheekyrotter.imbue(self, card, nil, nil, _cards, nil, 1)
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and CrissCross.Developers.cheekyrotter.is_imbued_by(card, context.other_card) then
            local ex = card.ability.extra
            local _stacks = context.other_card.crcr_delrice_imbues[card.ability.delrice_imbue_id]
            if _stacks == ex.denom or SMODS.pseudorandom_probability(card, "dr_idea1_destroy", _stacks, ex.denom, nil, true) then
                context.other_card.noooooyouinstaKILLEDmewhatthefuckiswrongwithyou = true
            end
            return {mult = ex.mult * context.other_card.crcr_delrice_imbues[card.ability.delrice_imbue_id]}
        end
        if context.destroying_card then
            if context.destroying_card.noooooyouinstaKILLEDmewhatthefuckiswrongwithyou == true then
                return {remove = true}
            end
        end
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
    -- set_ability = function(self, card, initial, delay_sprites)
    --     card.ability.delrice_imbued = true
    -- end,
    -- add_to_deck = function(self, card, from_debuff)
    --     CrissCross.Developers.cheekyrotter.imbue({}, card, nil, nil, {}, true, 0)
    -- end
}