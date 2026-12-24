SMODS.Joker{
    key = "minty_hat_man",
    atlas = "minty_hats_ph1",
    pos = {x=4,y=4},
    mechanics = {"hats"},
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    crcr_paired_hat = "c_crcr_minty_mystery_hat_card",
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.c_crcr_minty_mystery_hat_card
    end,
    calculate = function (self, card, context)
        if context.mod_probability and context.identifier == "crcr_mystery_hat_crit" then
            return {
                numerator = context.numerator * 3
            }
        end
    end
}