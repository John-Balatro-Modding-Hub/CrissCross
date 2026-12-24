CrissCross.Developers.minty.Hat{
    key = "minty_banker_hat",
    atlas = "crcr_minty_hats_ph1",
    mechanics = {"hats"},
    attributes = {"economy"},
    pos = {x=1,y=0},
    config = {
        dollars = 1
    },
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    calculate = function (self, card, context)
        if context.end_of_round and context.main_eval then
            local hat_kind_count = CrissCross.Developers.minty.count_hats().unique_count
            local dollars_per_hat = self.config.dollars
            return {
                dollars = hat_kind_count * dollars_per_hat
            }
        end
    end,
    loc_vars = function (self, info_queue, card)
        local hat_kind_count = CrissCross.Developers.minty.count_hats().unique_count
        local dollars_per_hat = self.config.dollars

        return {
            vars = {
                dollars_per_hat, hat_kind_count * dollars_per_hat
            }
        }
    end
}


CrissCross.Developers.minty.HatCard{
    key = "minty_banker_hat_card",
    atlas = "crcr_minty_hats_ph1",
    pos = {x=1,y=0},
    mechanics = {"hats"},
    attributes = {"economy"},
    compat_areas = {"jokers"},
    compat_types = {
        Joker = true,
    },
    loc_vars = function (self, info_queue, card)
        local hat_kind_count = CrissCross.Developers.minty.count_hats().unique_count
        local dollars_per_hat = SMODS.Stickers.crcr_minty_banker_hat.config.dollars

        return {
            vars = {
                dollars_per_hat, hat_kind_count * dollars_per_hat
            }
        }
    end
}