SMODS.Atlas {
    key = "crcr_iamarta_inject",
    path = "phase2/iamarta/squeax09/jokers.png",
    px = 71,
    py = 95,
}


SMODS.Joker {
    key = "arta_transfusion",
    mechanics = {"cache", "inject"},
    attributes = {"enhancement", "m_to_c"},
    blueprint_compat = true,
    rarity = 2,
    cost = 6,
    atlas = "crcr_iamarta_inject",
    config = {extra = {
        percent = 0.2
    }},
    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.extra.percent * 100}}
    end,
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    },
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                crcr_sqx_inject = card.ability.extra.percent,
                from = {"mult", mult},
                to = {"hand_chips", hand_chips}
            }
        end
        if context.after and #G.crcr_cache.cards > 0 then
            local target = pseudorandom_element(G.crcr_cache.cards, "crcr_arta_transfusion")
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.15,
                func = function()
                    target:flip()
                    play_sound("card1")
                    target:juice_up(0.3, 0.3)
                    return true
                end
            }))
            delay(0.2)
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.1,
                func = function()
                    target:set_ability(SMODS.poll_enhancement({guaranteed = true, type_key = "crcr_arta_transfusion"}), nil, true)
                    return true
                end
            }))
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.15,
                func = function()
                    target:flip()
                    play_sound("tarot2")
                    target:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
    end
}