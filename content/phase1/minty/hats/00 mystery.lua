CrissCross.Developers.minty.Hat{
    key = "minty_mystery_hat",
    atlas = "crcr_minty_hats_ph1",
    pos = {x=0,y=0},
    mechanics = {"hats"},
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    calculate = function (self, card, context)
        local effect_amounts = {
            chips = 10,
            mult = 3,
            dollars = 1
        }
        local effect_crit_amounts = {
            chips = 250,
            mult = 20,
            dollars = 25
        }

        if (context.main_scoring and context.cardarea == G.play) or (context.joker_main and context.cardarea == G.jokers) then
            local eff = pseudorandom_element({"chips", "mult", "dollars"}, "crcr_mystery_hat_effect")
            local crit = SMODS.pseudorandom_probability(card, "crcr_mystery_hat_crit", 1, 20)
            if crit then
                local num = math.random(3)
                return {
                    message = "Critical hit!",
                    sound = "crcr_minty_crit_"..num,
                    volume = 0.6,
                    extra = {
                        [eff] = effect_crit_amounts[eff]
                    }
                }
            else
                return {
                    [eff] = effect_amounts[eff]
                }
            end
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "minty_mystery_hat_card",
    mechanics = {"hats"},
    compat_areas = {"hand", "jokers"},
    compat_types = {
        Default = true,
        Enhanced = true,
        Joker = true
    },
}