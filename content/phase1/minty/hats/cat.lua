do return end

CrissCross.Developers.minty.Hat{
    key = "minty_cat_hat",
    atlas = "crcr_minty_hats_ph1",
    pos = {x=0,y=0},
    mechanics = {"hats"},
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    calculate = function (self, card, context)
        
    end
}

CrissCross.Developers.minty.HatCard{
    key = "minty_cat_hat_card",
    mechanics = {"hats"},
    atlas = "crcr_minty_hats_ph1",
    pos = {x=0,y=0},
    compat_areas = {"hand", "jokers"},
    compat_types = {
        Default = true,
        Enhanced = true,
        Joker = true
    },
}