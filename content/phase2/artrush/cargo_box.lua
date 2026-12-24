SMODS.Joker {
    key = "artrush_cargo_box",

    atlas = "crcr_artrush_phase2jokers",
    pos = { x = 2, y = 0 },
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

    mechanics = { "contraptions", "cache", },
    attributes = { },
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { } }
    end,
    crank = function(self, card, source)
        G.E_MANAGER:add_event(Event({
            func = function()
                if #G.hand.cards > 0 then
                    if #G.crcr_cache.cards >= G.crcr_cache.config.card_limit then
                        local out_card = G.crcr_cache.cards[1]
                        G.crcr_cache:remove_card(out_card)
                        G.hand:emplace(out_card)
                    end
                    local in_card = G.hand.cards[1]
                    G.hand:remove_card(in_card)
                    G.crcr_cache:emplace(in_card)
                end
                return true
            end
        }))
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}
