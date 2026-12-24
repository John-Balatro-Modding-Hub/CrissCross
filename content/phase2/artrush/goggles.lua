SMODS.Atlas {
    key = "crcr_artrush_phase2_goggles",
    path = "phase2/artrush/goggles.png",
    px = 71,
    py = 95,
}

CrissCross.Developers.minty.Hat{
    key = "artrush_goggles",
    atlas = "crcr_artrush_phase2_goggles",
    mechanics = {"hats", "contraptions"},
    attributes = {"joker"},
    pos = {x=0,y=0},
    config = {
        dollars = 1
    },
    crcr_credits = {
        art = "notmario",
        code = "notmario",
        team = "Artrush",
    },
    calculate = function (self, card, context)
        if context.end_of_round and context.main_eval then
            local contraptions = {}
            for _, other_card in ipairs(G.jokers.cards) do
                if other_card.ability.contraption then
                    contraptions[#contraptions + 1] = other_card
                end
            end

            if #contraptions > 0 then
                local other_card = pseudorandom_element(contraptions, "artrush_goggles")
                CrissCross.Teams.Artrush.crank(other_card, card, 1)
            end
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "artrush_goggles_card",
    atlas = "crcr_artrush_phase2_goggles",
    pos = {x=0,y=0},
    mechanics = {"hats", "contraptions"},
    compat_areas = {"jokers"},
    crcr_credits = {
        art = "notmario",
        code = "notmario",
    },
    compat_types = {
        Joker = true
    },
}
