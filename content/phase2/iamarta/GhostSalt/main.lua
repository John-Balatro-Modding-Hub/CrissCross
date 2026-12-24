SMODS.Atlas {
    key = "crcr_iamarta_dice",
    path = "phase2/iamarta/GhostSalt/dice.png",
    px = 31,
    py = 31,
}

CrissCross.Dice.Die {
    key = "arta_notadie",
    atlas = "crcr_iamarta_dice",
    pos = { x = 0, y = 0 },
    mechanics = {"cache"},
    crcr_roll_sound = "card1",
    crcr_die_pips = {
        { key = "die_face_crcr_1", pos = { x = 0, y = 0 } },
        { key = "die_face_crcr_1", pos = { x = 0, y = 0 } },
        { key = "die_face_crcr_1", pos = { x = 0, y = 0 } },
        { key = "die_face_crcr_arta_jack", pos = { x = 1, y = 0 } },
        { key = "die_face_crcr_arta_queen", pos = { x = 2, y = 0 } },
        { key = "die_face_crcr_arta_king", pos = { x = 3, y = 0 } },
    },
    crcr_credits = {
        art = "iamarta",
        code = "iamarta",
    }
}

CrissCross.Dice.Face {
    key = "arta_jack",
    config = { extra = { chips = 11 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.chips } }
    end,
    calculate = function(self, die, config, context)
        if context.individual and context.cardarea == G.crcr_cache then
            context.other_card.ability.perma_bonus = (context.other_card.ability.perma_bonus or 0) + config.extra.chips
            return {
                message = localize("k_upgrade_ex"),
                colour = G.C.CHIPS
            }
        end
    end
}

CrissCross.Dice.Face {
    key = "arta_queen",
    config = {extra = {mult = 12}},
    loc_vars = function(self, info_queue, face, config)
        return {vars = {config.extra.mult}}
    end,
    calculate = function(self, die, config, context)
        if context.individual and context.cardarea == G.crcr_cache then
            return {mult = config.extra.mult}
        end
    end
}

CrissCross.Dice.Face {
    key = "arta_king",
    calculate = function(self, die, config, context)
        if context.card_cached then
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.15,
                func = function()
                    context.other_card:flip()
                    play_sound("card1")
                    context.other_card:juice_up(0.3, 0.3)
                    return true
                end
            }))
            delay(0.2)
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.1,
                func = function()
                    assert(SMODS.change_base(context.other_card, nil, "King"))
                    return true
                end
            }))
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.15,
                func = function()
                    context.other_card:flip()
                    play_sound("tarot2")
                    context.other_card:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
    end
}
