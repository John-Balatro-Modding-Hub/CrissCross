local inject_jokers_that_dont_inject = {
    j_crcr_sqx_pdv = true
}
--note for notmario: please add other inject jokers that don't inject to this table
SMODS.Atlas{
    atlas_table = "ANIMATION_ATLAS",
    px = 128,
    py = 128,
    key = "hospital",
    path = "phase2/The-Keychains/hospital.png",
    sprite_args = {
        start_pos = {x = 0, y = 0},
        frames = 20
    }
}
CrissCross.KEYS.Shop{
    key = "hospital",
    order = 6,
    autogen_gateway = {
        atlas = "hospital",
        autogen_key = {
            pos = {x = 1, y = 1},
	        crcr_credits = {
	        	art = "Inkyst",
	        	code = "UnusedParadox",
                team = "The Keychains",
	        },
        }
    },
    mechanics = {"inject", "keys"},
    config = {slots = 3, increase_dosage_cost = 5, maximize_dosage_cost = 7},
    update = function(self, dt)
        if not G.STATE_COMPLETE then
            stop_use()
            ease_background_colour_blind(G.STATES.SHOP)
            local shop_exists = not not G.shop
            G.shop = G.shop or UIBox {
              definition = G.UIDEF.crisscross_hospital(),
              config = { align = 'tmi', offset = { x = 0, y = G.ROOM.T.y + 11 }, major = G.hand, bond = 'Weak' }
            }
            local hospital = CrissCross.KEYS.Shops.crisscrossshop_crcr_hospital.config
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.shop.alignment.offset.y = -5.3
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
                                    if G.load_shop_crisscross_hospital_area then
                                        nosave_shop = true
                                        G.shop_crisscross_hospital_area:load(G.load_shop_crisscross_hospital_area)
                                        for k, v in ipairs(G.shop_crisscross_hospital_area.cards) do
                                            CrissCross.KEYS.create_shop_card_ui(v, true)
                                            if v.ability.consumeable then v:start_materialize() end
                                            for _kk, vvv in ipairs(G.GAME.tags) do
                                                if vvv:apply_to_run({type = 'store_joker_modify', card = v}) then break end
                                            end
                                        end
                                        G.load_shop_crisscross_hospital_area = nil
                                    else
                                        local tempban = {}
                                        for k, _ in pairs(inject_jokers_that_dont_inject) do
                                            if not G.GAME.banned_keys[k] then
                                                tempban[#tempban+1] = k
                                                G.GAME.banned_keys[k] = true
                                            end
                                        end
                                        for i = 1, hospital.slots do
                                            G.shop_crisscross_hospital_area:emplace(CrissCross.KEYS.create_card_for_shop_expanded({area = G.shop_crisscross_hospital_area,
                                            rates = {{attributes = {"inject"}, val = 1, set = "Joker", force_stickers = {"crcr_inc_dosage"}}}, shop = self.key}))
                                        end
                                        for _, v in ipairs(tempban) do
                                            G.GAME.banned_keys[v] = false
                                        end
                                    end
                                end
                                if not nosave_shop then SMODS.calculate_context({starting_shop = true}) end
                                if not nosave_shop then G.E_MANAGER:add_event(Event({ func = function() save_run(); return true end})) end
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
SMODS.Atlas { key = 'keys_stickers', path = 'phase1/The-Keychains/sticker.png', px = 71, py = 95 }
SMODS.Sticker {
    key = "inc_dosage",
    badge_colour = HEX('4ab679'),
    atlas = "keys_stickers",
    pos = { x = 0, y = 0 },
	crcr_credits = {
		art = "Inkyst",
		code = "UnusedParadox",
        team = "The Keychains",
	},
    should_apply = function(self, card, center, area, bypass_roll)
        return G.crcr_should_dosage_up_apply
    end,
    config = {
        inject_increase = 10 -- expressed in percent for loc_vars reasons. divided by 100 for any actual use
    },
    loc_vars = function(self, info_queue, card)
        return { vars = {card.ability.crcr_inc_dosage.inject_increase} }
    end
}
SMODS.Sticker {
    key = "max_dosage",
    badge_colour = HEX('49dbc8'),
    atlas = "keys_stickers",
    pos = { x = 1, y = 0 },
	crcr_credits = {
		art = "Inkyst",
		code = "UnusedParadox",
        team = "The Keychains",
	},
    should_apply = function(self, card, center, area, bypass_roll)
        return G.crcr_should_dosage_up_apply
    end,
    apply = function(self, card, val)
        SMODS.Sticker.apply(self, card, val)
        if val then SMODS.Sticker.apply(SMODS.Stickers.crcr_inc_dosage, card, false) end -- Removes the lvl 1 sticker when lvl 2 is applied.
    end,
    config = {
        inject_increase = 20 -- expressed in percent for loc_vars reasons. divided by 100 for any actual use
    },
    loc_vars = function(self, info_queue, card)
        return { vars = {card.ability.crcr_max_dosage.inject_increase} }
    end
}
local calcjoker = Card.calculate_joker
function Card:calculate_joker(context)
    local ret, ret2 = calcjoker(self, context)
    if type(ret) == "table" and ret.crcr_sqx_inject then
        if self.ability.crcr_inc_dosage then ret.crcr_sqx_inject = ret.crcr_sqx_inject + (self.ability.crcr_inc_dosage.inject_increase/100) end
        if self.ability.crcr_max_dosage then ret.crcr_sqx_inject = ret.crcr_sqx_inject + (self.ability.crcr_max_dosage.inject_increase/100) end
    end
    return ret, ret2
end
function G.UIDEF.crisscross_hospital()
    local hospital = CrissCross.KEYS.Shops.crisscrossshop_crcr_hospital.config
    G.GAME.crcr_not_reroll_cost = hospital.increase_dosage_cost
    G.GAME.crcr_not_reroll_cost_b = hospital.maximize_dosage_cost
    G.shop_crisscross_hospital_area = CardArea(
        G.hand.T.x+0,
        G.hand.T.y+G.ROOM.T.y + 9,
        3.57*G.CARD_W,
        1.05*G.CARD_H, 
        {card_limit = hospital.slots, type = 'shop', highlight_limit = 1, negative_info = true}
    )
    return CrissCross.KEYS.shop_shell(
        {{n=G.UIT.C, config={align = "tm", padding = 0.01}, nodes={
            {n=G.UIT.R, config={align = "cm", padding = 0.01, r=0.2, colour = G.C.CLEAR, emboss = 0.05, minw = 8.2}, nodes={
                {n=G.UIT.O, config={object = G.shop_crisscross_hospital_area}},
            }},
        }},
        {n=G.UIT.C, config={align = "cm", padding = 0.1}, nodes={
            {n=G.UIT.R, config={align = "cm", padding = 0.1}, nodes={
                {n=G.UIT.R,config={id = 'next_round_button', align = "cm", minw = 2.8, minh = 1.6, r=0.15,colour = G.C.RED, one_press = true, button = 'toggle_shop_from_gateway', hover = true,shadow = true}, nodes = {
                    {n=G.UIT.R, config={align = "cm", padding = 0.07, focus_args = {button = 'y', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
                        {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                            {n=G.UIT.T, config={text = (#CrissCross.KEYS.calc_valid_gateways() > 1 and localize('b_selshops_1') or localize('b_next_round_1')), scale = 0.4, colour = G.C.WHITE, shadow = true}}
                        }},
                        {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                            {n=G.UIT.T, config={text = (#CrissCross.KEYS.calc_valid_gateways() > 1 and localize('b_selshops_2') or localize('b_next_round_2')), scale = 0.4, colour = G.C.WHITE, shadow = true}}
                        }}   
                    }},              
                }},
            }},
            {n=G.UIT.R, config={align = "cm", padding = 0.1}, nodes={
                {n=G.UIT.C, config={align = "cm", padding = 0.1}, nodes={
                    {n=G.UIT.R, config={align = "cm", minw = 2.8, minh = 1.6, r=0.15,colour = HEX('4ab679'), button = 'crcr_increase_dosage', func = 'crcr_can_increase_dosage', hover = true,shadow = true}, nodes = {
                      {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
                        {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                          {n=G.UIT.T, config={text = localize('k_crcr_increase_dosage'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
                        }},
                        {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                          {n=G.UIT.T, config={text = localize('$'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                          {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_not_reroll_cost', scale = 0.75, colour = G.C.WHITE, shadow = true}},
                        }}
                      }}
                    }}
                }}
            }},
            {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
                {n=G.UIT.C, config={align = "cm", minw = 2.8, minh = 1.6, r=0.15,colour = HEX('49dbc8'), button = 'crcr_maximize_dosage', func = 'crcr_can_maximize_dosage', hover = true,shadow = true}, nodes = {
                  {n=G.UIT.R, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}}, nodes={
                    {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                      {n=G.UIT.T, config={text = localize('k_crcr_maximize_dosage'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
                    }},
                    {n=G.UIT.R, config={align = "cm", maxw = 1.3, minw = 1}, nodes={
                      {n=G.UIT.T, config={text = localize('$'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                      {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_not_reroll_cost_b', --[[used so Reroll Surplus and Reroll Glut doesn't work]] scale = 0.75, colour = G.C.WHITE, shadow = true}},
                    }}
                  }}
                }},
            }},
        }}
    }, "crcr_ShopSigns", 'crcr_gateway_hospital', 6)
end
local is_joker_dosage_increasable = function(card)
    return card:has_attribute("inject") and (not inject_jokers_that_dont_inject[card.config.center.key]) and not card.ability.crcr_max_dosage
end
  G.FUNCS.crcr_can_increase_dosage = function(e)
    if (((G.GAME.dollars-G.GAME.bankrupt_at) - G.GAME.crcr_not_reroll_cost < 0) and G.GAME.crcr_not_reroll_cost ~= 0) or
    not (G.jokers and (#G.jokers.highlighted == 1) and (not G.jokers.highlighted[1].ability.crcr_inc_dosage) and is_joker_dosage_increasable(G.jokers.highlighted[1])) then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = HEX('4ab679')
        e.config.button = 'crcr_increase_dosage'
    end
  end
  G.FUNCS.crcr_increase_dosage = function(e)
    if G.GAME.crcr_not_reroll_cost > 0 then 
      inc_career_stat('c_shop_dollars_spent', G.GAME.crcr_not_reroll_cost)
      ease_dollars(-G.GAME.crcr_not_reroll_cost)
    end
    G.crcr_should_dosage_up_apply = true
    SMODS.Stickers.crcr_inc_dosage:apply(G.jokers.highlighted[1], true)
    G.crcr_should_dosage_up_apply = false
    G.jokers:unhighlight_all()
  end
  G.FUNCS.crcr_can_maximize_dosage = function(e)
    if (((G.GAME.dollars-G.GAME.bankrupt_at) - G.GAME.crcr_not_reroll_cost_b < 0) and G.GAME.crcr_not_reroll_cost_b ~= 0) or
    not (G.jokers and (#G.jokers.highlighted == 1 and is_joker_dosage_increasable(G.jokers.highlighted[1]))) then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = HEX('49dbc8')
        e.config.button = 'crcr_maximize_dosage'
    end
  end
  G.FUNCS.crcr_maximize_dosage = function(e)
    if G.GAME.crcr_not_reroll_cost_b > 0 then 
      inc_career_stat('c_shop_dollars_spent', G.GAME.crcr_not_reroll_cost_b)
      ease_dollars(-G.GAME.crcr_not_reroll_cost_b)
    end
    G.crcr_should_dosage_up_apply = true
    SMODS.Stickers.crcr_max_dosage:apply(G.jokers.highlighted[1], true)
    G.crcr_should_dosage_up_apply = false
    G.jokers:unhighlight_all()
  end