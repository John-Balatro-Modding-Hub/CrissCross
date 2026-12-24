SMODS.Atlas {
    key = "crcr_iamarta_hats",
    path = "phase2/iamarta/minty/hats.png",
    px = 71,
    py = 95,
}

CrissCross.Developers.minty.Hat{
    key = "arta_collector",
    atlas = "crcr_iamarta_hats",
    mechanics = {"hats", "cache"},
    attributes = {"xchips"},
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    },
    config = {
        extra = {
            xchips = 2
        }
    },
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                self.config.extra.xchips
            }
        }
    end,
    calculate = function (self, card, context)
        if context.joker_main then
            return {xchips = self.config.extra.xchips}
        end
        if context.after and #G.crcr_cache.cards == 0 and context.destroy_card == card then
            return {remove = true}
        end
        if (context.destroy_card == card or context.after) and #G.crcr_cache.cards == 0 then
            if context.destroy_card then
                return {
                    remove = true
                }
            else
                SMODS.destroy_cards(card)
            end
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "arta_collector_card",
    atlas = "crcr_iamarta_hats",
    attributes = {"xchips"},
    config = {
        extra = {
            xchips = 2
        }
    },
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                self.config.extra.xchips
            }
        }
    end,
    mechanics = {"hats", "cache"},
    compat_areas = {"jokers"},
    compat_types = {
        Joker = true
    },
}
