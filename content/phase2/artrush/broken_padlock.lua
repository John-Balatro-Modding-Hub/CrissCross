SMODS.Joker {
    key = "artrush_broken_padlock",

    atlas = "crcr_artrush_phase2jokers",
    pos = { x = 0, y = 1 },
    rarity = 1,
    cost = 4,

    config = {
        extra = { active = false, last_seen = 0 }
    },

    eternal_compat = true,
    blueprint_compat = false,
    perishable_compat = false,

    mechanics = { "contraptions", "keys" },
    attributes = { },
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { } }
    end,

    calculate = function(self, card, context)
        if G.GAME.crisscross_keys and #G.GAME.crisscross_keys < card.ability.extra.last_seen and not card.ability.extra.active then
            card.ability.extra.active = true
            return {
                message = localize "k_active_ex"
            }
        end
        card.ability.extra.last_seen = #(G.GAME.crisscross_keys or {})

        if context.setting_blind and card.ability.extra.active then
            card.ability.extra.active = false
            local contraptions = {}
            for _, other_card in ipairs(G.jokers.cards) do
                if other_card.ability.contraption then
                    contraptions[#contraptions + 1] = other_card
                end
            end
            if #contraptions > 0 then
                pseudoshuffle(contraptions, "broken_padlock")
                if contraptions[1] then CrissCross.Teams.Artrush.crank(contraptions[1], card, 1) end
                if contraptions[2] then CrissCross.Teams.Artrush.crank(contraptions[2], card, 1) end
            end
        end
    end
}
