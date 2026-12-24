CrissCross.Developers.minty.Hat{
    key = "minty_glass_hat",
    atlas = "crcr_minty_hats_ph1",
    mechanics = {"hats"},
    pos = {x=2,y=0},
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    config = {
        extra = {
            xmult = 2,
            luck = 1,
            odds = 4
        }
    },
    shatters = true,
    loc_vars = function (self, info_queue, card)
        local luck,odds = SMODS.get_probability_vars(card, self.config.extra.luck, self.config.extra.odds, "glass_hat_shatter", false)

        return {
            vars = {
                self.config.extra.xmult,
                luck, odds
            }
        }
    end,
    calculate = function (self, card, context)
        if (context.main_scoring and context.cardarea == G.play) or (context.joker_main and context.cardarea == G.jokers) then
            card.crcrglasshatrisk = true
            return {
                xmult = self.config.extra.xmult
            }
        end

        if (context.destroy_card == card or context.after) and card.crcrglasshatrisk then
            card.crcrglasshatrisk = nil
            if SMODS.pseudorandom_probability(card, "glass_hat_shatter", self.config.extra.luck, self.config.extra.odds) then
                if context.destroy_card then
                    return {
                        remove = true
                    }
                else
                    SMODS.destroy_cards(card, {shatters = true})
                end
            end
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "minty_glass_hat_card",
    atlas = "crcr_minty_hats_ph1",
    pos = {x=2,y=0},
    config = {
        extra = {
            xmult = 2,
            luck = 1,
            odds = 4
        }
    },
    shatters = true,
    loc_vars = function (self, info_queue, card)
        local luck,odds = SMODS.get_probability_vars(card, self.config.extra.luck, self.config.extra.odds, "glass_hat_shatter", false)

        return {
            vars = {
                self.config.extra.xmult,
                luck, odds
            }
        }
    end,
    mechanics = {"hats"},
    compat_areas = {"hand", "jokers"},
    compat_types = {
        Default = true,
        Enhanced = true,
        Joker = true
    },
}