CrissCross.Developers.minty.Hat{
    key = "minty_baseball_hat",
    atlas = "crcr_minty_hats_ph1",
    mechanics = {"hats"},
    pos = {x=3,y=0},
    pixy_adjustment = 10,
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
}

CrissCross.Developers.minty.HatCard{
    key = "minty_baseball_hat_card",
    mechanics = {"hats"},
    pos = {x=3,y=0},
    compat_areas = {"jokers"},
    compat_types = {
        Joker = true
    },
}

local israrity = Card.is_rarity
function Card:is_rarity(rarity)
    if (rarity == "Uncommon" or rarity == 2) and self.ability.crcr_minty_baseball_hat then
        return true
    end
    return israrity(self, rarity)
end