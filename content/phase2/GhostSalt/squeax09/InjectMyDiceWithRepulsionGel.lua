SMODS.Atlas {
    key = "DiceInjection",
    path = "phase2/GhostSalt/squeax09/CrissCrossInjectionDie.png",
    px = 31,
    py = 31,
}

CrissCross.Dice.Die {
    key = "formallynumericisedgamblingcube",
    pos = { x = 0, y = 0 },
    atlas = "DiceInjection",
    crcr_die_pips = {
        { key = "die_face_crcr_01", pos = { x = 0, y = 0 } },
        { key = "die_face_crcr_02", pos = { x = 1, y = 0 } },
        { key = "die_face_crcr_03", pos = { x = 2, y = 0 } },
        { key = "die_face_crcr_04", pos = { x = 3, y = 0 } },
        { key = "die_face_crcr_05", pos = { x = 4, y = 0 } },
        { key = "die_face_crcr_06", pos = { x = 5, y = 0 } }
    },
    mechanics = { "dice", "inject" },
    attributes = { "c_to_m", "m_to_c" },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

CrissCross.Dice.Die {
    key = "survival",
    pos = { x = 1, y = 0 },
    atlas = "DiceInjection",
    crcr_die_pips = {
        { key = "die_face_crcr_02", pos = { x = 0, y = 1 } },
        { key = "die_face_crcr_03", pos = { x = 1, y = 1 } },
        { key = "die_face_crcr_5",  pos = { x = 2, y = 1 } },
        { key = "die_face_crcr_5",  pos = { x = 2, y = 1 } },
        { key = "die_face_crcr_5",  pos = { x = 2, y = 1 } },
        { key = "die_face_crcr_5",  pos = { x = 2, y = 1 } }
    },
    mechanics = { "dice", "inject" },
    attributes = { "c_to_m" },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}






CrissCross.Dice.Face {
    key = "01",
    crcr_number = 1,
    config = { extra = { inject = 10 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.inject } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                crcr_sqx_inject = config.extra.inject / 100,
                from = { "hand_chips", hand_chips },
                to = { "mult", mult }
            }
        end
    end,
    apply = function(self, die, config)
        if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                trigger = "before",
                func = function()
                    SMODS.add_card { set = "Spectral", key_append = "crcr_dice_01_spectral" }
                    die:juice_up()
                    G.GAME.consumeable_buffer = 0
                    return true
                end
            }))
            card_eval_status_text(die, "extra", nil, nil, nil, {
                message = localize("k_plus_spectral"),
                colour = G.C.SECONDARY_SET.Spectral
            })
        else
            card_eval_status_text(die, "extra", nil, nil, nil,
                { message = localize("k_no_room_ex"), colour = G.C.RED })
        end
    end
}

CrissCross.Dice.Face {
    key = "02",
    crcr_number = 2,
    config = { extra = { inject = 20, hand_size = 2 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.inject, config.extra.hand_size } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                crcr_sqx_inject = config.extra.inject / 100,
                from = { "hand_chips", hand_chips },
                to = { "mult", mult }
            }
        end
    end,
    apply = function(self, die, config)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.hand:change_size(config.extra.hand_size)
                return true
            end
        }))
        card_eval_status_text(die, "extra", nil, nil, nil,
            { message = localize { type = "variable", key = "a_handsize", vars = { config.extra.hand_size } } })
    end,
    remove = function(self, die, config)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.hand:change_size(-config.extra.hand_size)
                return true
            end
        }))
        card_eval_status_text(die, "extra", nil, nil, nil,
            { message = localize { type = "variable", key = "a_handsize_minus", vars = { config.extra.hand_size } } })
    end
}

CrissCross.Dice.Face {
    key = "03",
    crcr_number = 3,
    config = { extra = { inject = 30, added_value = 3 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.inject, config.extra.added_value } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                crcr_sqx_inject = config.extra.inject / 100,
                from = { "hand_chips", hand_chips },
                to = { "mult", mult }
            }
        end
    end,
    apply = function(self, die, config)
        G.E_MANAGER:add_event(Event({
            func = function()
                die.ability.extra_value = die.ability.extra_value + config.extra.added_value
                die:set_cost()
                card_eval_status_text(die, "extra", nil, nil, nil, {
                    message = localize("k_val_up"),
                    colour = G.C.MONEY
                })
                return true
            end
        }))
    end
}

CrissCross.Dice.Face {
    key = "04",
    crcr_number = 4,
    config = { extra = { inject = 40 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.inject } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                crcr_sqx_inject = config.extra.inject / 100,
                from = { "mult", mult },
                to = { "hand_chips", hand_chips }
            }
        end
    end
}

CrissCross.Dice.Face {
    key = "05",
    crcr_number = 5,
    config = { extra = { inject = 50 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.inject } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                crcr_sqx_inject = config.extra.inject / 100,
                from = { "mult", mult },
                to = { "hand_chips", hand_chips }
            }
        end
    end
}

CrissCross.Dice.Face {
    key = "06",
    crcr_number = 6,
    config = { extra = { inject = 60 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.inject } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                crcr_sqx_inject = config.extra.inject / 100,
                from = { "mult", mult },
                to = { "hand_chips", hand_chips }
            }
        end
    end
}
