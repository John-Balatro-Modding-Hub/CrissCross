SMODS.Joker {
    key = "artrush_clockwork_virus",

    atlas = "crcr_artrush_phase2jokers",
    pos = { x = 2, y = 1 },
    rarity = 2,
    cost = 6,

    gear_atlas = "crcr_artrush_gear_217",

    config = {
        contraption = true,
        extra = {
            current = 0, requirement = 4
        }
    },

    eternal_compat = true,
    blueprint_compat = false,
    perishable_compat = false,

    mechanics = { "contraptions", "delrice_imbue" },
    attributes = {},
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.requirement, card.ability.extra.requirement - card.ability.extra.current } }
    end,
    crank = function(self, card, source)
        card.ability.extra.current = card.ability.extra.current + 1
        if card.ability.extra.current >= card.ability.extra.requirement then
            card.ability.extra.current = 0

            local candidates = {}
            for _, v in ipairs(G.hand.cards) do
                if not CrissCross.Developers.cheekyrotter.is_imbued_by(card, v) then
                    candidates[#candidates + 1] = v
                end
            end

            if next(candidates) then
                local chosen = pseudorandom_element(candidates, pseudoseed("j_crcr_artrush_clockwork_virus_imbue"))
                CrissCross.Developers.cheekyrotter:imbue(card, nil, nil, { chosen })
            else
                SMODS.calculate_effect({ message = localize "k_imbue_fail_ex", colour = G.C.RED }, card)
            end
        else
            SMODS.calculate_effect({ message = card.ability.extra.current .. "/" .. card.ability.extra.requirement },
                card)
        end
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and CrissCross.Developers.cheekyrotter.is_imbued_by(card, context.other_card) then
            local contraptions = {}
            for _, other_card in ipairs(G.jokers.cards) do
                if other_card.ability.contraption and other_card.config.center.key ~= self.key then
                    contraptions[#contraptions + 1] = other_card
                end
            end

            if next(contraptions) then
                context.other_card.ability.crcr_clockwork_virus_no = (context.other_card.ability.crcr_clockwork_virus_no or 0) + 1
                local other_card = pseudorandom_element(contraptions, "j_crcr_artrush_clockwork_virus_crank")

                CrissCross.Teams.Artrush.crank(other_card, card, 1)
            end
        end

        if context.destroy_card and context.cardarea == G.play and (context.destroy_card.ability.crcr_clockwork_virus_no or 0) >= 3 then
            return { remove = true }
        end
    end
}
