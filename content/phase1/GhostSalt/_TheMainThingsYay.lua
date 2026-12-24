SMODS.current_mod.optional_features.cardareas = { unscored = true }

SMODS.Atlas {
    key = "MeUwU",
    path = "phase1/GhostSalt/CrissCrossMeUwU.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "Mechanic",
    path = "phase1/GhostSalt/CrissCrossMechanic.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "DiceShopSign",
    path = "phase1/GhostSalt/CrissCrossShopSign.png",
    px = 113,
    py = 57,
    atlas_table = "ANIMATION_ATLAS",
    frames = 14
}

SMODS.Sound {
    key = "ghostsalt_roll",
    path = "phase1/GhostSalt/crcr_ghostsalt_roll.ogg"
}

SMODS.Sound {
    key = "ghostsalt_please_roll_die",
    path = "phase1/GhostSalt/crcr_ghostsalt_please_roll_die.ogg"
}

SMODS.Sound {
    key = "ghostsalt_please_roll_dice",
    path = "phase1/GhostSalt/crcr_ghostsalt_please_roll_dice.ogg"
}

SMODS.Sound {
    key = "ghostsalt_flip_coin",
    path = "phase1/GhostSalt/crcr_ghostsalt_flip_coin.ogg"
}

SMODS.Sound {
    key = "ghostsalt_spoop_mode",
    path = "phase1/GhostSalt/crcr_ghostsalt_spoop_mode.ogg"
}

SMODS.DrawStep {
    key = "crcr_ghostsalt_credits_shine",
    order = -9,
    func = function(self)
        if self.ppu_member and self.ppu_member.atlas == "crcr_MeUwU" then
            self.children.center:draw_shader("booster", nil, self.ARGS.send_to_shader)
        end
    end,
    conditions = { vortex = false, facing = "front" },
}

CrissCross.Developer {
    name = "GhostSalt",
    colour = G.C.WHITE,
    atlas = "crcr_MeUwU",
    draw = function(self, card, layer)
        card.children.center:draw_shader("booster", nil, card.ARGS.send_to_shader)
    end,
    click = function(self)
        self.crcr_ghostsalt_active = not self.crcr_ghostsalt_active
        if self.crcr_ghostsalt_active then
            play_sound("crcr_ghostsalt_ghost_1")
            if not self.crcr_ghostsalt_w then self.crcr_ghostsalt_w = self.T.w end
            if not self.crcr_ghostsalt_h then self.crcr_ghostsalt_h = self.T.h end
            self.T.w = self.T.w * 1.4
            self.T.h = self.T.h / 1.4
        else
            play_sound("crcr_ghostsalt_ghost_2")
            self.T.w = self.crcr_ghostsalt_w
            self.T.h = self.crcr_ghostsalt_h
        end
    end
}

G.crcr_DIE_W = G.CARD_W * 31 / 71
G.crcr_DIE_H = G.CARD_H * 31 / 95

CrissCross.Mechanic {
    key = "dice",
    atlas = "Mechanic",
    colour = HEX "CE2548",
    pos = { x = 0, y = 0 },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt"
    },
    custom_card_areas = function(game)
        game.crcr_dice_area = CardArea(
            0, 0,
            G.crcr_DIE_W * 3.3,
            G.crcr_DIE_H * 1.2,
            { card_limit = 2, type = "title", highlight_limit = 1, highlighted_limit = 1, crcr_dice_yes_highlight = true })
        if game.consumeables then
            game.crcr_dice_area.T.x = game.consumeables.T.x + game.consumeables.T.w - game.crcr_dice_area.T.w + 0.2
            game.crcr_dice_area.T.y = game.consumeables.T.y + game.consumeables.T.h + 0.5
        end
    end
}

local set_screen_positions_ref = set_screen_positions
function set_screen_positions()
    local ret = set_screen_positions_ref()
    if G.STAGE == G.STAGES.RUN and G.crcr_dice_area then
        G.crcr_dice_area.T.x = G.consumeables.T.x + G.consumeables.T.w - G.crcr_dice_area.T.w
        G.crcr_dice_area.T.y = G.consumeables.T.y + 1.4
    end
    return ret
end

local can_highlight_ref = CardArea.can_highlight
function CardArea:can_highlight(card)
    if not G.CONTROLLER.HID.controller and self.config.type == "title" and self.config.crcr_dice_yes_highlight then return true end
    return can_highlight_ref(self, card)
end

if not CrissCross.Dice then CrissCross.Dice = {} end
if not CrissCross.Dice.C then
    CrissCross.Dice.C = {
        Die = HEX "CE2548"
    }
end

CrissCross.Dice.Die = SMODS.Center:extend {
    unlocked = true,
    -- discovered = false,
    discovered = true, -- TODO: fix this
    pos = { x = 0, y = 0 },
    atlas = "crcr_Dice",
    cost = 6,
    config = {},
    crcr_die_pips = { { key = "die_face_crcr_1", pos = { x = 0, y = 0 } } },
    blueprint_compat = true,
    set = "crcr_Die",
    mechanics = { "dice" },
    attributes = {},
    class_prefix = "die",
    required_params = { "key" },
    pixel_size = { w = 31, h = 31 },
    display_size = { w = 31, h = 31 },
    loc_vars = function(self, info_queue, die)
        if die.ability.crcr_die_current_roll then
            local key = die.ability.crcr_die_current_roll.key
            local face = CrissCross.Dice.AllFaces[key]
            local vars = face and face.loc_vars and
                face:loc_vars(info_queue, face, die.ability.crcr_face_configs[key], die) or
                {}
            if not vars.key then vars.key = key end
            if not vars.set then vars.set = "Other" end
            return vars
        elseif die.crcr_unrolled_loc_vars or (die.config and die.config.center.crcr_unrolled_loc_vars) then
            return (die.config.center.crcr_unrolled_loc_vars or die.crcr_unrolled_loc_vars)(die, info_queue, die)
        else
            return {}
        end
    end,
    pre_inject_class = function(self)
        G.P_CENTER_POOLS[self.set] = {}
    end,
    set_card_type_badge = function(self, card, badges)
        badges[#badges + 1] = create_badge(localize(card.config.center.badge_key or "k_crcr_die"), CrissCross.Dice.C.Die,
            G.C.WHITE, 1.2)
    end,
    update = function(self, die, dt)
        if die.config.center.key ~= "die_crcr_dummy" then
            if die.ability.crcr_die_current_roll then
                local pos = { x = 0, y = 0 }
                if die.ability.crcr_die_current_roll.pos_func and type(die.ability.crcr_die_current_roll.pos_func) == "string" then
                    pos = G.FUNCS[die.ability.crcr_die_current_roll.pos_func](die.ability.crcr_die_current_roll, die)
                else
                    pos = die.ability.crcr_die_current_roll.pos
                end
                die.children.center:set_sprite_pos(pos)
            elseif not (die.ability.crcr_display_pip == die.ability.crcr_display_pip_prev and die.ability.crcr_display_pip) then
                if not die.ability.crcr_display_pip then
                    local candidates = {}
                    for i, v in ipairs(die.config.center.crcr_die_pips) do
                        if not v.no_init then
                            candidates[#candidates + 1] = v
                            candidates[#candidates].ix = i
                        end
                    end
                    die.ability.crcr_display_pip = pseudorandom_element(candidates,
                        pseudoseed(die.config.center.key .. "_die_display"))
                end
                die.ability.crcr_display_pip_prev = die.ability.crcr_display_pip

                local pos = { x = 0, y = 0 }
                if die.ability.crcr_display_pip.pos_func and type(die.ability.crcr_display_pip.pos_func) == "string" then
                    pos = G.FUNCS[die.ability.crcr_display_pip.pos_func](die.ability.crcr_display_pip, die)
                else
                    pos = die.ability.crcr_display_pip.pos
                end
                die.children.center:set_sprite_pos(pos)
            end

            if die.config.center.crcr_die_update then
                die.config.center:crcr_die_update(die, dt)
            end
        end
    end,
    remove_from_deck = function(self, die, from_debuff)
        if die.ability.crcr_die_current_roll then
            local face_key = die.ability.crcr_die_current_roll.key
            local face = CrissCross.Dice.AllFaces[face_key]
            if face and face.remove then
                face:remove(die, die.ability.crcr_face_configs[face_key])
            end
        end

        if die.config.center.crcr_die_remove_from_deck then
            die.config.center:crcr_die_remove_from_deck(die, from_debuff)
        end
    end
}

function crcr_poll_die_pips(pips, seed, die, is_animation)
    if #pips == 1 then return pips[1] end
    local poll_size = 0
    for _, v in ipairs(pips) do
        poll_size = poll_size + (is_animation and 1 or crcr_get_rate_of_pip(v, die))
    end
    local poll = pseudorandom(seed) * poll_size
    local running_rate = 0
    for _, v in ipairs(pips) do
        running_rate = running_rate + (is_animation and 1 or crcr_get_rate_of_pip(v, die))
        if poll < running_rate then return v end
    end
    return pips[#pips]
end

function crcr_get_rate_of_pip(pip, die)
    local status_bonus = 1
    if die then
        local status = CrissCross.WingGaster.get_status_data(die, "crcr_wdg_s_weighted")
        if status and status.amt then
            if die.ability and die.ability.crcr_weighted_pip and die.ability.crcr_weighted_pip == pip.ix then
                local odds = { 2, 5, 10 }
                status_bonus = odds[status.amt] or 10
            end
        end
    end

    local base_rate = 1
    if pip.rate_func and type(pip.rate_func) == "string" then
        base_rate = G.FUNCS[pip.rate_func](pip, die) or base_rate
    else
        base_rate = pip.rate or base_rate
    end
    return base_rate * status_bonus
end

function crcr_pip_equals(a, b)
    if not a or not b then return false end
    return a.key == b.key
        and a.pos.x == b.pos.x and a.pos.y == b.pos.y
        and a.rate == b.rate
        and a.no_init == b.no_init
        and a.no_display == b.no_display
        and a.no_midroll == b.no_midroll
end

function Card:crcr_roll_die()
    local prev = self.ability.crcr_die_current_roll and self.ability.crcr_die_current_roll.key
    self.ability.crcr_prev_roll = prev

    local history
    if self.config.center.crcr_die_calc_roll then
        local candidates = {}
        for i, v in ipairs(self.config.center.crcr_die_pips) do
            candidates[#candidates + 1] = v
            candidates[#candidates].ix = i
        end
        history = self.config.center:crcr_die_calc_roll(self,
            (self.ability.crcr_die_current_roll and self.ability.crcr_die_current_roll.ix)
            or (self.ability.crcr_display_pip and self.ability.crcr_display_pip.ix),
            crcr_poll_die_pips(candidates, self.config.center.key .. "_die").ix, self)
    else
        history = {}
        local candidates = {}
        for i, v in ipairs(self.config.center.crcr_die_pips) do
            if not crcr_pip_equals(v, self.ability.crcr_die_current_roll or self.ability.crcr_display_pip) and not v.no_midroll then
                candidates[#candidates + 1] = v
                candidates[#candidates].ix = i
            end
        end
        if not next(candidates) then
            for i, v in ipairs(self.config.center.crcr_die_pips) do
                if not v.no_midroll then
                    candidates[#candidates + 1] = v
                    candidates[#candidates].ix = i
                end
            end
        end
        history[#history + 1] = crcr_poll_die_pips(candidates, self.config.center.key .. "_die_roll", self, true)
        for i = 1, 4 do
            candidates = {}
            for _, v in ipairs(self.config.center.crcr_die_pips) do
                if not crcr_pip_equals(v, history[#history]) and not v.no_midroll then
                    candidates[#candidates + 1] = v
                    candidates[#candidates].ix = i
                end
            end
            if not next(candidates) then
                for i, v in ipairs(self.config.center.crcr_die_pips) do
                    if not v.no_midroll then
                        candidates[#candidates + 1] = v
                        candidates[#candidates].ix = i
                    end
                end
            end
            history[#history + 1] = crcr_poll_die_pips(candidates, self.config.center.key .. "_die_roll", self, true)
        end
        local end_roll = {}
        for i, v in ipairs(self.config.center.crcr_die_pips) do
            end_roll[#end_roll + 1] = v
            end_roll[#end_roll].ix = i
        end
        history[#history + 1] = crcr_poll_die_pips(end_roll, self.config.center.key .. "_die", self)
    end

    if self.ability.crcr_die_current_roll then
        local face_key = self.ability.crcr_die_current_roll.key
        local face = CrissCross.Dice.AllFaces[face_key]
        if face and face.remove then
            face:remove(self, self.ability.crcr_face_configs[face_key])
        end
    end

    if CrissCross.Dice.AllFaces then
        local face_key = history[#history].key
        if CrissCross.Dice.AllFaces[face_key] then
            if not self.ability.crcr_face_configs then self.ability.crcr_face_configs = {} end
            if not self.ability.crcr_face_configs[face_key] then
                self.ability.crcr_face_configs[face_key] = copy_table(CrissCross.Dice.AllFaces[face_key].config or {})
            end
        end
    end

    G.E_MANAGER:add_event(Event({
        func = function()
            if self.config.center.crcr_roll_sound then
                play_sound(self.config.center.crcr_roll_sound)
            else
                play_sound("crcr_ghostsalt_roll")
            end
            return true
        end
    }))
    for i, v in ipairs(history) do
        local is_last = i == #history
        G.E_MANAGER:add_event(Event({
            trigger = "before",
            delay = self.config.center.crcr_roll_speed or 0.2,
            func = function()
                self.ability.crcr_display_pip = v
                local juice_scale = (#history - i + 1) / #history / 2
                self:juice_up(juice_scale, juice_scale)

                if is_last then
                    self.ability.crcr_die_current_roll = v
                    local weighted_pip = self.ability and self.ability.crcr_weighted_pip and
                        self.config.center.crcr_die_pips[self.ability.crcr_weighted_pip]
                    if self.ability.crcr_die_current_roll.key ~= "die_face_crcr_snake_eye" and weighted_pip and weighted_pip.key == "die_face_crcr_snake_eye" then
                        check_for_unlock { type = "crcr_snakecharmed" }
                    end

                    local face = CrissCross.Dice.AllFaces[self.ability.crcr_die_current_roll.key]
                    local old_face = CrissCross.Dice.AllFaces[self.ability.crcr_prev_roll]
                    if face and face.crcr_number == 1 and
                        old_face and old_face.crcr_number == 1 then
                        check_for_unlock { type = "crcr_deadace" }
                    end
                else
                    self.ability.crcr_die_current_roll = nil
                end
                return true
            end
        }))
    end
    G.E_MANAGER:add_event(Event({
        trigger = "before",
        delay = 0.1,
        func = function()
            if CrissCross.Dice.AllFaces and self.ability.crcr_die_current_roll then
                local face = CrissCross.Dice.AllFaces[self.ability.crcr_die_current_roll.key]
                if face and face.apply then
                    face:apply(self, self.ability.crcr_face_configs[self.ability.crcr_die_current_roll.key])
                end
            end
            return true
        end
    }))
    SMODS.calculate_context({ crcr_roll_die = true, other_card = self })
end

local igo = Game.init_game_object
function Game:init_game_object()
    local ret = igo(self)
    ret.crcr_max_dice_for_sale = 3
    return ret
end

CrissCross.Dice.AllFaces = {}

CrissCross.Dice.Face = SMODS.GameObject:extend {
    config = {},
    class_prefix = "die_face",
    required_params = { "key" },
    obj_table = CrissCross.Dice.AllFaces,
    mechanics = { "dice" },
}

--thanks, Fish and Chips!
function G.FUNCS.crcr_your_collection_crcr_die(e, page)
    G.SETTINGS.paused = true
    G.FUNCS.overlay_menu {
        definition = G.UIDEF.create_UIBox_your_collection_crcr_die(page or 1),
    }
end

function G.UIDEF.create_UIBox_your_collection_crcr_die(page)
    local pool = {}
    for k, v in pairs(G.P_CENTER_POOLS.crcr_Die) do
        if not v.no_collection then pool[#pool + 1] = v end
    end
    local t = SMODS.card_collection_UIBox(pool, { 8, 8, 8, 8 }, {
        infotip = localize("crcr_dice_collection_tooltip"),
        no_materialize = true,
        w_mod = 1.2 * G.crcr_DIE_W / G.CARD_W,
        h_mod = 1.2 * G.crcr_DIE_H / G.CARD_H,
        back_func = "your_collection_other_gameobjects",
        id = "crcr_your_collection_crcr_die_thingymajig",
        modify_card = function(card, center, i, j)
            card.crcr_collection_page = SMODS.LAST_SELECTED_COLLECTION_PAGE or 1
            card.click = function()
                G.FUNCS.crcr_die_inspect({
                    config = { ref_table = card },
                    crcr_back_func = "crcr_exit_inspection_menu_to_collection"
                })
            end
        end,
        current_option = page
    })
    return t
end

function G.FUNCS.crcr_your_collection_other_gameobjects_dice_pre(e)
    G.FUNCS.your_collection_other_gameobjects(e)
end

local custom_collection_ref = CrissCross.custom_collection_tabs
function CrissCross.custom_collection_tabs()
    local obj_tally = { tally = 0, of = 0 }

    for _, v in pairs(G.P_CENTER_POOLS.crcr_Die) do
        if (not v.no_collection or (type(v.no_collection) == "function" and not v:no_collection())) then
            obj_tally.of = obj_tally.of + 1
            if v.discovered then
                obj_tally.tally = obj_tally.tally + 1
            end
        end
    end

    if custom_collection_ref then custom_collection_ref() end
    return {
        UIBox_button {
            button = "crcr_your_collection_crcr_die",
            label = { localize("b_crcr_dice") },
            count = obj_tally,
            minw = 5,
            id = "crcr_your_collection_crcr_die",
            colour = G.C.RED,
            text_colour = G.C.WHITE
        }
    }
end

-- (sorry for having the dice in this file, otherwise the scripts wouldn not have loaded in the right order)

SMODS.Atlas {
    key = "Dice",
    path = "phase1/GhostSalt/CrissCrossDice.png",
    px = 31,
    py = 31,
}

-- This Die will never appear naturally, and is only used for the Die inspection menu.
CrissCross.Dice.Die {
    key = "dummy",
    pos = { x = 0, y = 0 },
    loc_vars = function(self, info_queue, die)
        local key = die.ability.crcr_dummy_key
        local face = CrissCross.Dice.AllFaces[key]
        local vars = face and face.loc_vars and face:loc_vars(info_queue, face, face.config, die) or {}
        if not vars.key then vars.key = key end
        if not vars.set then vars.set = "Other" end
        return vars
    end,
    in_pool = function() return false end,
    no_collection = true,
    update = function(self, die, dt) end,
    draw = function(self, die, layer)
        local center = G.P_CENTERS[die.ability.crcr_dummy_die_key]
        if center and center.draw then
            die.crcr_dummy_die = true --so draw functions can detect dummies
            center:draw(die, layer)
        end
    end,
    set_card_type_badge = function(self, die, badges)
        badges[#badges + 1] = create_badge(localize("k_crcr_die_face"), CrissCross.Dice.C.Die, G.C.WHITE, 1.2)
    end
}


















CrissCross.Dice.Die {
    key = "standard",
    pos = { x = 0, y = 0 },
    cost = 5,
    crcr_die_pips = {
        { key = "die_face_crcr_1", pos = { x = 0, y = 0 } },
        { key = "die_face_crcr_2", pos = { x = 1, y = 0 } },
        { key = "die_face_crcr_3", pos = { x = 2, y = 0 } },
        { key = "die_face_crcr_4", pos = { x = 3, y = 0 } },
        { key = "die_face_crcr_5", pos = { x = 4, y = 0 } },
        { key = "die_face_crcr_6", pos = { x = 5, y = 0 } }
    },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
    --[[crcr_unrolled_loc_vars = function(self, info_queue, die)  you can add these if you want :3 this special version of loc_vars is for when the die is unrolled
        return {}
    end,
    calculate = function(self, die, context)

    end,
    add_to_deck = function(self, die, from_debuff)

    end,
    crcr_die_remove_from_deck = function(self, die, from_debuff)    remove_from_deck is special, since the Die object itself needs to use this

    end]]
}

CrissCross.Dice.Die {
    key = "golden",
    pos = { x = 0, y = 1 },
    crcr_die_pips = {
        { key = "die_face_crcr_1", pos = { x = 0, y = 1 } },
        { key = "die_face_crcr_1", pos = { x = 0, y = 1 } },
        { key = "die_face_crcr_2", pos = { x = 1, y = 1 } },
        { key = "die_face_crcr_2", pos = { x = 1, y = 1 } },
        { key = "die_face_crcr_3", pos = { x = 2, y = 1 } },
        { key = "die_face_crcr_3", pos = { x = 2, y = 1 } }
    },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

CrissCross.Dice.Die {
    key = "steel",
    pos = { x = 3, y = 1 },
    crcr_die_pips = {
        { key = "die_face_crcr_4", pos = { x = 3, y = 1 } },
        { key = "die_face_crcr_4", pos = { x = 3, y = 1 } },
        { key = "die_face_crcr_5", pos = { x = 4, y = 1 } },
        { key = "die_face_crcr_5", pos = { x = 4, y = 1 } },
        { key = "die_face_crcr_6", pos = { x = 5, y = 1 } },
        { key = "die_face_crcr_6", pos = { x = 5, y = 1 } }
    },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

CrissCross.Dice.Die {
    key = "lucky",
    pos = { x = 0, y = 2 },
    crcr_die_pips = {
        { key = "die_face_crcr_0", pos = { x = 0, y = 2 } },
        { key = "die_face_crcr_0", pos = { x = 0, y = 2 } },
        { key = "die_face_crcr_2", pos = { x = 1, y = 2 } },
        { key = "die_face_crcr_2", pos = { x = 1, y = 2 } },
        { key = "die_face_crcr_2", pos = { x = 1, y = 2 } },
        { key = "die_face_crcr_8", pos = { x = 2, y = 2 } }
    },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

G.FUNCS.crcr_glass_die_face_get_rate = function(pip, die)
    if pip.key == "die_face_crcr_x_shatter" and not (die and die.ability and die.ability.crcr_prev_roll) then
        return 0
    end
    return 1
end

CrissCross.Dice.Die {
    key = "glass",
    pos = { x = 3, y = 2 },
    crcr_die_pips = {
        { key = "die_face_crcr_3",         pos = { x = 4, y = 2 } },
        { key = "die_face_crcr_3",         pos = { x = 4, y = 2 } },
        { key = "die_face_crcr_9",         pos = { x = 5, y = 2 } },
        { key = "die_face_crcr_9",         pos = { x = 5, y = 2 } },
        { key = "die_face_crcr_9",         pos = { x = 5, y = 3 } },
        { key = "die_face_crcr_x_shatter", pos = { x = 3, y = 2 }, rate_func = "crcr_glass_die_face_get_rate", no_init = true }
    },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

CrissCross.Dice.Die {
    key = "eekmostlysevens",
    pos = { x = 0, y = 6 },
    crcr_die_pips = {
        { key = "die_face_crcr_1", pos = { x = 0, y = 6 } },
        { key = "die_face_crcr_1", pos = { x = 0, y = 6 } },
        { key = "die_face_crcr_7", pos = { x = 1, y = 6 } },
        { key = "die_face_crcr_7", pos = { x = 1, y = 6 } },
        { key = "die_face_crcr_7", pos = { x = 1, y = 6 } },
        { key = "die_face_crcr_7", pos = { x = 1, y = 6 } }
    },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

CrissCross.Dice.Die {
    key = "coin",
    pos = { x = 0, y = 3 },
    crcr_die_pips = {
        { key = "die_face_crcr_heads", pos = { x = 0, y = 3 } },
        { key = "die_face_crcr_edge",  pos = { x = 2, y = 3 }, rate = 1 / 2000, no_display = true, no_init = true }, --no_display: do not show in inspection | no_init: do not spawn like that
        --rate: how often this face appears. each face has a default rate of 1 (ex. rate = 2 means that that face appears twice as often)
        { key = "die_face_crcr_tails", pos = { x = 1, y = 3 } },
        { key = "die_face_crcr_edge",  pos = { x = 3, y = 3 }, rate = 1 / 2000, no_display = true, no_init = true },
    },
    crcr_roll_speed = 0.1,
    crcr_roll_sound = "crcr_ghostsalt_flip_coin",
    crcr_die_calc_roll = function(self, card, from_ix, to_ix)
        local modular_plus = (#self.crcr_die_pips - from_ix + to_ix) % #self.crcr_die_pips
        local no_of_flips = (#self.crcr_die_pips * 2) + modular_plus
        local history = {}
        local ix = from_ix
        for i = 1, no_of_flips do
            ix = (ix % #self.crcr_die_pips) + 1
            history[#history + 1] = self.crcr_die_pips[ix]
        end
        return history
    end,
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

CrissCross.Dice.Die {
    key = "marble",
    pos = { x = 4, y = 3 },
    crcr_die_pips = {
        { key = "die_face_crcr_0", pos = { x = 4, y = 3 } }
    },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
    --crcr_roll_sound = "crcr_ghostsalt_flip_coin"
}

CrissCross.Dice.Die {
    key = "zodiac",
    pos = { x = 0, y = 4 },
    display_size = { w = 41, h = 41 },
    crcr_die_pips = {
        { key = "die_face_crcr_aries",       pos = { x = 0, y = 4 } },
        { key = "die_face_crcr_taurus",      pos = { x = 1, y = 4 } },
        { key = "die_face_crcr_gemini",      pos = { x = 2, y = 4 } },
        { key = "die_face_crcr_cancer",      pos = { x = 3, y = 4 } },
        { key = "die_face_crcr_leo",         pos = { x = 4, y = 4 } },
        { key = "die_face_crcr_virgo",       pos = { x = 5, y = 4 } },
        { key = "die_face_crcr_libra",       pos = { x = 0, y = 5 } },
        { key = "die_face_crcr_scorpio",     pos = { x = 1, y = 5 } },
        { key = "die_face_crcr_sagittarius", pos = { x = 2, y = 5 } },
        { key = "die_face_crcr_capricorn",   pos = { x = 3, y = 5 } },
        { key = "die_face_crcr_aquarius",    pos = { x = 4, y = 5 } },
        { key = "die_face_crcr_pisces",      pos = { x = 5, y = 5 } },
        { key = "die_face_crcr_darkhour",    pos = { x = 0, y = 8 }, rate = 0.005 * 13, no_display = true, no_init = true, no_midroll = true } --no_midroll: do not show this face during rolling if it is not landed on
    },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

G.FUNCS.crcr_devil_die_face_get_pos = function(pip, die)
    local pos = pip and copy_table(pip.pos) or { x = 0, y = 0 }
    if pip and die and die.ability and die.ability.crcr_snake_eye_tainted then
        pos = copy_table(pip.tainted_pos) or pos
    end
    return pos
end

G.FUNCS.crcr_devil_die_face_get_rate = function(pip, die)
    if pip.key == "die_face_crcr_snake_eye" then
        if not (die and die.ability and die.ability.crcr_prev_roll) then
            return 0
        elseif not (die and die.ability and die.ability.crcr_snake_eye_tainted) then
            return 1.5
        end
    end
    return 1
end

SMODS.Sound {
    vol = 1,
    pitch = 0.7,
    key = "devil_die_music",
    path = "phase1/GhostSalt/crcr_ghostsalt_devil_die_music.ogg",
    select_music_track = function()
        local dice = SMODS.find_card("die_crcr_devil")
        if next(dice) then
            for _, v in ipairs(dice) do
                if v and v.ability and v.ability.crcr_snake_eye_tainted then
                    return 1e6
                end
            end
        end
        return false
    end
}

CrissCross.Dice.Die {
    key = "devil",
    pos = { x = 2, y = 6 },
    crcr_die_pips = {
        { key = "die_face_crcr_6",         pos = { x = 2, y = 6 }, tainted_pos = { x = 1, y = 7 }, pos_func = "crcr_devil_die_face_get_pos" },
        { key = "die_face_crcr_6",         pos = { x = 2, y = 6 }, tainted_pos = { x = 1, y = 7 }, pos_func = "crcr_devil_die_face_get_pos" },
        { key = "die_face_crcr_7",         pos = { x = 3, y = 6 }, tainted_pos = { x = 2, y = 7 }, pos_func = "crcr_devil_die_face_get_pos" },
        { key = "die_face_crcr_8",         pos = { x = 4, y = 6 }, tainted_pos = { x = 3, y = 7 }, pos_func = "crcr_devil_die_face_get_pos" },
        { key = "die_face_crcr_9",         pos = { x = 5, y = 6 }, tainted_pos = { x = 4, y = 7 }, pos_func = "crcr_devil_die_face_get_pos" },
        { key = "die_face_crcr_snake_eye", pos = { x = 0, y = 7 }, tainted_pos = { x = 5, y = 7 }, pos_func = "crcr_devil_die_face_get_pos", rate_func = "crcr_devil_die_face_get_rate" },
    },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

SMODS.Sound {
    key = "ghostsalt_ghost_1",
    path = "phase1/GhostSalt/crcr_ghostsalt_ghost_1.ogg"
}

SMODS.Sound {
    key = "ghostsalt_ghost_2",
    path = "phase1/GhostSalt/crcr_ghostsalt_ghost_2.ogg"
}

CrissCross.Dice.Die {
    key = "ghost",
    pos = { x = 1, y = 8 },
    crcr_die_pips = {
        { key = "die_face_crcr_0",     pos = { x = 4, y = 8 }, no_init = true },
        { key = "die_face_crcr_0",     pos = { x = 4, y = 8 }, no_init = true },
        { key = "die_face_crcr_1",     pos = { x = 1, y = 8 }, no_init = true },
        { key = "die_face_crcr_1",     pos = { x = 1, y = 8 }, no_init = true },
        { key = "die_face_crcr_heads", pos = { x = 2, y = 8 } },
        { key = "die_face_crcr_tails", pos = { x = 3, y = 8 }, no_init = true }
    },
    draw = function(self, die, layer)
        if self.discovered or die.params.bypass_discovery_center then
            die.children.center:draw_shader("booster", nil, die.ARGS.send_to_shader)
        end
    end,
    calculate = function(self, die, context)
        if context.after then
            G.E_MANAGER:add_event(Event({
                func = function()
                    local number = (((G.GAME.current_round.hands_played + 1) % 2) + 1)
                    if number ~= 1 and number ~= 2 then number = 1 end
                    play_sound("crcr_ghostsalt_ghost_" .. number)
                    return true
                end
            }))
            die:crcr_roll_die()
        end
    end,
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

--[[function asdf()
    SMODS.add_card { area = G.crcr_dice_area, set = "crcr_Die" }
end]]

CrissCross.Dice.Face {
    key = "0",
    crcr_number = 0,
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
}

CrissCross.Dice.Face {
    key = "1",
    crcr_number = 1,
    config = { extra = { money = 1 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.money } }
    end,
    apply = function(self, die, config)
        G.GAME.crcr_dice_coupon = (G.GAME.crcr_dice_coupon or 0) + config.extra.money
    end,
    remove = function(self, die, config)
        G.GAME.crcr_dice_coupon = G.GAME.crcr_dice_coupon - config.extra.money
    end
}

CrissCross.Dice.Face {
    key = "2",
    crcr_number = 2,
    config = { extra = { money = 2 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.money } }
    end,
    calculate = function(self, die, config, context)
        if context.before then
            return { dollars = config.extra.money }
        end
    end
}

CrissCross.Dice.Face {
    key = "3",
    crcr_number = 3,
    calculate = function(self, die, config, context)
        if context.before then
            if G.GAME.current_round.hands_played == 2 then
                local count = G.consumeables.config.card_limit - (#G.consumeables.cards + G.GAME.consumeable_buffer)
                if count > 0 then
                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + count
                    for i = 1, count do
                        G.E_MANAGER:add_event(Event({
                            trigger = "before",
                            delay = 0.3,
                            func = function()
                                SMODS.add_card { set = "Tarot", key_append = "crcr_dice_3_tarot" }
                                die:juice_up()
                                G.GAME.consumeable_buffer = 0
                                return true
                            end
                        }))
                    end
                    return {
                        message = localize { type = "variable", key = "a_tarot" .. (count == 1 and "" or "s"), vars = { count } },
                        colour = G.C.SECONDARY_SET.Tarot
                    }
                else
                    return { message = localize("k_no_room_ex"), colour = G.C.RED }
                end
            end
        end
    end
}

CrissCross.Dice.Face {
    key = "4",
    crcr_number = 4,
    config = { extra = { cards = 4 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.cards } }
    end,
    calculate = function(self, die, config, context)
        if context.before then
            if #context.full_hand == config.extra.cards then
                local count = G.consumeables.config.card_limit - (#G.consumeables.cards + G.GAME.consumeable_buffer)
                if count > 0 then
                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + count
                    for i = 1, count do
                        G.E_MANAGER:add_event(Event({
                            trigger = "before",
                            delay = 0.3,
                            func = function()
                                SMODS.add_card { set = "Planet", key_append = "crcr_dice_4_planet" }
                                die:juice_up()
                                G.GAME.consumeable_buffer = 0
                                return true
                            end
                        }))
                    end
                    return {
                        message = localize { type = "variable", key = "a_planet" .. (count == 1 and "" or "s"), vars = { count } },
                        colour = G.C.SECONDARY_SET.Planet
                    }
                else
                    return { message = localize("k_no_room_ex"), colour = G.C.RED }
                end
            end
        end
    end
}

CrissCross.Dice.Face {
    key = "5",
    crcr_number = 5,
    config = { extra = { xblind = 0.5 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.xblind } }
    end,
    calculate = function(self, die, config, context)
        if context.setting_blind and not (context.blind and context.blind.chunks_is_skip_blind) and not die.getting_sliced then
            return { xblindsize = config.extra.xblind }
        end
    end
}

CrissCross.Dice.Face {
    key = "6",
    crcr_number = 6,
    config = { extra = { xmult = 6 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.xmult } }
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring and G.GAME.current_round.hands_played == 0 then
            return { xmult = config.extra.xmult }
        end
    end
}

CrissCross.Dice.Face {
    key = "7",
    crcr_number = 7,
    config = { extra = { prob = 7 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.prob } }
    end,
    calculate = function(self, die, config, context)
        if context.mod_probability then
            return {
                numerator = context.numerator + config.extra.prob,
                denominator = context
                    .denominator + config.extra.prob
            }
        end
    end
}

CrissCross.Dice.Face {
    key = "8",
    crcr_number = 8,
    config = { extra = { money = 8 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.money } }
    end,
    calculate = function(self, die, config, context)
        if context.pre_discard and not context.hook then
            return { dollars = config.extra.money }
        end
    end
}

CrissCross.Dice.Face {
    key = "9",
    crcr_number = 9,
    config = { extra = { num = 1, denom = 9 } },
    loc_vars = function(self, info_queue, face, config)
        local num, denom = SMODS.get_probability_vars(die, config.extra.num, config.extra.denom, "crcr_dice_9") --heh. get it. ice-9. completely coincidental btw
        return { vars = { num, denom } }
    end,
    calculate = function(self, die, config, context)
        if context.discard and SMODS.pseudorandom_probability(die, "crcr_dice_9", config.extra.num, config.extra.denom) then
            return { remove = true }
        end
    end
}

CrissCross.Dice.Face {
    key = "heads",
    config = { extra = { money = 6 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.money } }
    end,
    apply = function(self, die, config)
        ease_dollars(config.extra.money)
        card_eval_status_text(die, "extra", nil, nil, nil, {
            message = localize("$") .. config.extra.money,
            dollars = config.extra.money,
            colour = G.C.MONEY
        })
    end
}

CrissCross.Dice.Face {
    key = "tails",
    apply = function(self, die, config)
        if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.add_card { set = "Tarot", key_append = "crcr_dice_tails_tarot" }
                    die:juice_up()
                    G.GAME.consumeable_buffer = 0
                    card_eval_status_text(die, "extra", nil, nil, nil, {
                        message = localize { type = "variable", key = "a_tarot", vars = { 1 } },
                        colour = G.C.SECONDARY_SET.Tarot
                    })
                    return true
                end
            }))
        else
            card_eval_status_text(die, "extra", nil, nil, nil, { message = localize("k_no_room_ex"), colour = G.C.RED })
        end
    end
}

CrissCross.Dice.Face {
    key = "edge",
    config = { extra = { money = 111 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.money } }
    end,
    apply = function(self, die, config)
        ease_dollars(config.extra.money)
        card_eval_status_text(die, "extra", nil, nil, nil, {
            message = localize("$") .. config.extra.money,
            dollars = config.extra.money,
            colour = G.C.MONEY
        })
    end
}

CrissCross.Dice.Face {
    key = "x",
    apply = function(self, die, config)
        SMODS.destroy_cards(die)
        delay(0.6)
    end
}

CrissCross.Dice.Face {
    key = "x_shatter",
    apply = function(self, die, config)
        die:shatter()
        delay(0.6)
    end
}

SMODS.Sound {
    key = "ghostsalt_snake_eye_warning",
    path = "phase1/GhostSalt/crcr_ghostsalt_snake_eye_warning.ogg"
}

SMODS.Sound {
    key = "ghostsalt_snake_eye_lose",
    path = "phase1/GhostSalt/crcr_ghostsalt_snake_eye_lose.ogg"
}

CrissCross.Dice.Face {
    key = "snake_eye",
    apply = function(self, die, config)
        if die and die.ability and die.ability.crcr_snake_eye_tainted then
            G.STATE = G.STATES.GAME_OVER
            if not G.GAME.won and not G.GAME.seeded and not G.GAME.challenge then
                G.PROFILES[G.SETTINGS.profile].high_scores.current_streak.amt = 0
            end
            G:save_settings()
            G.FILE_HANDLER.force = true
            G.STATE_COMPLETE = false
            G.SETTINGS.paused = false
            play_sound("crcr_ghostsalt_snake_eye_lose", 1, 0.2)
        else
            die.ability.crcr_snake_eye_tainted = true
            play_sound("crcr_ghostsalt_snake_eye_warning", 1, 0.7)
            die:juice_up()
        end
    end
}







CrissCross.Dice.Face {
    key = "aries",
    calculate = function(self, die, config, context)
        if context.before and G.GAME.current_round.hands_played == 1 and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.add_card { set = "Tarot", key_append = "crcr_dice_aries" }
                    die:juice_up()
                    G.GAME.consumeable_buffer = 0
                    return true
                end
            }))
            return { message = localize("k_plus_tarot") }
        end
    end
}

CrissCross.Dice.Face {
    key = "taurus",
    config = { extra = { retriggers = 2 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.retriggers } }
    end,
    calculate = function(self, die, config, context)
        if context.repetition and context.cardarea == G.play and context.other_card == context.scoring_hand[1] then
            return { repetitions = config.extra.retriggers }
        end
    end
}

CrissCross.Dice.Face {
    key = "gemini",
    config = { extra = { money = 4 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.money } }
    end,
    calculate = function(self, die, config, context)
        if context.before and next(context.poker_hands["Two Pair"]) then
            return { dollars = config.extra.money }
        end
    end
}

CrissCross.Dice.Face {
    key = "cancer",
    config = { extra = { chips = 40 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.chips } }
    end,
    calculate = function(self, die, config, context)
        if context.individual and context.cardarea == G.play and context.other_card:is_suit("Clubs") then
            return { chips = config.extra.chips, message_card = context.other_card }
        end
    end
}

CrissCross.Dice.Face {
    key = "leo",
    config = { extra = { mult = 4 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.mult } }
    end,
    calculate = function(self, die, config, context)
        if context.individual and context.cardarea == G.play and context.other_card:is_suit("Hearts") then
            return { mult = config.extra.mult, message_card = context.other_card }
        end
    end
}

CrissCross.Dice.Face {
    key = "virgo",
    config = { extra = { hands = 1 } },
    loc_vars = function(self, info_queue, face, config)
        info_queue[#info_queue + 1] = G.P_TAGS.tag_standard
        return { vars = { config.extra.hands } }
    end,
    calculate = function(self, die, config, context)
        if context.end_of_round and context.main_eval and not context.game_over and G.GAME.current_round.hands_played <= config.extra.hands then
            G.E_MANAGER:add_event(Event({
                func = function()
                    add_tag(Tag("tag_standard"))
                    play_sound("generic1", 0.9 + math.random() * 0.1, 0.8)
                    play_sound("holo1", 1.2 + math.random() * 0.1, 0.4)
                    return true
                end
            }))
            return { message = localize("k_crcr_plus_standard_tag"), colour = G.C.FILTER }
        end
    end
}

CrissCross.Dice.Face {
    key = "libra",
    config = { extra = { xmult = 1.2 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.xmult } }
    end,
    calculate = function(self, die, config, context)
        if context.individual and context.cardarea == G.play and context.other_card:is_suit("Spades") then
            return { xmult = config.extra.xmult, message_card = context.other_card }
        end
    end
}

CrissCross.Dice.Face {
    key = "scorpio",
    calculate = function(self, die, config, context)
        if context.individual and context.cardarea == G.play and context.other_card:is_suit("Diamonds") and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.add_card { set = "Planet", key_append = "crcr_dice_scorpio_tarot" }
                    die:juice_up()
                    G.GAME.consumeable_buffer = 0
                    return true
                end
            }))
            return {
                message = localize { type = "variable", key = "a_planet", vars = { 1 } },
                message_card = context.other_card
            }
        end
    end
}

CrissCross.Dice.Face {
    key = "sagittarius",
    config = { extra = { added_discards = 1 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.added_discards } }
    end,
    apply = function(self, die, config)
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + config.extra.added_discards
        ease_discard(config.extra.added_discards)
    end,
    remove = function(self, die, config)
        G.GAME.round_resets.discards = G.GAME.round_resets.discards - config.extra.added_discards
        ease_discard(-config.extra.added_discards)
    end
}

CrissCross.Dice.Face {
    key = "capricorn",
    config = { extra = { money = 2 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.money } }
    end,
    calculate = function(self, die, config, context)
        if context.reroll_shop then return { dollars = config.extra.money } end
    end
}

CrissCross.Dice.Face {
    key = "aquarius",
    config = { extra = { added_hands = 1 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.added_hands } }
    end,
    apply = function(self, die, config)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands + config.extra.added_hands
        ease_hands_played(config.extra.added_hands)
    end,
    remove = function(self, die, config)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands - config.extra.added_hands
        ease_hands_played(-config.extra.added_hands)
    end
}

CrissCross.Dice.Face {
    key = "pisces",
    config = { extra = { added_value = 6 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.added_value } }
    end,
    calculate = function(self, die, config, context)
        if context.skipping_booster then
            die.ability.extra_value = die.ability.extra_value + config.extra.added_value
            die:set_cost()
            return { message = localize("k_val_up"), colour = G.C.MONEY }
        end
    end
}

CrissCross.Dice.Face {
    key = "darkhour",
    config = { extra = { xmult = 2 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.xmult } }
    end,
    calculate = function(self, die, config, context)
        if context.individual and context.cardarea == "unscored" and context.other_card:is_suit("Clubs") then
            return { xmult = config.extra.xmult, message_card = context.other_card }
        end
    end
}
