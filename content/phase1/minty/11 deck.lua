SMODS.Back{
    key = "minty_hat",
    atlas = "minty_hats_ph1",
    pos = {x=3,y=3},
    mechanics = {"hats"},
    config = {
        rate_up = 3
    },
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    --attributes = {},
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                (card and card.effect or self).config.rate_up
            }
        }
    end,
    calculate = function (self, back, context)
        if context.modify_weights then
            local starter = next(SMODS.find_card(G.GAME.crcr_minty_hat_starter))
            if starter then
                for k,v in pairs(context.pool) do
                    if v.key == G.GAME.crcr_minty_boosted_hat_key then
                        v.weight = v.weight * 3
                    end
                end
            end
        end
    end
}