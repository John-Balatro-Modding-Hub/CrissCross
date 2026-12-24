CrissCross.Developers.minty.Hat{
    key = "minty_egg_hat",
    atlas = "crcr_minty_hats_ph1",
    pos = {x=4,y=0},
    mechanics = {"hats"},
    pixy_adjustment = 10,
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    config = {
        extra = {
            value = 1
        }
    },
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                self.config.extra.value
            }
        }
    end,
    calculate = function (self, card, context)
        if context.end_of_round and context.main_eval then
            card.ability.extra_value = (card.ability.extra_value or 0) + self.config.extra.value
            card:set_cost()
            return {
                message = localize("k_val_up"),
                message_card = card
            }
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "minty_egg_hat_card",
    atlas = "crcr_minty_hats_ph1",
    pos = {x=4,y=0},
    mechanics = {"hats"},
    compat_areas = {"jokers"},
    compat_types = {
        Joker = true
    },
    config = {
        extra = {
            value = 1
        }
    },
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                card.ability.extra.value
            }
        }
    end,
}