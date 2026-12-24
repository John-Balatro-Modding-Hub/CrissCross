CrissCross.Developers.minty.Hat{
    key = "minty_wizard_hat",
    atlas = "crcr_minty_hats_ph1",
    pos = {x=1,y=1},
    mechanics = {"hats", "delrice_imbue"},
    attributes = {"crcr_delrice_imbuing"},
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    loc_vars = function (self, info_queue, card)
        local count = card.ability.delrice_imbued and #CrissCross.Developers.cheekyrotter.get_imbued_cards(card) or 1

        if not card.ability.delrice_imbued then
            info_queue[#info_queue+1] = {set = "Other", key = "crcr_delrice_can_imbue", vars = {count}}
        end

        return {
            vars = {
                count == 1 and "" or "s"
            }
        }
    end,
    attached_use = function (self, card)
        local cards = CrissCross.Developers.minty.get_all_highlighted(card, {"hand"})

        CrissCross.Developers.cheekyrotter:imbue(card, G.hand, nil, cards)
    end,
    attached_can_use = function (self, card)
        if card.ability.delrice_imbued then return false end

        local cards = CrissCross.Developers.minty.get_all_highlighted(card, {"hand"})

        return #cards == 1
    end,
    get_attached_use_text = function (self, card)
        return {
            title = localize("b_delrice_imbue"),
            button_colour = G.C.PURPLE,
            suppress = card.ability.delrice_imbued
        }
    end,
    calculate = function (self, card, context)
        if context.repetition and CrissCross.Developers.cheekyrotter.is_imbued_by(card, context.other_card) then
            return {
                repetitions = 1
            }
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "minty_wizard_hat_card",
    atlas = "crcr_minty_hats_ph1",
    pos = {x=1,y=1},
    mechanics = {"hats", "delrice_imbue"},
    compat_areas = {"jokers"},
    compat_types = {
        Joker = true
    },
    loc_vars = function (self, info_queue, card)
        local amt = 1 --I don't know how with my setup to code this into the consumeable and properly get transferred into the sticker. So hard coded 1 it is :V

        info_queue[#info_queue+1] = {set = "Other", key = "crcr_delrice_can_imbue", vars = {amt}}

        return {
            vars = {
                amt
            }
        }
    end
}