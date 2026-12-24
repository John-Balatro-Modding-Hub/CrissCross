-- 2

SMODS.Atlas {
    key = "sqx_dice",
    path = "phase2/squeax09/GhostSalt/sqx_dice.png",
    px = 31,
    py = 31,
}

-- for testing lmao
--[[
SMODS.add_card { key = "die_crcr_sqx_aperture" }
G.crcr_dice_area.cards[1]:crcr_roll_die()
]]

CrissCross.Dice.Die {
    key = "sqx_aperture",
    atlas = "crcr_sqx_dice",
    mechanics = { "dice", "inject" },
    pos = { x = 0, y = 0 },
    crcr_die_pips = {
        { key = "die_face_crcr_ap_cake", pos = { x = 0, y = 0 } },
        { key = "die_face_crcr_ap_turret", pos = { x = 1, y = 0 }, no_init = true },
        { key = "die_face_crcr_ap_goo", pos = { x = 2, y = 0 }, no_init = true },
        { key = "die_face_crcr_ap_faith", pos = { x = 3, y = 0 }, no_init = true },
        { key = "die_face_crcr_ap_shock", pos = { x = 4, y = 0 }, no_init = true },
        { key = "die_face_crcr_ap_cube", pos = { x = 5, y = 0 }, no_init = true },
    },
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    }
}

CrissCross.Dice.Face {
    key = "ap_cake",
    config = { extra = { inject_perc = .2 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { (config.extra.inject_perc * 100) } }
    end,
    calculate = function(self, die, config, context)
        if context.other_joker and context.other_joker:has_attribute('food') then
            return {
                crcr_sqx_inject = config.extra.inject_perc,
                from = {'hand_chips', hand_chips},
                to = {'mult', mult},
            }
        end
    end
}

CrissCross.Dice.Face {
    key = "ap_turret",
    config = { extra = { xmult = 1.2 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.xmult } }
    end,
    calculate = function(self, die, config, context)
        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card:is_face() then
            if context.other_card.debuff then
                return {
                    message = localize('k_debuffed'),
                    colour = G.C.RED
                }
            else
                return {
                    x_mult = config.extra.xmult
                }
            end
        end
    end
}

CrissCross.Dice.Face {
    key = "ap_goo",
    config = { extra = { inject_perc = 1 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { (config.extra.inject_perc * 100) } }
    end,
    calculate = function(self, die, config, context)
        if context.after and G.GAME.current_round.hands_played == 0 then
            return {
                crcr_sqx_inject = config.extra.inject_perc,
                from = {'discards', G.GAME.current_round.discards_left},
                to = {'hands', G.GAME.current_round.hands_left},
            }
        end
    end
}

CrissCross.Dice.Face {
    key = "ap_faith",
    config = { extra = { tags = 2 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.tags } }
    end,
    calculate = function(self, die, config, context)
        if (context.skip_blind) or (context.end_of_round and context.game_over == false and context.main_eval and G.GAME.blind.config.blind.chunks_is_skip_blind) then
            die:juice_up()
            for i=1, config.extra.tags do
                add_tag(Tag(pseudorandom_element(G.P_TAGS, pseudoseed("SQX_Labs: Aerial Faith Plate")).key))
            end
        end
    end
}

CrissCross.Dice.Face {
    key = "ap_shock",
    config = { extra = { inject_perc = 0.25 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { (config.extra.inject_perc * 100) } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                crcr_sqx_inject = config.extra.inject_perc,
                from = {'mult', mult},
                to = {'dollars', G.GAME.dollars},
            }
        end
    end
}

CrissCross.Dice.Face {
    key = "ap_cube",
    apply = function(self, die, config)
        if not next(SMODS.find_card('die_crcr_sqx_comp_cube')) then
            SMODS.add_card { key = "die_crcr_sqx_comp_cube" }
            die:juice_up(0.3, 0.5)
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.crcr_dice_area.cards[#G.crcr_dice_area.cards]:crcr_roll_die()
                    return true
                end
            }))
            delay(0.6)
        elseif G.consumeables.cards and #G.consumeables.cards > 0 then
            G.E_MANAGER:add_event(Event({
                func = function()
                    local edition = SMODS.poll_edition { key = "sqx_comp_cube", guaranteed = true, no_negative = true, options = { 'e_polychrome', 'e_holo', 'e_foil' } }
                    G.consumeables.cards[pseudorandom("SQX_Labs: Companion Cube", 1, #G.consumeables.cards)]:set_edition(edition, true)
                    die:juice_up(0.3, 0.5)
                    return true
                end
            }))
        else
            card_eval_status_text(die, "extra", nil, nil, nil, { message = localize("k_no_room_ex"), colour = G.C.RED })
        end
    end
}

CrissCross.Dice.Die {
    key = "sqx_comp_cube",
    atlas = "crcr_sqx_dice",
    mechanics = { "dice", "inject" },
    pos = { x = 6, y = 0 },
    crcr_die_pips = {
        { key = "die_face_crcr_companion", pos = { x = 6, y = 0 } },
    },
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    in_pool = function(self, args)
        return false
    end
}

CrissCross.Dice.Face {
    key = "companion",
    config = { extra = { blindsize = 1.2, antes = 3 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.blindsize, config.extra.antes } }
    end,
    calculate = function(self, die, config, context)
        if context.setting_blind then
            return {
                x_blindsize = config.extra.blindsize
            }
        end
        if context.ante_change then
            config.extra.antes = config.extra.antes - 1
            if config.extra.antes <= 0 then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        card_eval_status_text(die, "extra", nil, nil, nil, { message = "+1 Dice Shop Slot", colour = G.C.ATTENTION })
                        SMODS.destroy_cards(die)
                        G.GAME.crcr_max_dice_for_sale = G.GAME.crcr_max_dice_for_sale + 1
                        return true
                    end
                }))
                delay(0.6)
            else
                card_eval_status_text(die, "extra", nil, nil, nil, { message = config.extra.antes .. " Left", colour = G.C.ATTENTION })
            end
        end
    end
}