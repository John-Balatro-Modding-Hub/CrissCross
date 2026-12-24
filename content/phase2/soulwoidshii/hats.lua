SMODS.Atlas {
    key = "atypicalhats",
    path = "phase2/soulwoidshii/hats.png",
    px = 71,
    py = 95,
}
CrissCross.Developers.minty.Hat{
    key = "mad_hat",
    atlas = "atypicalhats",
    mechanics = {"hats", "atypical_operation"},
    pos = {x=0,y=0},
    crcr_credits = {
        art = "Soulware",
        code = "Soulware",
    },
    config = {
        extra = {
            base = 10.6,
        }
    },
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                self.config.extra.base,
            }
        }
    end,
    calculate = function (self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:get_id() == 2 then
            return {
                base_chips = self.config.extra.base
            }
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "mad_hat_card",
    atlas = "atypicalhats",
    pos = {x=0,y=0},
    config = {
        extra = {
            base = 10.6,
        }
    },
    crcr_credits = {
        art = "Soulware",
        code = "Soulware",
    },
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                self.config.extra.base,
            }
        }
    end,
    mechanics = {"hats", "atypical_operation"},
    compat_areas = {"jokers"},
    compat_types = {
        Joker = true
    },
}