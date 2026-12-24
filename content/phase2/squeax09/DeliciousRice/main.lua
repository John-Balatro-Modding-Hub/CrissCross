-- 2

SMODS.Joker {
    key = "sqx_hardlight",
    mechanics = {"delrice_imbue", 'inject'},
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    attributes = {"crcr_delrice_imbuing"},
    atlas = "sqx_p2_jokers",
    pos = {x = 1, y = 1},
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,

    config = {delrice_can_imbue = true, max_highlighted = 4, extra = { inject_perc = 0, inject_perc_add = .06 }},
    loc_vars = function(self, info_queue, card)
        return {vars = { card.ability.extra.inject_perc_add * 100 }}
    end,
    calculate = function(self, card, context)
        if context.individual and CrissCross.Developers.cheekyrotter.is_imbued_by(card, context.other_card) and context.cardarea == G.play then
            card.ability.extra.inject_perc = card.ability.extra.inject_perc_add * context.other_card:get_id()
            return {
                crcr_sqx_inject = card.ability.extra.inject_perc,
                from = {'chips', G.GAME.chips},
                to = {'hand_chips', hand_chips},
            }
        end
    end
}