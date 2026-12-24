CrissCross.Developers.minty.Hat{
    key = "minty_steampunk_hat",
    atlas = "crcr_minty_steampunk_hat",
    pos = {x=0,y=0},
    pixel_size = {w=142, h=95},
    display_size = {w=142, h=95},
    mechanics = {"hats", "contraptions"},
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    loc_vars = function (self, info_queue, card)
        local left_card, right_card
        for i,v in ipairs(card.area.cards) do
            if v == card then
                left_card = card.area.cards[i-1]
                right_card = card.area.cards[i+1]
            end
        end
        local ccl, ccr
        if left_card and left_card.config.center.crank then
            ccl = true
        end
        if right_card and right_card.config.center.crank then
            ccr = true
        end
        return {
            vars = {
                "<-"..(ccl and localize("k_compatible") or localize("k_incompatible")),
                (ccr and localize("k_compatible") or localize("k_incompatible")).."->",
                colours = {
                    ccl and G.C.GREEN or G.C.RED,
                    ccr and G.C.GREEN or G.C.RED,
                }
            }
        }
    end,
    calculate = function (self, card, context)
        if context.joker_main then
            local left_card, right_card
            for i,v in ipairs(card.area.cards) do
                if v == card then
                    left_card = card.area.cards[i-1]
                    right_card = card.area.cards[i+1]
                end
            end
            if left_card then
                CrissCross.Teams.Artrush.crank(left_card, card, 1)
            end
            if right_card then
                CrissCross.Teams.Artrush.crank(right_card, card, 1)
            end
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "minty_steampunk_hat_card",
    atlas = "crcr_minty_steampunk_hat",
    pos = {x=0,y=0},
    pixel_size = {w=142, h=95},
    display_size = {w=142, h=95},
    mechanics = {"hats", "contraptions"},
    compat_areas = {"jokers"},
    compat_types = {
        Joker = true
    },
}