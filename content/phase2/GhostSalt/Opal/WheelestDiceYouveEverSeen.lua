SMODS.Atlas {
    key = "DiceWheel",
    path = "phase2/GhostSalt/Opal/CrissCrossDiceWheel.png",
    px = 31,
    py = 31,
}

SMODS.Atlas {
    key = "Wheel10",
    path = "phase2/GhostSalt/Opal/CrissCrossWheel10.png",
    px = 100,
    py = 100,
}

SMODS.Atlas {
    key = "GhostSaltWheelPrizes",
    path = "phase2/GhostSalt/Opal/CrissCrossWheelPrizes.png",
    px = 30,
    py = 30,
}

SMODS.Sound {
    key = "ghostsalt_jackpot",
    path = "phase2/GhostSalt/Opal/crcr_ghostsalt_jackpot.ogg"
}

SMODS.Sound {
    key = "ghostsalt_jackpot_miss",
    path = "phase2/GhostSalt/Opal/crcr_ghostsalt_jackpot_miss.ogg"
}

CrissCross.Dice.Die {
    key = "superlucky",
    pos = { x = 0, y = 0 },
    atlas = "DiceWheel",
    crcr_die_pips = {
        { key = "die_face_crcr_0",    pos = { x = 0, y = 0 }, superlucky_no = { x = 3, y = 0 } },
        { key = "die_face_crcr_ii",   pos = { x = 1, y = 0 }, superlucky_no = { x = 3, y = 0 } },
        { key = "die_face_crcr_ii",   pos = { x = 1, y = 0 }, superlucky_no = { x = 3, y = 0 } },
        { key = "die_face_crcr_ii",   pos = { x = 1, y = 0 }, superlucky_no = { x = 3, y = 0 } },
        { key = "die_face_crcr_ii",   pos = { x = 1, y = 0 }, superlucky_no = { x = 3, y = 0 } },
        { key = "die_face_crcr_viii", pos = { x = 2, y = 0 }, superlucky_no = { x = 3, y = 0 }, superlucky_yes = { x = 4, y = 0 } }
    },
    mechanics = { "dice", "wheel" },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}







--[[CrissCross.Dice.Face { removed, because the X animation indicates that it does nothing, despite it doing something
    key = "0_superlucky",
    crcr_number = 0,
    apply = function(self, die, config)
        die.ability.crcr_wheel = "pz_crcr_ghostsalt_jackpot_miss"
        delay(0.5)
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound("crcr_ghostsalt_jackpot_miss", 1, 0.8)
                die.ability.crcr_wheel_done = true
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.1,
            timer = "REAL",
            func = function()
                die.ability.crcr_wheel_done = nil
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.1,
            timer = "REAL",
            func = function()
                die.ability.crcr_wheel_done = true
                return true
            end
        }))
    end,
    remove = function(self, die, config)
        die.ability.crcr_wheel_done = nil
    end,

    config = { extra = { xmult = 0 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.xmult } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring and G.GAME.current_round.hands_played == 0 then
            return {
                xmult = config.extra.xmult,
                xmult_message = {
                    message = localize { type = "variable", key = "a_xmult", vars = { config.extra.xmult } },
                    sound_override = "multhit2",
                    colour = G.C.MULT
                }
            }
        end
    end
}]]

CrissCross.Dice.Face {
    key = "ii",
    crcr_number = 2,
    config = { extra = { money = 2, max = 20 } },
    loc_vars = function(self, info_queue, face, config)
        info_queue[#info_queue + 1] = G.P_CENTERS.pz_crcr_ghostsalt_deuce
        info_queue[#info_queue + 1] = G.P_CENTERS.pz_crcr_ghostsalt_tarots
        info_queue[#info_queue + 1] = G.P_CENTERS.pz_crcr_ghostsalt_double
        info_queue[#info_queue + 1] = G.P_CENTERS.pz_crcr_ghostsalt_jackpot_miss

        local key = self.key
        local set = "Other"
        if config.extra.wheel and config.extra.wheel_done then
            key = config.extra.wheel
            set = "crcr_Prize"
        end
        if config.extra.wheel == "pz_crcr_ghostsalt_deuce" then
            return { key = key, set = set, vars = { config.extra.money } }
        elseif config.extra.wheel == "pz_crcr_ghostsalt_double" then
            return { key = key, set = set, vars = { config.extra.max } }
        end
        return { key = key, set = set }
    end,
    apply = function(self, die, config)
        local _fks = {
            "pz_crcr_ghostsalt_jackpot_miss",
            "pz_crcr_ghostsalt_deuce",
            "pz_crcr_ghostsalt_deuce",
            "pz_crcr_ghostsalt_tarots",
            "pz_crcr_ghostsalt_double",
            "pz_crcr_ghostsalt_tarots",
            "pz_crcr_ghostsalt_deuce",
            "pz_crcr_ghostsalt_deuce"
        }
        CrissCross.Wheel.spin_wheel({
            card = die,
            ref_table = die.ability,
            ref_value = "crcr_wheel",
            ret_value = "name",
            duration = 6,
            offset = { x = -1, y = 3 },
            count = 8,
            forced_keys = _fks
        })
        config.extra.wheel = die.ability.crcr_wheel
        if die.ability.crcr_wheel == "pz_crcr_ghostsalt_jackpot_miss" then
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("crcr_ghostsalt_jackpot_miss", 1, 0.8)
                    die.ability.crcr_wheel_done = true
                    config.extra.wheel_done = true
                    return true
                end
            }))
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.1,
                timer = "REAL",
                func = function()
                    die.ability.crcr_wheel_done = nil
                    return true
                end
            }))
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.1,
                timer = "REAL",
                func = function()
                    die.ability.crcr_wheel_done = true
                    return true
                end
            }))
        else
            G.E_MANAGER:add_event(Event({
                func = function()
                    config.extra.wheel_done = true
                    return true
                end
            }))
        end
        if die.ability.crcr_wheel == "pz_crcr_ghostsalt_tarots" then
            local count = G.consumeables.config.card_limit - (#G.consumeables.cards + G.GAME.consumeable_buffer)
            if count > 0 then
                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + count
                for i = 1, count do
                    G.E_MANAGER:add_event(Event({
                        trigger = "before",
                        delay = 0.3,
                        func = function()
                            SMODS.add_card { set = "Tarot", key_append = "crcr_dice_ii_tarot" }
                            die:juice_up()
                            G.GAME.consumeable_buffer = 0
                            return true
                        end
                    }))
                end
                card_eval_status_text(die, "extra", nil, nil, nil, {
                    message = localize { type = "variable", key = "a_tarot" .. (count == 1 and "" or "s"), vars = { count } },
                    colour = G.C.SECONDARY_SET.Tarot
                })
            else
                card_eval_status_text(die, "extra", nil, nil, nil,
                    { message = localize("k_no_room_ex"), colour = G.C.RED })
            end
        elseif die.ability.crcr_wheel == "pz_crcr_ghostsalt_double" then
            G.E_MANAGER:add_event(Event({
                func = function()
                    ease_dollars(math.max(0, math.min(G.GAME.dollars, config.extra.max)), true)
                    return true
                end
            }))
        end
    end,
    remove = function(self, die, config)
        die.ability.crcr_wheel = nil
        die.ability.crcr_wheel_done = nil
        config.extra.wheel = nil
        config.extra.wheel_done = nil
    end,
    calculate = function(self, die, config, context)
        if context.before and config.extra.wheel == "pz_crcr_ghostsalt_deuce" then
            return { dollars = config.extra.money }
        end
    end
}

CrissCross.Dice.Face {
    key = "viii",
    crcr_number = 8,
    config = { extra = { money = 80 } },
    loc_vars = function(self, info_queue, face, config)
        info_queue[#info_queue + 1] = G.P_CENTERS.pz_crcr_ghostsalt_jackpot_miss
        info_queue[#info_queue + 1] = G.P_CENTERS.pz_crcr_ghostsalt_jackpot

        local key = self.key
        local set = "Other"
        if config.extra.wheel and config.extra.wheel_done then
            key = config.extra.wheel
            set = "crcr_Prize"
        end
        return { key = key, set = set, vars = { config.extra.money } }
    end,
    apply = function(self, die, config)
        local _fks = { "pz_crcr_ghostsalt_jackpot" }
        for i = 1, 9 do _fks[#_fks + 1] = "pz_crcr_ghostsalt_jackpot_miss" end
        pseudoshuffle(_fks, "crcr_die_face_viii_wheel")
        CrissCross.Wheel.spin_wheel({
            card = die,
            ref_table = die.ability,
            ref_value = "crcr_wheel",
            ret_value = "name",
            duration = 8,
            offset = { x = -1, y = 3 },
            atlas = "crcr_Wheel10",
            pos = { x = 0, y = 0 },
            count = 10,
            forced_keys = _fks
        })
        config.extra.wheel = die.ability.crcr_wheel
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound(
                    (die.ability.crcr_wheel == "pz_crcr_ghostsalt_jackpot") and "crcr_ghostsalt_jackpot" or
                    "crcr_ghostsalt_jackpot_miss", 1, 0.8)
                die.ability.crcr_wheel_done = true
                config.extra.wheel_done = true
                return true
            end
        }))
        if die.ability.crcr_wheel == "pz_crcr_ghostsalt_jackpot_miss" then
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.1,
                timer = "REAL",
                func = function()
                    die.ability.crcr_wheel_done = nil
                    return true
                end
            }))
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.1,
                timer = "REAL",
                func = function()
                    die.ability.crcr_wheel_done = true
                    return true
                end
            }))
        end
    end,
    remove = function(self, die, config)
        die.ability.crcr_wheel = nil
        die.ability.crcr_wheel_done = nil
        config.extra.wheel_done = nil
    end,
    calculate = function(self, die, config, context)
        if context.pre_discard and not context.hook and die.ability.crcr_wheel == "pz_crcr_ghostsalt_jackpot" then
            return { dollars = config.extra.money }
        end
    end
}

CrissCross.Prize {
    key = "ghostsalt_jackpot",
    pos = { x = 0, y = 0 },
    atlas = "GhostSaltWheelPrizes",
    config = { extra = { money = 80 } },
    loc_vars = function(self, info_queue, prize)
        return { vars = { prize.ability.extra.money } }
    end
}

CrissCross.Prize {
    key = "ghostsalt_jackpot_miss",
    pos = { x = 2, y = 0 }
}

CrissCross.Prize {
    key = "ghostsalt_deuce",
    pos = { x = 1, y = 0 },
    atlas = "GhostSaltWheelPrizes",
    config = { extra = { money = 2 } },
    loc_vars = function(self, info_queue, prize)
        return { vars = { prize.ability.extra.money } }
    end
}

CrissCross.Prize {
    key = "ghostsalt_tarots",
    pos = { x = 0, y = 1 },
    atlas = "GhostSaltWheelPrizes",
}

CrissCross.Prize {
    key = "ghostsalt_double",
    pos = { x = 1, y = 1 },
    atlas = "GhostSaltWheelPrizes",
    config = { extra = { max = 20 } },
    loc_vars = function(self, info_queue, prize)
        return { vars = { prize.ability.extra.max } }
    end
}

SMODS.DrawStep {
    key = "superlucky_extra",
    order = 21,
    func = function(self, layer)
        if not (self.ability.crcr_die_current_roll and self.ability.crcr_wheel and (self.ability.crcr_wheel == "pz_crcr_ghostsalt_jackpot" or self.ability.crcr_wheel == "pz_crcr_ghostsalt_jackpot_miss")
                and self.ability.crcr_wheel_done and (self.config.center.discovered or (self.params and self.params.bypass_discovery_center))) then
            return
        end
        if not self.crcr_superlucky_extra then
            local atlas = G.ASSET_ATLAS[self.config.center.crcr_tickx_atlas or "crcr_DiceWheel"]
            self.crcr_superlucky_extra = Sprite(0, 0, atlas.px, atlas.py, atlas, { x = 3, y = 0 })
        end
        if self.crcr_superlucky_extra then
            local pos = self.ability.crcr_wheel == "pz_crcr_ghostsalt_jackpot" and
                (self.ability.crcr_die_current_roll.superlucky_yes or { x = 4, y = 0 }) or
                (self.ability.crcr_die_current_roll.superlucky_no or { x = 3, y = 0 })
            self.crcr_superlucky_extra:set_sprite_pos(pos)
            self.crcr_superlucky_extra.role.draw_major = self
            if self.edition and self.edition.negative and (not self.delay_edition or self.delay_edition.negative) then
                self.crcr_superlucky_extra:draw_shader("negative", nil, self.ARGS.send_to_shader, nil,
                    self.children.center)
            elseif not self:should_draw_base_shader() then
            elseif not self.greyed then
                self.crcr_superlucky_extra:draw_shader("dissolve", nil, nil, nil, self.children.center)
            end

            local edition = self.delay_edition or self.edition
            if edition then
                for k, v in pairs(G.P_CENTER_POOLS.Edition) do
                    if edition[v.key:sub(3)] and v.shader then
                        if type(v.draw) == "function" then
                            v:draw(self, layer)
                        else
                            self.crcr_superlucky_extra:draw_shader(v.shader, nil, self.ARGS.send_to_shader, nil,
                                self.children.center)
                        end
                    end
                end
            end
            if edition and edition.negative then
                self.crcr_superlucky_extra:draw_shader("negative_shine", nil, self.ARGS.send_to_shader, nil,
                    self.children.center)
            end
        end
    end,
    conditions = { vortex = false, facing = "front" }
}
