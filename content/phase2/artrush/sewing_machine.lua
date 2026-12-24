SMODS.Joker {
    key = "artrush_sewing_machine",

    atlas = "crcr_artrush_phase2jokers",
    pos = { x = 3, y = 0 },
    rarity = 2,
    cost = 6,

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

    mechanics = { "contraptions", "cache" },
    attributes = { "modify_card", },
    crcr_credits = {
        code = "notmario",
        art = "Lusha",
        team = "Artrush",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.current, card.ability.extra.requirement, } }
    end,
    crank = function(self, card, source)
        card.ability.extra.current = card.ability.extra.current + 1
        if card.ability.extra.current >= card.ability.extra.requirement then
            G.E_MANAGER:add_event(Event({
                func = function()
                    local pool = {}
                    for _, other_card in ipairs(G.crcr_cache.cards) do
                        if (not next(SMODS.get_enhancements(other_card))) or (not other_card.edition) or (not other_card.seal) then
                            pool[#pool + 1] = other_card
                        end
                    end

                    if #pool >= 1 then
                        local other_card = pseudorandom_element(pool, "sewing_machine")
                        other_card:set_ability(SMODS.poll_enhancement{
                            guaranteed = true,
                            key = 'sewing_machine'
                        })
                        other_card:set_edition(SMODS.poll_edition {
                            guaranteed = true,
                            key = 'sewing_machine'
                        }, true, true)
                        other_card:set_seal(SMODS.poll_seal {
                            guaranteed = true,
                            key = 'sewing_machine'
                        }, true, true)
                        other_card:juice_up(0.3, 0.3)
                    end
                    return true
                end
            }))
            SMODS.calculate_effect ({ message = localize "k_active_ex" }, card)

            card.ability.extra.current = card.ability.extra.current - card.ability.extra.requirement
            SMODS.calculate_effect ({ message = localize "k_reset", colour = G.C.RED }, card)
        else
            SMODS.calculate_effect ({ message = card.ability.extra.current.."/"..card.ability.extra.requirement }, card)
        end
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}
