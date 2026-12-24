SMODS.Atlas{
    atlas_table = "ANIMATION_ATLAS",
    px = 128,
    py = 128,
    key = "casino_gateway",
    path = "phase2/Opal/The-Keychains/gateway.png",
    sprite_args = {
        start_pos = {x = 0, y = 0},
        frames = 4,
        fps = 5,
    }
}

SMODS.Atlas {
    key = "casino_key",
    path = "phase2/Opal/The-Keychains/key.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "casino_sign",
    path = "phase2/Opal/The-Keychains/shop_sign.png",
    px = 113,
    py = 57,
}

CrissCross.KEYS.Shop{
    key = "casino",
    order = 0,
    autogen_gateway = {
        pos = {x = 0, y = 0},
        atlas = "casino_gateway",
        autogen_key = {
            pos = {x = 0, y = 0},
            atlas = "casino_key",
            crcr_credits = {
                art = 'Opal',
                code = 'Opal'
            },
            mechanics = {"keys", "wheel"},
            autogen_consumable = {
                pos = {x = 0, y = 0},
                atlas = "casino_key",
                mechanics = {"keys", "wheel"},
            },
        }
    },
    update = function(self, dt)
        if not G.STATE_COMPLETE then
            stop_use()
            ease_background_colour_blind(G.STATES.SHOP)
            local shop_exists = not not G.shop
            if not shop_exists then
                G.casino = {min_bet = 1, bet = 4, max_bet = 30}
                CrissCross.Wheel.setup_wheel({count = 37, scale = 8.0, container = G.casino})
                CrissCross.Wheel.create_wheel({count = 37, scale = 8.0, offset = {x=0, y=10}, container = G.casino, casino = true, duration = 20})
            end
            G.shop = G.shop or UIBox {
              definition = G.UIDEF.crcr_casino_ui(),
              config = { align = 'tmi', offset = { x = 0, y = G.ROOM.T.y + 11 }, major = G.hand, bond = 'Weak' }
            }
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.shop.alignment.offset.y = -5.7
                    G.shop.alignment.offset.x = 0
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.2,
                        blockable = false,
                        func = function()
                            if math.abs(G.shop.T.y - G.shop.VT.y) < 3 then
                                G.ROOM.jiggle = G.ROOM.jiggle + 3
                                play_sound('cardFan2')
                                local nosave_shop = nil
                                if not shop_exists then
                                    if G["load_casino_prizes"] then
                                        nosave_shop = true
                                            G["casino_prizes"]:load(G["load_casino_prizes"])
                                            for k, v in ipairs(G["casino_prizes"].cards) do
                                                v.T.w = v.T.w * 0.475
                                                v.T.h = v.T.h * 0.475
                                            end
                                            G["load_casino_prizes"] = nil
                                        else
                                            local _fks = {'pz_crcr_green'}
                                            for i = 1, 18 do
                                                _fks[#_fks+1] = 'pz_crcr_red'
                                                _fks[#_fks+1] = 'pz_crcr_black'
                                            end
                                            for i=1, 37 do
                                                local _card = SMODS.create_card({set = 'crcr_Prize', attributes = {''}, silent = true, immediate = true, scale = {w = 0.475, h = 0.475}, no_edition = true, key = _fks[i]})
                                                G["casino_prizes"]:emplace(_card)
                                            end
                                        end
                                end
                                if not nosave_shop then SMODS.calculate_context({starting_shop = true}) end
                                if not nosave_shop then G.E_MANAGER:add_event(Event({ func = function()
                                    save_run()
                                return true end})) end
                                return true
                            end
                        end
                    }))
                    return true
                end
            }))
            G.STATE_COMPLETE = true
        end
        if self.buttons then
            self.buttons:remove(); self.buttons = nil
        end
    end
}

function G.UIDEF.crcr_casino_ui()
    local shop_sign = Sprite(0, 0, 4.4, 2.2, G.ASSET_ATLAS['crcr_casino_sign'])
    G.SHOP_SIGN = UIBox {
    definition =
    { n = G.UIT.ROOT, config = { colour = G.C.DYN_UI.MAIN, emboss = 0.05, align = 'cm', r = 0.1, padding = 0.1 }, nodes = {
      { n = G.UIT.R, config = { align = "cm", padding = 0.1, minw = 4.72, minh = 3.1, colour = G.C.DYN_UI.DARK, r = 0.1 }, nodes = {
        { n = G.UIT.R, config = { align = "cm" }, nodes = {
          { n = G.UIT.O, config = { object = shop_sign } }
        } },
        { n = G.UIT.R, config = { align = "cm" }, nodes = {
          { n = G.UIT.O, config = { object = DynaText({ string = { localize("k_gambling_ex") }, colours = { lighten(G.C.GOLD, 0.3) }, shadow = true, rotate = true, float = true, bump = true, scale = 0.5, spacing = 1, pop_in = 1.5, maxw = 4.3 }) } }
        } },
      } },
    } },
    config = {
      align = "cm",
      offset = { x = 0, y = -15 },
      major = G.HUD:get_UIE_by_ID('row_blind'),
      bond = 'Weak'
    }
  }
  G.E_MANAGER:add_event(Event({
    trigger = 'immediate',
    func = (function()
      G.SHOP_SIGN.alignment.offset.y = 0
      return true
    end)
  }))
    return {n=G.UIT.ROOT, config = {colour = G.C.DYN_UI.MAIN, emboss = 0.05, padding = 0.05, align = 'cm', r = 0.1}, nodes = {
                {n=G.UIT.R, config = {align = 'bm', padding = 0.1, colour = G.C.DYN_UI.BOSS_DARK, r = 0.1}, nodes = {
                    {n=G.UIT.C, config = {align = "cm", colour = G.C.BLACK, padding = 0.1, r = 0.1}, nodes = {
                        {n=G.UIT.R, config = {align = 'cm', padding = 0.1, colour = G.C.DYN_UI.BOSS_DARK, r = 0.1, minh = 2.5}, nodes = {
                            {n=G.UIT.C, config = {align = "tm", colour = G.C.CLEAR}, nodes = {
                                {n=G.UIT.O, config = {object = G.casino.wheel_sprite}}
                            }},
                            {n=G.UIT.C, config = {align = "cm", colour = G.C.CLEAR, padding = 0.05}, nodes = {
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm'}, nodes = {
                                    {n=G.UIT.T, config={text = localize('k_bet_c'), scale = 0.8, colour = G.C.WHITE, shadow = true}},
                                    {n=G.UIT.T, config={text = localize('$'), scale = 0.8, colour = G.C.GOLD, shadow = true}},
                                    {n=G.UIT.T, config={ref_table = G.casino, ref_value = 'bet', scale = 0.8, colour = G.C.GOLD, shadow = true}}
                                }},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm'}, nodes = {
                                    {n=G.UIT.T, config={text = localize('k_min_bet_c'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
                                    {n=G.UIT.T, config={text = localize('$'), scale = 0.4, colour = G.C.GOLD, shadow = true}},
                                    {n=G.UIT.T, config={ref_table = G.casino, ref_value = 'min_bet', scale = 0.4, colour = G.C.GOLD, shadow = true}}
                                }},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm'}, nodes = {
                                    {n=G.UIT.T, config={text = localize('k_max_bet_c'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
                                    {n=G.UIT.T, config={text = localize('$'), scale = 0.4, colour = G.C.GOLD, shadow = true}},
                                    {n=G.UIT.T, config={ref_table = G.casino, ref_value = 'max_bet', scale = 0.4, colour = G.C.GOLD, shadow = true}}
                                }},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm'}, nodes = {{n=G.UIT.B, config = {colour = G.C.CLEAR, w = 1, h = 0.2}}}},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm', padding = 0.1}, nodes = {
                                    {n=G.UIT.C, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
                                        CrissCross.Wheel.change_bet_button(1)
                                    }},
                                    {n=G.UIT.C, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
                                        CrissCross.Wheel.change_bet_button(5)
                                    }},
                                    {n=G.UIT.C, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
                                        CrissCross.Wheel.change_bet_button('Max')
                                    }},
                                }},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm', padding = 0.1}, nodes = {
                                    {n=G.UIT.C, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
                                        CrissCross.Wheel.change_bet_button(-1)
                                    }},
                                    {n=G.UIT.C, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
                                        CrissCross.Wheel.change_bet_button(-5)
                                    }},
                                    {n=G.UIT.C, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
                                        CrissCross.Wheel.change_bet_button('Min')
                                    }},
                                }},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm'}, nodes = {{n=G.UIT.B, config = {colour = G.C.CLEAR, w = 1, h = 1.2}}}},
                                {n=G.UIT.R, config = {button = 'crcr_spin_wheel', bet = 'red', colour = G.C.RED, r = 0.1, padding = 0.1, align = 'cm', minw = 2.5, hover = true,shadow = true, func = 'crcr_can_spin_casino'}, nodes = {
                                    {n=G.UIT.C, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
                                        {n=G.UIT.R, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {{n=G.UIT.T, config = {align = 'cm', text = localize('b_bet_red'), colour = G.C.UI.TEXT_LIGHT, scale = 0.5, shadow = true}}}},
                                    }},
                                }},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm'}, nodes = {{n=G.UIT.B, config = {colour = G.C.CLEAR, w = 1, h = 0.1}}}},
                                {n=G.UIT.R, config = {button = 'crcr_spin_wheel', bet = 'black', colour = G.C.BLACK, r = 0.1, padding = 0.1, align = 'cm', minw = 2.5, hover = true,shadow = true, func = 'crcr_can_spin_casino'}, nodes = {
                                    {n=G.UIT.C, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
                                        {n=G.UIT.R, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {{n=G.UIT.T, config = {align = 'cm', text = localize('b_bet_black'), colour = G.C.UI.TEXT_LIGHT, scale = 0.5, shadow = true}}}},
                                    }},
                                }},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm'}, nodes = {{n=G.UIT.B, config = {colour = G.C.CLEAR, w = 1, h = 0.1}}}},
                                {n=G.UIT.R, config = {button = 'crcr_spin_wheel', bet = 'green', colour = G.C.GREEN, r = 0.1, padding = 0.1, align = 'cm', minw = 2.5, hover = true,shadow = true, func = 'crcr_can_spin_casino'}, nodes = {
                                    {n=G.UIT.C, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
                                        {n=G.UIT.R, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {{n=G.UIT.T, config = {align = 'cm', text = localize('b_bet_green'), colour = G.C.UI.TEXT_LIGHT, scale = 0.5, shadow = true}}}},
                                    }},
                                }},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm'}, nodes = {{n=G.UIT.B, config = {colour = G.C.CLEAR, w = 1, h = 0.1}}}},
                                {n=G.UIT.R,config={id = 'next_round_button', align = "cm", minw = 2.8, minh = 1.6, r=0.15,colour = G.C.RED, one_press = true, button = 'crcr_toggle_casino', func = 'crcr_can_exit_casino', hover = true,shadow = true}, nodes = {
                                    {n=G.UIT.R, config={align = "cm", padding = 0.07, focus_args = {button = 'y', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
                                        {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                                            {n=G.UIT.T, config={text = (#CrissCross.KEYS.calc_valid_gateways() > 1 and localize('b_selshops_1') or localize('b_next_round_1')), scale = 0.4, colour = G.C.WHITE, shadow = true}}
                                        }},
                                        {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                                            {n=G.UIT.T, config={text = (#CrissCross.KEYS.calc_valid_gateways() > 1 and localize('b_selshops_2') or localize('b_next_round_2')), scale = 0.4, colour = G.C.WHITE, shadow = true}}
                                        }}   
                                    }},              
                                }},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm'}, nodes = {{n=G.UIT.B, config = {colour = G.C.CLEAR, w = 1, h = 5}}}},
                            }}
                        }},
                    }},
                }},
            }
        }
end

G.FUNCS.crcr_spin_wheel = function(e)

    G.casino.spinning = true
    G.casino.crcr_wheel.mult = (6 + 2*(pseudorandom('crcr_wheel')*(17.1/(1/(2/20)))))

    local winner = (G.casino.crcr_wheel.mult * math.exp((-(1/(20/G.SETTINGS.GAMESPEED)))*20/G.SETTINGS.GAMESPEED)*20/G.SETTINGS.GAMESPEED)
    winner = winner - (math.floor(winner/(2*math.pi))*2*math.pi)
    winner = math.ceil(winner/(math.pi/((37)/2)))

    G.casino.winning_card = G.casino_prizes.cards[winner]

    local ret = G.casino.winning_card.config.center.name

    local _d_dollars = -(G.casino.bet)
    if ('pz_crcr_'..e.config.bet) == ret then
        if e.config.bet == 'green' then
            _d_dollars = 3*G.casino.bet
        else
            _d_dollars = G.casino.bet
        end
    end
    
    G.E_MANAGER:add_event(Event({
        trigger = 'before',
        delay = 21/G.SETTINGS.GAMESPEED,
        timer = 'REAL',
        func = function()
            G.casino.crcr_wheel.last_spun = G.TIMERS.REAL
            G.casino.crcr_wheel.stop = G.casino.crcr_wheel.last_spun+(20/G.SETTINGS.GAMESPEED)
            G.casino.wheel_sprite.T.r = 0
    return true end}))
        
    G.E_MANAGER:add_event(Event({ trigger = 'before', delay = 1, func = function()
        G.casino.winning_card.T.w = G.casino.winning_card.T.w/0.475
        G.casino.winning_card.T.h = G.casino.winning_card.T.h/0.475
    return true end}))

    G.E_MANAGER:add_event(Event({ trigger = 'immediate', func = function()
        G.casino.winning_card.T.w = G.casino.winning_card.T.w*0.475
        G.casino.winning_card.T.h = G.casino.winning_card.T.h*0.475
        G.casino.winning_card = nil
        G.casino.spinning = nil
        ease_dollars(_d_dollars)
    return true end}))
end

function CrissCross.Wheel.change_bet_button(bet)
    local colour = G.C.RED
    if (type(bet) == 'number' and bet > 0) or (type(bet) == 'string' and bet == 'Max') then
        colour = G.C.GREEN
    end
    return {n=G.UIT.R, config = {button = 'crcr_change_bet', bet = bet, colour = colour, r = 0.1, padding = 0.1, align = 'cm', minw = 0.5, hover = true,shadow = true, func = 'crcr_can_change_bet'}, nodes = {
        {n=G.UIT.C, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
            {n=G.UIT.R, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
                {n=G.UIT.T, config = {align = 'cm', text = bet, colour = G.C.UI.TEXT_LIGHT, scale = 0.3, shadow = true}},
            }},
        }},
    }}
end

G.FUNCS.crcr_change_bet = function(e)
    if type(e.config.bet) == 'number' then
        G.casino.bet = G.casino.bet + e.config.bet
    else
        G.casino.bet = G.casino[string.lower(e.config.bet)..'_bet']
    end
end

G.FUNCS.crcr_can_change_bet = function(e)
    if not G.casino or (type(e.config.bet) == 'number' and ((G.casino.bet + e.config.bet > G.casino.max_bet) or (G.casino.bet + e.config.bet < G.casino.min_bet))) or G.casino.spinning then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        if (type(e.config.bet) == 'number' and e.config.bet > 0) or (type(e.config.bet) == 'string' and e.config.bet == 'Max') then
            e.config.colour = G.C.GREEN
        else
            e.config.colour = G.C.RED
        end
        e.config.button = "crcr_change_bet"
    end
end

G.FUNCS.crcr_can_spin_casino = function(e)
    if not G.casino or G.casino.spinning or (G.casino.bet > G.GAME.dollars - G.GAME.bankrupt_at) then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C[string.upper(e.config.bet)]
        e.config.button = 'crcr_spin_wheel'
    end
end

G.FUNCS.crcr_can_exit_casino = function(e)
    if not G.casino or G.casino.spinning then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C.RED
        e.config.button = 'crcr_toggle_casino'
    end
end

G.FUNCS.crcr_toggle_casino = function(e)
    stop_use()
    G.CONTROLLER.locks.crcr_toggle_casino = true
    local gateways = #CrissCross.KEYS.calc_valid_gateways()
    if gateways <= 1 then
        SMODS.calculate_context({ending_shop = true})
    end
    G.E_MANAGER:add_event(Event({
        trigger = "immediate",
        func = function()
            G.shop.alignment.offset.y = G.ROOM.T.y + 29
            G.casino.wheel_sprite.crcr_wheel_extra:remove()
            G.casino_prizes:remove()
            G.casino.wheel_sprite:remove()
            G.casino = nil
            return true
        end
    }))
    G.E_MANAGER:add_event(Event({
        trigger = "after",
        delay = 0.2,
        func = function()
            G.shop:remove()
            G.shop = nil
            G.SHOP_SIGN:remove()
            G.SHOP_SIGN = nil
            G.STATE_COMPLETE = false
            if gateways > 1 then
              G.STATE = G.STATES.KEYS_GATEWAY_SELECT
            else
              G.STATE = G.STATES.BLIND_SELECT
              G.GAME.crcr_unlocked_shops = nil
            end
            G.CONTROLLER.locks.crcr_toggle_casino = nil
            return true
        end
    }))
end
