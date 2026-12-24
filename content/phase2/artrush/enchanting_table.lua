SMODS.Joker {
    key = "artrush_enchanting_table",

    atlas = "crcr_artrush_phase2jokers",
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 6,

    gear_atlas = "crcr_artrush_gear_enchtable",

    config = {
        contraption = true,
        extra = {
            current = 0,
            requirement = 3,
        }
    },

    eternal_compat = true,
    blueprint_compat = false,
    perishable_compat = false,

    mechanics = { "contraptions", "wdg_status" },
    attributes = { },
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.current, card.ability.extra.requirement, } }
    end,
    crank = function(self, card, source)
        card.ability.extra.current = card.ability.extra.current + 1
        if card.ability.extra.current >= card.ability.extra.requirement then
            local pool = {}
            for _, other_card in ipairs(G.I.CARD) do
    			if other_card.is and other_card:is(Card) then
    				if other_card.ability.crcr_wdg_statuses then
                        for status, _ in pairs(other_card.ability.crcr_wdg_statuses) do
           					pool[#pool + 1] = other_card
                            break
                  		end
    				end
    			end
    		end

            if #pool >= 1 then
                local other_card = pseudorandom_element(pool, "enchanting_table")
                G.E_MANAGER:add_event(Event({
                    func = function()
                        for status, _ in pairs(other_card.ability.crcr_wdg_statuses) do
                 			CrissCross.WingGaster.add_status({
                				card = other_card,
                				status = status,
                				amount = 1
                 			})
                  		end
                        return true
                    end
                }))
                SMODS.calculate_effect ({ message = localize "k_active_ex" }, card)
            end

            card.ability.extra.current = card.ability.extra.current - card.ability.extra.requirement
            SMODS.calculate_effect ({ message = localize "k_reset", colour = G.C.RED }, card)
        else
            SMODS.calculate_effect ({ message = card.ability.extra.current.."/"..card.ability.extra.requirement }, card)
        end
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}
