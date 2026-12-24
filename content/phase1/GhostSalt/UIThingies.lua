SMODS.Atlas {
    key = "Icons",
    path = "phase1/GhostSalt/CrissCrossIcons.png",
    px = 17,
    py = 17,
}

G.STATES.CRCR_DICE_SHOP = 123456444666
G.STATES.CRCR_DICE_ROLL = 123456444667

local game_update_ref = Game.update
function Game:update(dt)
    game_update_ref(self, dt)
    if self.STATE == self.STATES.CRCR_DICE_SHOP then
        self:crcr_update_dice_shop(dt)
    end
    if self.STATE == self.STATES.CRCR_DICE_ROLL then
        self:crcr_update_dice_roll(dt)
    end
end

function Game:crcr_update_dice_shop(dt)
    if not G.STATE_COMPLETE then
        stop_use()
        ease_background_colour_blind(G.STATES.SHOP)
        if G.crcr_shop_dice then
            G.crcr_shop_dice:remove()
            G.crcr_shop_dice = nil
        end
        G.crcr_shop_dice = CardArea(
            0, 0,
            G.GAME.crcr_max_dice_for_sale * 2.2 * G.crcr_DIE_W,
            1.7 * G.crcr_DIE_H,
            { card_limit = G.GAME.crcr_max_dice_for_sale, type = "shop", highlight_limit = 1 })

        if G.crcr_dice_shop then
            G.crcr_dice_shop:remove()
            G.crcr_dice_shop = nil
        end
        G.crcr_dice_shop = UIBox {
            definition = G.UIDEF.crcr_dice_shop_ui(),
            config = { align = "tmi", offset = { x = 0, y = G.ROOM.T.y + 11 }, major = G.hand, bond = "Weak" }
        }

        G.E_MANAGER:add_event(Event({
            func = function()
                G.crcr_dice_shop.alignment.offset.y = -4.8
                G.crcr_dice_shop.alignment.offset.x = 0

                CrissCross.crcr_die_shop_tutorial()

                for i = 1, G.GAME.crcr_max_dice_for_sale - #G.crcr_shop_dice.cards do
                    local die = SMODS.create_card { set = "crcr_Die", area = G.crcr_shop_dice }
                    G.crcr_shop_dice:emplace(die)
                    crcr_create_dice_shop_die_ui(die)
                end

                return true
            end
        }))
        G.STATE_COMPLETE = true
    end
    if self.buttons then
        self.buttons:remove(); self.buttons = nil
    end
end

function G.UIDEF.crcr_dice_shop_ui()
    local bottom_toggle = {}
    if G.GAME.crcr_die_autoroll then
        bottom_toggle = {
            {
                n = G.UIT.R,
                config = { align = "cm" },
                nodes = {
                    {
                        n = G.UIT.B,
                        config = { w = 1, h = 0.5 }
                    }
                }
            },
            {
                n = G.UIT.R,
                config = { align = "cm" },
                nodes = { create_toggle({
                    label = localize("k_crcr_roll_dice_for_me"),
                    ref_table = G.GAME,
                    ref_value = "crcr_die_autoroll",
                    callback = function()
                    end,
                }) }
            } }
    end

    local shop_sign = AnimatedSprite(0, 0, 4.4, 2.2, G.ANIMATION_ATLAS["crcr_DiceShopSign"])
    shop_sign:define_draw_steps({
        { shader = "dissolve", shadow_height = 0.05 },
        { shader = "dissolve" }
    })
    G.CRCR_DICE_SHOP_SIGN = UIBox {
        definition =
        { n = G.UIT.ROOT, config = { colour = G.C.DYN_UI.MAIN, emboss = 0.05, align = "cm", r = 0.1, padding = 0.1 }, nodes = {
            { n = G.UIT.R, config = { align = "cm", padding = 0.1, minw = 4.72, minh = 3.1, colour = G.C.DYN_UI.DARK, r = 0.1 }, nodes = {
                { n = G.UIT.R, config = { align = "cm" }, nodes = {
                    { n = G.UIT.O, config = { object = shop_sign } }
                } },
                { n = G.UIT.R, config = { align = "cm" }, nodes = {
                    { n = G.UIT.O, config = { object = DynaText({ string = { localize("ph_crcr_go_gambling") }, colours = { lighten(G.C.GOLD, 0.3) }, shadow = true, rotate = true, float = true, bump = true, scale = 0.5, spacing = 1, pop_in = 1.5, maxw = 4.3 }) } }
                } },
            } },
        } },
        config = {
            align = "cm",
            offset = { x = 0, y = -15 },
            major = G.HUD:get_UIE_by_ID("row_blind"),
            bond = "Weak"
        }
    }
    G.E_MANAGER:add_event(Event({
        trigger = "immediate",
        func = (function()
            G.CRCR_DICE_SHOP_SIGN.alignment.offset.y = 0
            return true
        end)
    }))

    local t = {
        n = G.UIT.ROOT,
        config = { align = "cl", colour = G.C.CLEAR },
        nodes = {
            UIBox_dyn_container({
                {
                    n = G.UIT.C,
                    config = { align = "cm", padding = 0.1, emboss = 0.05, r = 0.1, colour = G.C.DYN_UI.BOSS_MAIN, minw = 7.5 },
                    nodes = {
                        --[[{
                            n = G.UIT.R,
                            config = { align = "cm" },
                            nodes = {
                                {
                                    n = G.UIT.T,
                                    config = { text = localize("k_crcr_dice_buy_a_die"), scale = 0.5, colour = G.C.WHITE }
                                }
                            }
                        },]]
                        {
                            n = G.UIT.R,
                            config = { align = "cm" },
                            nodes = {
                                {
                                    n = G.UIT.B,
                                    config = { w = 1, h = 0.2 }
                                }
                            }
                        },
                        {
                            n = G.UIT.R,
                            config = { align = "cm", padding = 0.3, r = 0.2, colour = G.C.L_BLACK, emboss = 0.05 },
                            nodes = {
                                {
                                    n = G.UIT.O,
                                    config = { align = "cm", object = G.crcr_shop_dice }
                                }
                            }
                        },
                        --[[{
                            n = G.UIT.R,
                            config = { align = "cm" },
                            nodes = {
                                {
                                    n = G.UIT.T,
                                    config = { text = localize("k_crcr_dice_or"), scale = 0.5, colour = G.C.WHITE }
                                }
                            }
                        },]]
                        {
                            n = G.UIT.R,
                            config = { align = "cm" },
                            nodes = {
                                {
                                    n = G.UIT.B,
                                    config = { w = 1, h = 0.3 }
                                }
                            }
                        },
                        {
                            n = G.UIT.R,
                            config = { align = "cm", no_fill = true, padding = 0.05 },
                            nodes = {
                                {
                                    n = G.UIT.C,
                                    config = { align = "cm", no_fill = true, padding = 0.15, r = 0.2, colour = G.C.L_BLACK, emboss = 0.05 },
                                    nodes = {
                                        {
                                            n = G.UIT.R,
                                            config = { id = "crcr_dice_to_roll_button", align = "cm", padding = 0.2, minh = 0.8, r = 0.15, colour = G.C.RED, one_press = true, button = "crcr_toggle_dice_shop", hover = true, shadow = true },
                                            nodes = {
                                                {
                                                    n = G.UIT.C,
                                                    config = { align = "cm", padding = 0.2, focus_args = { button = "y", orientation = "cr" }, func = "set_button_pip" },
                                                    nodes = {
                                                        {
                                                            n = G.UIT.R,
                                                            config = { align = "cm" },
                                                            nodes = {
                                                                { n = G.UIT.T, config = { text = localize("b_continue"), scale = 0.6, colour = G.C.WHITE, shadow = true } }
                                                                --{ n = G.UIT.T, config = { text = localize("b_crcr_to_shop_" .. (crcr_die_should_do_funny() and "2" or "1")), scale = 0.4, colour = G.C.WHITE, shadow = true } }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        },
                        {
                            n = G.UIT.R,
                            config = { align = "cm" },
                            nodes = {
                                {
                                    n = G.UIT.C,
                                    config = { align = "cm" },
                                    nodes = bottom_toggle
                                }
                            }
                        }
                    }
                }
            }, false)
        }
    }
    return t
end

crcr_die_should_do_funny = function()
    if G.GAME.round_resets.ante < 3 then return false end
    if G.GAME.crcr_did_the_die_funny then return false end
    return pseudorandom("crcr_funny_die_shop_thing") > 0.99
end

function crcr_create_dice_shop_die_ui(card)
    G.E_MANAGER:add_event(Event({
        trigger = "after",
        delay = 0.43,
        blocking = false,
        blockable = false,
        func = function()
            local t1 = {
                n = G.UIT.ROOT,
                config = { minw = 0.6, align = "tm", colour = darken(G.C.BLACK, 0.2), shadow = true, r = 0.05, padding = 0.05, minh = 1 },
                nodes = {
                    {
                        n = G.UIT.R,
                        config = { align = "cm", colour = lighten(G.C.BLACK, 0.1), r = 0.1, minw = 1, minh = 0.55, emboss = 0.05, padding = 0.03 },
                        nodes = {
                            { n = G.UIT.O, config = { object = DynaText({ string = { { prefix = localize("$"), ref_table = card, ref_value = "cost" } }, colours = { G.C.MONEY }, shadow = true, silent = true, bump = true, pop_in = 0, scale = 0.5 }) } },
                        }
                    }
                }
            }
            local t2 = {
                n = G.UIT.ROOT,
                config = { ref_table = card, minw = 1.1, maxw = 1.3, padding = 0.1, align = "bm", colour = G.C.GOLD, shadow = true, r = 0.08, func = "can_buy", one_press = true, button = "buy_from_shop", hover = true },
                nodes = {
                    { n = G.UIT.T, config = { text = localize("b_buy"), colour = G.C.WHITE, scale = 0.5 } }
                }
            }

            local info_tile = SMODS.create_sprite(0, 0, 0.5, 0.5, "crcr_Icons", { x = 0, y = 0 })
            info_tile.states.drag.can = false

            local t3 = {
                n = G.UIT.ROOT,
                config = { id = "crcr_inspect_die", ref_table = card, padding = 0.1, align = "cr", colour = G.C.BLUE, shadow = true, r = 0.08, minw = 0.7, func = "crcr_can_die_inspect", button = "crcr_die_inspect", hover = true, focus_args = { type = "none" } },
                nodes = {
                    { n = G.UIT.B, config = { w = 0.2, h = 0.5 } },
                    {
                        n = G.UIT.C,
                        config = { align = "cm" },
                        nodes = {
                            {
                                n = G.UIT.R,
                                config = { align = "cm" },
                                nodes = {
                                    { n = G.UIT.O, config = { object = info_tile } }
                                }
                            }
                        }
                    },
                }
            }


            card.children.price = UIBox {
                definition = t1,
                config = {
                    align = "tm",
                    offset = { x = 0, y = 1.5 },
                    major = card,
                    bond = "Weak",
                    parent = card
                }
            }

            card.children.buy_button = UIBox {
                definition = t2,
                config = {
                    align = "bm",
                    offset = { x = 0, y = 0.3 },
                    major = card,
                    bond = "Weak",
                    parent = card
                }
            }

            card.children.crcr_inspect_die_button = UIBox {
                definition = t3,
                config = {
                    align = "cr",
                    offset = { x = -0.3, y = 0 },
                    major = card,
                    bond = "Weak",
                    parent = card
                }
            }

            card.children.price.alignment.offset.y = 0.38

            return true
        end
    }))
end

G.FUNCS.crcr_die_inspect = function(e)
    G.SETTINGS.paused = true
    G.crcr_currently_inspected_die = e.config.ref_table
    G.FUNCS.overlay_menu {
        definition = crcr_create_die_inspect_menu(e)
    }
end

G.FUNCS.crcr_can_die_inspect = function(e) end

G.FUNCS.crcr_die_weighted_select = function(e)
    for _, v in ipairs(G.crcr_your_die_face_collection) do
        v:unhighlight_all()
    end
    local new_state = not e.config.ref_table.crcr_die_weighted_selected
    for _, v in ipairs(G.crcr_your_die_face_collection) do
        for _, die in ipairs(v.cards) do
            die.crcr_die_weighted_selected = nil
        end
    end
    e.config.ref_table.crcr_die_weighted_selected = new_state and
        CrissCross.WingGaster.get_status_data(G.crcr_currently_inspected_die, "crcr_wdg_s_weighted")

    if G.crcr_currently_inspected_die then
        G.crcr_currently_inspected_die.ability.crcr_weighted_pip = e.config.ref_table.crcr_die_weighted_ix
    end
end

G.FUNCS.crcr_can_die_weighted_select = function(e) end

-- From Flipbook
function Sprite:crcr_set_atlas(atlas)
    if not atlas then return end
    local new_atlas = G.ASSET_ATLAS[atlas]
    if not new_atlas then return end

    self.atlas = new_atlas

    self.sprite = love.graphics.newQuad(
        self.sprite_pos.x * self.atlas.px,
        self.sprite_pos.y * self.atlas.py,
        self.scale.x,
        self.scale.y, self.atlas.image:getDimensions())

    self.image_dims = {}
    self.image_dims[1], self.image_dims[2] = self.atlas.image:getDimensions()
end

local card_can_highlight = CardArea.can_highlight
function CardArea:can_highlight(card)
    if self.config.crcr_weighted_selectable then
        return true
    end
    return card_can_highlight(self, card)
end

crcr_create_die_inspect_menu = function(e)
    G.crcr_your_die_face_collection = {}

    local die = e.config.ref_table
    local pips = {}
    for _, v in ipairs(die.config.center.crcr_die_pips) do
        if not v.no_display then pips[#pips + 1] = v end
    end
    local cols = die.crcr_inspect_dims and die.crcr_inspect_dims.cols or 6
    local rows = die.crcr_inspect_dims and die.crcr_inspect_dims.rows or math.ceil(#pips / cols)
    local spacing = die.config.center.display_size or { w = 31, h = 31 }
    for i = 1, rows do
        G.crcr_your_die_face_collection[i] = CardArea(G.ROOM.T.x + 0.2 * G.ROOM.T.w / 2, G.ROOM.T.h,
            cols * 1.3 * G.crcr_DIE_W * spacing.w / 31, 1.3 * G.crcr_DIE_H * spacing.h / 31,
            { card_limit = cols, type = "title", highlight_limit = 1, collection = true })
        G.crcr_your_die_face_collection[i].config.crcr_weighted_selectable = not not CrissCross.WingGaster
            .get_status_data(die, "crcr_wdg_s_weighted")
        for j = 1, cols do
            local pip = pips[((i - 1) * cols) + j]
            if pip then
                local dummy = SMODS.create_card { key = "die_crcr_dummy", area = G.crcr_your_die_face_collection[i] }
                dummy.ability.crcr_dummy_key = pip.key
                local pos = { x = 0, y = 0 }
                if pip.pos_func and type(pip.pos_func) == "string" then
                    pos = G.FUNCS[pip.pos_func](pip, die)
                else
                    pos = pip.pos
                end
                dummy.ability.crcr_dummy_pos = pos
                dummy.ability.crcr_dummy_die_key = die.config.center.key
                dummy:set_sprites(G.P_CENTERS[die.config.center.key])
                dummy.children.center:set_sprite_pos(pos or { x = 0, y = 0 })
                local display_size = G.P_CENTERS[die.config.center.key].display_size
                if display_size then
                    dummy.T.w = (display_size.w or 31) / 31
                    dummy.T.h = (display_size.h or 31) / 31
                end
                dummy.crcr_die_weighted_ix = ((i - 1) * cols) + j

                dummy.crcr_die_weighted_selected = G.crcr_currently_inspected_die.ability.crcr_weighted_pip ==
                    dummy.crcr_die_weighted_ix and
                    CrissCross.WingGaster.get_status_data(G.crcr_currently_inspected_die, "crcr_wdg_s_weighted")

                G.crcr_your_die_face_collection[i]:emplace(dummy)
            end
        end
    end

    local collection_nodes = {}
    collection_nodes[#collection_nodes + 1] = { n = G.UIT.R, nodes = { { n = G.UIT.B, config = { w = 1, h = 0.2 } } } }
    for _, v in ipairs(G.crcr_your_die_face_collection) do
        collection_nodes[#collection_nodes + 1] = { n = G.UIT.R, nodes = { { n = G.UIT.O, config = { object = v, align = "cm" } } } }
    end
    collection_nodes[#collection_nodes + 1] = { n = G.UIT.R, nodes = { { n = G.UIT.B, config = { w = 1, h = 0.15 } } } }
    local t = create_UIBox_generic_options({
        contents = {
            {
                n = G.UIT.C,
                config = { align = "cm" },
                nodes = {
                    {
                        n = G.UIT.R,
                        config = { align = "cm", r = 0.1, colour = G.C.BLACK, emboss = 0.05 },
                        nodes = {
                            {
                                n = G.UIT.C,
                                config = { align = "cm", padding = 0.07, no_fill = true },
                                nodes = collection_nodes
                            }
                        }
                    }
                }
            }
        },
        back_func = e.crcr_back_func or "crcr_exit_inspection_menu"
    })
    return t
end

G.FUNCS.crcr_exit_inspection_menu = function(e)
    G.crcr_currently_inspected_die = nil
    if G.OVERLAY_MENU then G.FUNCS.exit_overlay_menu() end
    G.SETTINGS.paused = false
end

G.FUNCS.crcr_exit_inspection_menu_to_collection = function(e)
    local page = G.crcr_currently_inspected_die and G.crcr_currently_inspected_die.crcr_collection_page or 1
    G.crcr_currently_inspected_die = nil
    G.FUNCS.crcr_your_collection_crcr_die(e, page)
end

local controllerkpuref = Controller.key_press_update
function Controller:key_press_update(key, dt)
    if key == "escape" and G.SETTINGS.paused and G.crcr_currently_inspected_die then
        G.FUNCS.crcr_exit_inspection_menu()
    end
    return controllerkpuref(self, key, dt)
end

G.FUNCS.crcr_toggle_dice_shop = function(e)
    stop_use()
    G.CONTROLLER.locks.crcr_toggle_dice_shop = true
    if G.crcr_dice_shop then
        SMODS.calculate_context({ crcr_ending_dice_shop = true })
        G.E_MANAGER:add_event(Event({
            trigger = "immediate",
            func = function()
                G.crcr_dice_shop.alignment.offset.y = G.ROOM.T.y + 29
                G.CRCR_DICE_SHOP_SIGN.alignment.offset.y = -15
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.5,
            func = function()
                G.crcr_dice_shop:remove()
                G.crcr_dice_shop = nil
                G.CRCR_DICE_SHOP_SIGN:remove()
                G.CRCR_DICE_SHOP_SIGN = nil
                G.STATE_COMPLETE = false
                if next(G.crcr_dice_area.cards) then
                    if not G.GAME.crcr_die_autoroll then
                        G.FUNCS.crcr_update_dice_in_play_area()
                    else
                        G.FUNCS.crcr_fake_toggle()
                    end
                else
                    if (G.GAME.crcr_enabled_mechanics or {})["keys"] then
                        G.STATE = CrissCross.KEYS.get_gateway_state()
                    else
                        G.STATE = G.STATES.SHOP
                    end
                end
                G.CONTROLLER.locks.crcr_toggle_dice_shop = nil
                return true
            end
        }))
    end
end

function G.FUNCS.crcr_update_dice_in_play_area()
    local sound = true
    for _, v in ipairs(G.play.cards) do
        if v.crcr_die_that_just_rolled then
            sound = false; break
        end
    end
    if not sound then
        for _, v in ipairs(G.crcr_dice_area.cards) do
            if v.crcr_die_that_just_rolled then
                sound = false; break
            end
        end
    end
    if sound and next(G.crcr_dice_area.cards) then
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound("crcr_ghostsalt_please_roll_" ..
                    (#G.crcr_dice_area.cards > 1 and "dice" or "die"), 1, 0.8)
                return true
            end
        }))
    end
    local chosen
    if next(G.play.cards) then
        for _, v in ipairs(G.play.cards) do
            if not v.crcr_die_that_just_rolled then
                chosen = v
                break
            end
        end
    end
    if not chosen then
        for _, v in ipairs(G.crcr_dice_area.cards) do
            if not v.crcr_die_that_just_rolled then
                chosen = v
                break
            end
        end
    end
    for _, v in ipairs(G.play.cards) do
        draw_card(G.play, G.crcr_dice_area, 1, "up", true, v)
    end
    if not chosen then
        G.FUNCS.crcr_toggle_dice_roll()
    else
        G.STATE = G.STATES.CRCR_DICE_ROLL
        draw_card(G.crcr_dice_area, G.play, 1, "up", true, chosen)
    end
end

function G.FUNCS.crcr_update_dice_in_play_area_auto()
    local chosen
    if next(G.play.cards) then
        for _, v in ipairs(G.play.cards) do
            if not v.crcr_die_that_just_rolled then
                chosen = v
                break
            end
        end
    end
    if not chosen then
        for _, v in ipairs(G.crcr_dice_area.cards) do
            if not v.crcr_die_that_just_rolled then
                chosen = v
                break
            end
        end
    end

    if not chosen then
        G.FUNCS.crcr_toggle_dice_roll()
    else
        for _, v in ipairs(G.play.cards) do
            draw_card(G.play, G.crcr_dice_area, 1, "up", true, v)
        end
        chosen.crcr_die_that_just_rolled = true
        chosen:crcr_roll_die()
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.2,
            func = function()
                G.FUNCS.crcr_update_dice_in_play_area_auto()
                return true
            end
        }))
    end
end

function Game:crcr_update_dice_roll(dt)
    if not G.STATE_COMPLETE and not G.GAME.crcr_die_autoroll then
        stop_use()
        ease_background_colour_blind(G.STATES.SHOP)
        G.crcr_dice_roll = G.crcr_dice_roll or UIBox {
            definition = G.UIDEF.crcr_dice_roll_ui(),
            config = { align = "tmi", offset = { x = 0, y = G.ROOM.T.y + 11 }, major = G.hand, bond = "Weak" }
        }
        G.E_MANAGER:add_event(Event({
            func = function()
                G.crcr_dice_roll.alignment.offset.y = -4
                G.crcr_dice_roll.alignment.offset.x = 0
                return true
            end
        }))

        G.STATE_COMPLETE = true
    end
    if self.buttons then
        self.buttons:remove(); self.buttons = nil
    end
end

function G.UIDEF.crcr_dice_roll_ui()
    local top_dynatext = DynaText({
        string = localize("k_crcr_roll_the_" .. (#G.crcr_dice_area.cards > 1 and "dice" or "die")),
        colours = { G.C.WHITE },
        rotate = 1,
        shadow = true,
        bump = true,
        float = true,
        scale = 0.8,
        pop_in = 0.6,
        G.SPEEDFACTOR,
        pop_in_rate = 1.5 * G.SPEEDFACTOR
    })

    local check = Sprite(0, 0, 0.5, 0.5, G.ASSET_ATLAS["icons"], { x = 1, y = 0 })
    check.states.drag.can = false
    check.states.visible = false

    local toggle_thing =
    {
        n = G.UIT.R,
        config = { align = "cm", padding = 0.1, r = 0.1, colour = G.C.CLEAR, focus_args = { funnel_from = true } },
        nodes = {
            {
                n = G.UIT.C,
                config = { align = "cr", minw = 3 },
                nodes = {
                    { n = G.UIT.T, config = { text = localize("k_crcr_roll_dice_for_me"), scale = 0.4, colour = G.C.UI.TEXT_LIGHT } },
                    { n = G.UIT.B, config = { w = 0.1, h = 0.1 } },
                }
            },
            {
                n = G.UIT.C,
                config = { align = "cl", minw = 0.9 },
                nodes = {
                    {
                        n = G.UIT.C,
                        config = { align = "cm", r = 0.1, colour = G.C.BLACK },
                        nodes = {
                            {
                                n = G.UIT.C,
                                config = {
                                    align = "cm",
                                    r = 0.1,
                                    padding = 0.03,
                                    minw = 0.4,
                                    minh = 0.4,
                                    outline_colour = G.C.WHITE,
                                    outline = 1.2,
                                    line_emboss = 0.5,
                                    ref_table = {},
                                    colour = G.C.BLACK,
                                    button = "crcr_fake_toggle",
                                    button_dist = 0.2,
                                    hover = true,
                                    toggle_callback = function() end,
                                    func = "crcr_fake_can_toggle",
                                    one_press = true,
                                    focus_args = { funnel_to = true }
                                },
                                nodes = {
                                    { n = G.UIT.O, config = { object = check } },
                                }
                            },
                        }
                    }
                }
            },
        }
    }


    local t = {
        n = G.UIT.ROOT,
        config = { align = "cl", colour = G.C.CLEAR },
        nodes = {
            {
                n = G.UIT.C,
                config = { colour = G.C.CLEAR },
                nodes = {
                    {
                        n = G.UIT.R,
                        config = { align = "cm" },
                        nodes = {
                            {
                                n = G.UIT.O,
                                config = { object = top_dynatext }
                            }
                        }
                    },
                    {
                        n = G.UIT.R,
                        config = { align = "cm" },
                        nodes = {
                            {
                                n = G.UIT.B,
                                config = { w = 1, h = 2 }
                            }
                        }
                    },
                    {
                        n = G.UIT.R,
                        config = { align = "cm" },
                        nodes = {
                            {
                                n = G.UIT.C,
                                config = { align = "cm", no_fill = true, padding = 0.15, r = 0.2, colour = G.C.L_BLACK, emboss = 0.05 },
                                nodes = {
                                    {
                                        n = G.UIT.R,
                                        config = { id = "crcr_dice_to_shop_button", align = "cm", padding = 0.2, minh = 0.8, r = 0.15, colour = G.C.RED, button = "crcr_roll_die_from_button", func = "crcr_can_roll_die_from_button", hover = true, shadow = true },
                                        nodes = {
                                            {
                                                n = G.UIT.C,
                                                config = { align = "cm", padding = 0.2, focus_args = { button = "y", orientation = "cr" }, func = "set_button_pip" },
                                                nodes = {
                                                    {
                                                        n = G.UIT.R,
                                                        config = { align = "cm" },
                                                        nodes = {
                                                            { n = G.UIT.T, config = { text = localize("b_crcr_roll"), scale = 0.6, colour = G.C.WHITE, shadow = true } }
                                                            --{ n = G.UIT.T, config = { text = localize("b_crcr_to_shop_" .. (crcr_die_should_do_funny() and "2" or "1")), scale = 0.4, colour = G.C.WHITE, shadow = true } }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    },
                    {
                        n = G.UIT.R,
                        config = { align = "cm" },
                        nodes = {
                            {
                                n = G.UIT.B,
                                config = { w = 1, h = 2 },
                            }
                        }
                    },
                    {
                        n = G.UIT.R,
                        config = { align = "cm" },
                        nodes = {
                            toggle_thing
                        }
                    }
                }
            }
        }
    }
    return t
end

function G.FUNCS.crcr_fake_toggle(e)
    G.STATE = G.STATES.CRCR_DICE_ROLL
    G.GAME.crcr_die_autoroll = true
    G.CONTROLLER.locks.crcr_roll_die_from_auto = true
    stop_use()

    if G.crcr_dice_roll then
        G.E_MANAGER:add_event(Event({
            trigger = "immediate",
            func = function()
                G.crcr_dice_roll.alignment.offset.y = G.ROOM.T.y + 29
                return true
            end
        }))
    end
    G.FUNCS.crcr_update_dice_in_play_area_auto()
end

function G.FUNCS.crcr_fake_can_toggle(e)
    if G.GAME.crcr_die_autoroll then
        e.config.colour = G.C.GREEN
        e.children[1].states.visible = true
        e.children[1].config.object.states.visible = true
    else
        e.config.colour = G.C.BLACK
        e.children[1].states.visible = false
        e.children[1].config.object.states.visible = false
    end
end

G.FUNCS.crcr_roll_die_from_button = function(e)
    if G.play.cards[1] and not G.GAME.crcr_die_autoroll then
        stop_use()
        G.CONTROLLER.locks.crcr_roll_die_from_button = true
        G.play.cards[1].crcr_die_that_just_rolled = true
        G.play.cards[1]:crcr_roll_die()
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.2,
            func = function()
                G.FUNCS.crcr_update_dice_in_play_area()
                G.CONTROLLER.locks.crcr_roll_die_from_button = nil
                return true
            end
        }))
    end
end

G.FUNCS.crcr_can_roll_die_from_button = function(e)
    if G.CONTROLLER.locked or G.GAME.crcr_die_autoroll then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C.RED
        e.config.button = "crcr_roll_die_from_button"
    end
end

G.FUNCS.crcr_toggle_dice_roll = function(e)
    stop_use()
    G.CONTROLLER.locks.crcr_toggle_dice_roll = true
    for _, v in ipairs(G.play.cards) do
        v.crcr_die_that_just_rolled = nil
    end
    for _, v in ipairs(G.crcr_dice_area.cards) do
        v.crcr_die_that_just_rolled = nil
    end
    SMODS.calculate_context({ crcr_ending_dice_roll = true })
    if G.crcr_dice_roll then
        G.E_MANAGER:add_event(Event({
            trigger = "immediate",
            func = function()
                G.crcr_dice_roll.alignment.offset.y = G.ROOM.T.y + 29
                return true
            end
        }))
    end
    G.E_MANAGER:add_event(Event({
        trigger = "after",
        delay = 0.2,
        func = function()
            if G.crcr_dice_roll then
                G.crcr_dice_roll:remove()
                G.crcr_dice_roll = nil
            end
            G.STATE_COMPLETE = false
            if (G.GAME.crcr_enabled_mechanics or {})["keys"] then
                G.STATE = CrissCross.KEYS.get_gateway_state()
            else
                G.STATE = G.STATES.SHOP
            end
            G.CONTROLLER.locks.crcr_toggle_dice_roll = nil
            G.CONTROLLER.locks.crcr_roll_die_from_auto = nil
            return true
        end
    }))
end
