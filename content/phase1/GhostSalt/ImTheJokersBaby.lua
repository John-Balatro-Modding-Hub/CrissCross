SMODS.Atlas {
    key = "Jokers",
    path = "phase1/GhostSalt/CrissCrossJokers.png",
    px = 71,
    py = 95,
}

SMODS.Joker {
    key = "themafia",
    config = { extra = { given_xmult = 3 } },
    rarity = 3,
    atlas = "Jokers",
    pos = { x = 0, y = 0 },
    cost = 8,
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.given_xmult } }
    end,
    mechanics = { "dice" },
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    calculate = function(self, card, context)
        if context.other_main and context.other_main.ability.set == "crcr_Die" and context.other_main.ability.crcr_die_current_roll then
            local face = CrissCross.Dice.AllFaces[context.other_main.ability.crcr_die_current_roll.key]
            local num = face and face.crcr_number
            if num and num % 2 == 1 then
                return { xmult = card.ability.extra.given_xmult }
            end
        end
    end,
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

SMODS.Joker {
    key = "thecartel",
    config = { extra = { given_xmult = 3 } },
    rarity = 3,
    atlas = "Jokers",
    pos = { x = 1, y = 0 },
    cost = 8,
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.given_xmult } }
    end,
    mechanics = { "dice" },
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    calculate = function(self, card, context)
        if context.other_main and context.other_main.ability.set == "crcr_Die" and context.other_main.ability.crcr_die_current_roll then
            local face = CrissCross.Dice.AllFaces[context.other_main.ability.crcr_die_current_roll.key]
            local num = face and face.crcr_number
            if num and num % 2 == 0 then
                return { xmult = card.ability.extra.given_xmult }
            end
        end
    end,
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

SMODS.Joker {
    key = "whosonfirst",
    rarity = 2,
    atlas = "Jokers",
    pos = { x = 2, y = 0 },
    cost = 6,
    mechanics = { "dice" },
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = true,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over and context.main_eval and G.crcr_dice_area and G.crcr_dice_area.cards and not context.blueprint then
            local marked
            for _, v in ipairs(G.crcr_dice_area.cards) do
                if not v.getting_sliced then
                    marked = v; break
                end
            end
            if marked then
                card.getting_sliced = true
                marked.getting_sliced = true
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.hand_text_area.blind_chips:juice_up()
                        G.hand_text_area.game_chips:juice_up()
                        play_sound("tarot1")
                        return true
                    end,
                }))
                G.E_MANAGER:add_event(Event({
                    func = function()
                        card:start_dissolve()
                        marked:start_dissolve()
                        return true
                    end,
                }))
                return {
                    message = localize("k_saved_ex"),
                    saved = "ph_crcr_whosonfirst",
                    colour = G.C.RED
                }
            end
        end
    end,
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

SMODS.Joker {
    key = "deskslam",
    config = { extra = { active = true }, immutable = { timer = 99 } },
    rarity = 2,
    atlas = "Jokers",
    pos = { x = 3, y = 1 },
    cost = 6,
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.active and localize("crcr_desk_slam_active") or localize("crcr_desk_slam_inactive") } }
    end,
    mechanics = { "dice" },
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and not context.game_over and not context.blueprint and not card.ability.extra.active then
            card.ability.extra.active = true
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("crcr_ghostsalt_deskslam_reset", 1, 0.5)
                    return true
                end
            }))
            return { message = localize("k_reset") }
        end
    end,
    update = function(self, card, dt) --it's not worth embedding Flipbook for this
        if self.discovered or card.params.bypass_discovery_center then
            if card.ability.immutable.timer < 0.64 then
                card.ability.immutable.timer = card.ability.immutable.timer + G.real_dt
            end

            if card.ability.immutable.timer < 0.13 then
                card.children.center:set_sprite_pos({ x = 3, y = 0 })
            elseif card.ability.immutable.timer < 0.18 then
                card.children.center:set_sprite_pos({ x = 1, y = 1 })
            elseif card.ability.immutable.timer < 0.23 then
                card.children.center:set_sprite_pos({ x = 0, y = 1 })
            elseif card.ability.immutable.timer < 0.56 then
                card.children.center:set_sprite_pos({ x = 1, y = 1 })
            elseif card.ability.immutable.timer < 0.64 then
                card.children.center:set_sprite_pos({ x = 2, y = 1 })
            else
                card.children.center:set_sprite_pos({ x = 3, y = 1 })
            end
        end
    end,
    crcr_credits = {
        art = { "Tatsurō Iwamoto", "GhostSalt" },
        code = "GhostSalt",
    }
}

SMODS.Sound {
    key = "ghostsalt_deskslam",
    path = "phase1/GhostSalt/crcr_ghostsalt_deskslam.ogg"
}

SMODS.Sound {
    key = "ghostsalt_deskslam_reset",
    path = "phase1/GhostSalt/crcr_ghostsalt_deskslam_reset.ogg"
}

G.FUNCS.crcr_use_desk_slam = function(e)
    if e.config.ref_table.ability.extra.active and G.crcr_dice_area and G.crcr_dice_area.cards and #G.crcr_dice_area.cards > 0 then
        e.config.ref_table.ability.extra.active = false
        G.E_MANAGER:add_event(Event({
            func = function()
                e.config.ref_table.ability.immutable.timer = 0
                play_sound("button")
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.13,
            timer = "REAL",
            func = function()
                e.config.ref_table:juice_up()
                play_sound("crcr_ghostsalt_deskslam", 1, 0.6)
                return true
            end
        }))
        for _, v in ipairs(G.crcr_dice_area.cards) do
            v:crcr_roll_die()
        end
    end
end

G.FUNCS.crcr_can_use_desk_slam = function(e)
    if e.config.ref_table.ability.extra.active and G.crcr_dice_area and G.crcr_dice_area.cards and #G.crcr_dice_area.cards > 0
        and not G.CONTROLLER.locked and not (G.GAME.STOP_USE and G.GAME.STOP_USE > 0) and G.STATE ~= G.STATES.CRCR_DICE_ROLL then
        e.config.colour = G.C.RED
        e.config.button = "crcr_use_desk_slam"
    else
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    end
end
