SMODS.Joker{
    key = "minty_chihiro",
    atlas = "minty_hats_ph1",
    pos = {x=2,y=4},
    mechanics = {"hats"},
    crcr_credits = {
        art = "Rui Komatsuzaki & Danganronpa art team",
        code = "minty",
    },
    config = {
        crcr_hat_capacity = 4
    },
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                card:crcr_get_hat_capacity()
            }
        }
    end
}