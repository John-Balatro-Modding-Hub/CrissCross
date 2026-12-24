SMODS.Atlas {
    key = "DieTechnicolour",
    path = "phase2/GhostSalt/zzzzz technicolour/CrissCrossDiceTechnicolour.png",
    px = 31,
    py = 31,
}

CrissCross.Dice.Die {
    key = "arrow",
    pos = { x = 0, y = 0 },
    atlas = "DieTechnicolour",
    crcr_die_pips = {
        { key = "die_face_crcr_up",            pos = { x = 0, y = 0 } },
        { key = "die_face_crcr_left",          pos = { x = 1, y = 0 } },
        { key = "die_face_crcr_down",          pos = { x = 2, y = 0 } },
        { key = "die_face_crcr_right",         pos = { x = 3, y = 0 } },
        { key = "die_face_crcr_clockwise",     pos = { x = 4, y = 0 } },
        { key = "die_face_crcr_anticlockwise", pos = { x = 5, y = 0 } }
    },
    mechanics = { "hats", "wdg_status", "contraptions" },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

CrissCross.Dice.Face {
    key = "up",
    apply = function(self, die, config)
        if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.add_card { set = "crcr_minty_hat_card", key_append = "crcr_die_face_up_hat" }
                    die:juice_up()
                    G.GAME.consumeable_buffer = 0
                    return true
                end
            }))
            card_eval_status_text(die, "extra", nil, nil, nil, {
                message = "+1 " .. localize("k_crcr_minty_hat_card"),
                colour = G.C.FILTER
            })
        else
            card_eval_status_text(die, "extra", nil, nil, nil,
                { message = localize("k_no_room_ex"), colour = G.C.RED })
        end
    end
}

CrissCross.Dice.Face {
    key = "left",
    config = { extra = { chips = 77 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.chips } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return { chips = config.extra.chips }
        end
    end
}

CrissCross.Dice.Face {
    key = "down",
    apply = function(self, die, config)
        if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.add_card { set = "crcr_wdg_Potion", key_append = "crcr_die_face_down_potion" }
                    die:juice_up()
                    G.GAME.consumeable_buffer = 0
                    return true
                end
            }))
            card_eval_status_text(die, "extra", nil, nil, nil, {
                message = localize("k_plus_potion"),
                colour = G.C.FILTER
            })
        else
            card_eval_status_text(die, "extra", nil, nil, nil,
                { message = localize("k_no_room_ex"), colour = G.C.RED })
        end
    end
}

CrissCross.Dice.Face {
    key = "right",
    config = { extra = { mult = 11 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.mult } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return { mult = config.extra.mult }
        end
    end
}

CrissCross.Dice.Face {
    key = "clockwise",
    apply = function(self, die, config)
        local contraptions = {}
        for _, other_card in ipairs(G.jokers.cards) do
            if other_card.ability.contraption then
                contraptions[#contraptions + 1] = other_card
            end
        end

        if next(contraptions) then
            local other_card = contraptions[1]
            CrissCross.Teams.Artrush.crank(other_card, die, 1)
            card_eval_status_text(die, "extra", nil, nil, nil,
                { message = localize("k_crcr_cranked_ex"), colour = G.C.FILTER })
        else
            card_eval_status_text(die, "extra", nil, nil, nil,
                { message = localize("k_crcr_no_contraptions_ex"), colour = G.C.RED })
        end
    end
}

CrissCross.Dice.Face {
    key = "anticlockwise",
    calculate = function(self, die, config, context)
        if context.before and G.GAME.current_round.hands_left == 0 then
            local contraptions = {}
            for _, other_card in ipairs(G.jokers.cards) do
                if other_card.ability.contraption then
                    contraptions[#contraptions + 1] = other_card
                end
            end

            if next(contraptions) then
                for _, v in ipairs(contraptions) do
                    CrissCross.Teams.Artrush.crank(v, die, 1)
                end
                card_eval_status_text(die, "extra", nil, nil, nil,
                    { message = localize("k_crcr_cranked_ex"), colour = G.C.FILTER })
            else
                card_eval_status_text(die, "extra", nil, nil, nil,
                    { message = localize("k_crcr_no_contraptions_ex"), colour = G.C.RED })
            end
        end
    end
}














CrissCross.Dice.Die {
    key = "technicolour",
    pos = { x = 0, y = 0 },
    atlas = "DieTechnicolour",
    crcr_die_pips = {
        { key = "die_face_crcr_01",          pos = { x = 0, y = 1 } },
        { key = "die_face_crcr_ii",          pos = { x = 1, y = 1 } },
        { key = "die_face_crcr_up",          pos = { x = 2, y = 1 } },
        { key = "die_face_crcr_down",        pos = { x = 3, y = 1 } },
        { key = "die_face_crcr_clockwise",   pos = { x = 4, y = 1 } },
        { key = "die_face_crcr_telescopium", pos = { x = 5, y = 1 } }
    },
    mechanics = { "dice", "inject", "wheel", "hats", "wdg_status", "contraptions", "keys" },
    attributes = { "c_to_m" },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

CrissCross.Dice.Face {
    key = "telescopium",
    apply = function(self, die, config)
        if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.add_card { set = "crcr_keys_consumables", key_append = "crcr_die_telescopium_key" }
                    die:juice_up()
                    G.GAME.consumeable_buffer = 0
                    return true
                end
            }))
            card_eval_status_text(die, "extra", nil, nil, nil, {
                message = "+1 " .. localize("k_crcr_key"),
                colour = G.C.FILTER
            })
        else
            card_eval_status_text(die, "extra", nil, nil, nil,
                { message = localize("k_no_room_ex"), colour = G.C.RED })
        end
    end
}
