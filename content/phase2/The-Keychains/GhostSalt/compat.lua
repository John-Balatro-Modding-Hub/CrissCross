SMODS.Atlas {
    key = "DiceHaveNoEyes",
    path = "phase2/The-Keychains/DiceHaveNoEyes.png",
    px = 31,
    py = 31,
}

SMODS.draw_ignore_keys.dice_have_no_eyes = true
SMODS.DrawStep({
    key = "dice_have_no_eyes",
    order = 21,
    func = function(card, layer)
        if card.ability.crcr_die_current_roll and card.config.center.key == 'die_crcr_dice_have_no_eyes' and not (card.area and card.area.config.collection) then
            local speed = math.floor(G.TIMERS.REAL * 10) % 18
            if card.ability.crcr_die_current_roll.key == "die_face_crcr_dice_have_no_eyes_1" then
                card.children.dice_have_no_eyes = Sprite(0, 0, G.CARD_W, G.CARD_H, G.ASSET_ATLAS[card.config.center.atlas], { x = speed, y = 0 })
            elseif card.ability.crcr_die_current_roll.key == "die_face_crcr_dice_have_no_eyes_2" then
                card.children.dice_have_no_eyes = Sprite(0, 0, G.CARD_W, G.CARD_H, G.ASSET_ATLAS[card.config.center.atlas], { x = speed, y = 1 })
            elseif card.ability.crcr_die_current_roll.key == "die_face_crcr_dice_have_no_eyes_3" then
                card.children.dice_have_no_eyes = Sprite(0, 0, G.CARD_W, G.CARD_H, G.ASSET_ATLAS[card.config.center.atlas], { x = speed, y = 2 })
            elseif card.ability.crcr_die_current_roll.key == "die_face_crcr_dice_have_no_eyes_4" then
                card.children.dice_have_no_eyes = Sprite(0, 0, G.CARD_W, G.CARD_H, G.ASSET_ATLAS[card.config.center.atlas], { x = speed, y = 3 })
            elseif card.ability.crcr_die_current_roll.key == "die_face_crcr_dice_have_no_eyes_5" then
                card.children.dice_have_no_eyes = Sprite(0, 0, G.CARD_W, G.CARD_H, G.ASSET_ATLAS[card.config.center.atlas], { x = speed, y = 4 })
            elseif card.ability.crcr_die_current_roll.key == "die_face_crcr_dice_have_no_eyes_6" then
                card.children.dice_have_no_eyes = Sprite(0, 0, G.CARD_W, G.CARD_H, G.ASSET_ATLAS[card.config.center.atlas], { x = speed, y = 5 })
            end
            card.children.dice_have_no_eyes.role.draw_major = card
            card.children.dice_have_no_eyes:draw_shader("dissolve", nil, nil, nil, card.children.center)
            local edition = card.delay_edition or card.edition
            if edition then
                for k, v in pairs(G.P_CENTER_POOLS.Edition) do
                    if edition[v.key:sub(3)] and v.shader then
                        if type(v.draw) == "function" then
                            v:draw(card, layer)
                        else 
                            card.children.dice_have_no_eyes:draw_shader(v.shader, nil, card.ARGS.send_to_shader, nil, card.children.center)
                        end
                    end
                end
            end
            if edition and edition.negative then
                card.children.dice_have_no_eyes:draw_shader("negative_shine", nil, card.ARGS.send_to_shader, nil, card.children.center)
            end
        end
    end,
	conditions = { vortex = false, facing = "front" },
})

SMODS.DrawStep({
    key = "dice_have_no_eyes_mouth",
    order = 22,
    func = function(card, layer)
        if card.ability.crcr_die_current_roll and card.ability.crcr_die_current_roll.key == "die_face_crcr_dice_have_no_eyes_1" and G.hand and #G.hand.highlighted > 0 then
            card.children.dice_have_no_eyes = Sprite(0, 0, G.CARD_W, G.CARD_H, G.ASSET_ATLAS[card.config.center.atlas], { x = math.floor(G.TIMERS.REAL * 3) % 18, y = 6 })
            card.children.dice_have_no_eyes.role.draw_major = card
            card.children.dice_have_no_eyes:draw_shader("dissolve", nil, nil, nil, card.children.center)
            local edition = card.delay_edition or card.edition
            if edition then
                for k, v in pairs(G.P_CENTER_POOLS.Edition) do
                    if edition[v.key:sub(3)] and v.shader then
                        if type(v.draw) == "function" then
                            v:draw(card, layer)
                        else 
                            card.children.dice_have_no_eyes:draw_shader(v.shader, nil, card.ARGS.send_to_shader, nil, card.children.center)
                        end
                    end
                end
            end
            if edition and edition.negative then
                card.children.dice_have_no_eyes:draw_shader("negative_shine", nil, card.ARGS.send_to_shader, nil, card.children.center)
            end
        end
    end,
	conditions = { vortex = false, facing = "front" },
})

SMODS.Sound {
    key = "DiceHaveNoEyesNom",
    path = "The-Keychains/DiceHaveNoEyesNom.ogg"
}

CrissCross.Dice.Die {
    key = "dice_have_no_eyes",
    pos = { x = 0, y = 0 },
    atlas = "crcr_DiceHaveNoEyes",
    mechanics = { "dice", "atypical_operation" },
    crcr_die_pips = {
        { key = "die_face_crcr_dice_have_no_eyes_1", pos = { x = 0, y = 0 } },
        { key = "die_face_crcr_dice_have_no_eyes_2", pos = { x = 0, y = 1 } },
        { key = "die_face_crcr_dice_have_no_eyes_3", pos = { x = 0, y = 2 } },
        { key = "die_face_crcr_dice_have_no_eyes_4", pos = { x = 0, y = 3 } },
        { key = "die_face_crcr_dice_have_no_eyes_5", pos = { x = 0, y = 4 } },
        { key = "die_face_crcr_dice_have_no_eyes_6", pos = { x = 0, y = 5 } }
    },
    crcr_credits = {
        art = "Incognito",
        code = "Incognito",
        team = "The Keychains",
    },
    calculate = function(self, die, context)
        if context.after then
            die:crcr_roll_die()
        end
    end,
}

CrissCross.Dice.Face {
    key = "dice_have_no_eyes_1",
    crcr_number = 1,
    config = { extra = { dice_chips = 10 } },
    mechanics = { "dice", "atypical_operation" },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.dice_chips } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                chips = config.extra.dice_chips,
            }
        end
        if context.press_play then
            G.E_MANAGER:add_event(Event({
                func = function()
                    local first = false
                    for i = 1, #G.play.cards do
                        if not G.play.cards[i].getting_sliced then
                            first = G.play.cards[i]
                            break
                        end
                    end
                    if first then
                        SMODS.destroy_cards(first)
                        die:juice_up()
                        play_sound('crcr_DiceHaveNoEyesNom')
                    end
                    return true
                end
            }))
        end
    end
}

CrissCross.Dice.Face {
    key = "dice_have_no_eyes_2",
    crcr_number = 2,
    config = { extra = { dice_chips = 20 } },
    mechanics = { "dice", "atypical_operation" },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.dice_chips } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                chips = config.extra.dice_chips,
            }
        end
    end,
    apply = function(self, die, config)
        G.E_MANAGER:add_event(Event({
            func = function()
                local my_pos = nil
                for i = 1, #G.crcr_dice_area.cards do
                    if G.crcr_dice_area.cards[i] == die then
                        my_pos = i
                        break
                    end
                end
                if my_pos and G.crcr_dice_area.cards[my_pos - 1] then
                    G.crcr_dice_area.cards[my_pos - 1]:crcr_roll_die()
                end
                if my_pos and G.crcr_dice_area.cards[my_pos + 1] then
                    G.crcr_dice_area.cards[my_pos + 1]:crcr_roll_die()
                end
                card_eval_status_text(die, "extra", nil, nil, nil, {
                    message = localize("k_reroll"),
                    colour = G.C.GREEN
                })
                return true
            end
        }))
        
    end
}

CrissCross.Dice.Face {
    key = "dice_have_no_eyes_3",
    crcr_number = 3,
    config = { extra = { dice_chips = 30, mult = 2 } },
    mechanics = { "dice", "atypical_operation" },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.dice_chips, config.extra.mult } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                chips = config.extra.dice_chips,
                mult = config.extra.mult
            }
        end
    end
}

CrissCross.Dice.Face {
    key = "dice_have_no_eyes_4",
    crcr_number = 4,
    config = { extra = { dice_chips = 40, chips = 100 } },
    mechanics = { "dice", "atypical_operation" },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.dice_chips, config.extra.chips } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                chips = config.extra.dice_chips,
                extra = {
                    chips = config.extra.chips
                }
            }
        end
    end
}

CrissCross.Dice.Face {
    key = "dice_have_no_eyes_5",
    crcr_number = 5,
    config = { extra = { dice_chips = 50, money = 1 } },
    mechanics = { "dice", "atypical_operation" },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.dice_chips, config.extra.money } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                chips = config.extra.dice_chips,
            }
        end
    end,
    apply = function(self, die, config)
        G.E_MANAGER:add_event(Event({
            func = function()
                ease_dollars(config.extra.money)
                card_eval_status_text(die, "extra", nil, nil, nil, {
                    message = localize("$") .. config.extra.money,
                    dollars = config.extra.money,
                    colour = G.C.MONEY
                })
                return true
            end
        }))
    end
}

CrissCross.Dice.Face {
    key = "dice_have_no_eyes_6",
    crcr_number = 6,
    config = { extra = { dice_chips = 60, xblind = 0.9 } },
    mechanics = { "dice", "atypical_operation" },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.dice_chips, config.extra.xblind } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return {
                chips = config.extra.dice_chips,
            }
        end
        if context.setting_blind and not die.getting_sliced then
            return { xblindsize = config.extra.xblind }
        end
    end,
    apply = function(self, die, config)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.blind.chips = math.floor(to_number(G.GAME.blind.chips) * config.extra.xblind)
                G.GAME.blind.chip_text = number_format(config.extra.xblind)
                play_sound('xblindsize')
                card_eval_status_text(die, "extra", nil, nil, nil, {
                    message = "X" .. config.extra.xblind .. " Blind Size", 
                    xblindsize = config.extra.xblind,
                    colour = G.C.DYN_UI.DARK
                })
                return true
            end
        }))
    end
}
