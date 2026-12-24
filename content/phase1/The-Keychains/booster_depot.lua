SMODS.Atlas{
    atlas_table = "ANIMATION_ATLAS",
    px = 128,
    py = 128,
    key = "booster_depot",
    path = "phase1/The-Keychains/booster_depot.png",
    sprite_args = {
        start_pos = {x = 0, y = 0},
        frames = 16
    }
}
CrissCross.KEYS.Shop{
    key = "booster_depot",
    order = 3,
    autogen_gateway = {
        atlas = "booster_depot",
        autogen_key = {
            pos = {x = 4, y = 0},
	        crcr_credits = {
	        	art = "AbelSketch",
	        	code = "UnusedParadox",
                team = "The Keychains",
	        },
        }
    },
    config = {bonus_pick_cost = 3, bonus_card_cost = 3, rows = 2, slots = 4},
    update = function(self, dt)
        if not G.STATE_COMPLETE then
            stop_use()
            ease_background_colour_blind(G.STATES.SHOP)
            local shop_exists = not not G.shop
            G.shop = G.shop or UIBox {
              definition = G.UIDEF.crisscross_booster_depot(self.config.rows),
              config = { align = 'tmi', offset = { x = 0, y = G.ROOM.T.y + 11 }, major = G.hand, bond = 'Weak' }
            }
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
                                    for i = 1, self.config.rows do
                                        if G["load_shop_crcr_boosters"..i] then
                                            nosave_shop = true
                                            G["shop_crcr_boosters"..i]:load(G["load_shop_crcr_boosters"..i])
                                            for k, v in ipairs(G["shop_crcr_boosters"..i].cards) do
                                                CrissCross.KEYS.create_shop_card_ui(v)
                                                if v.ability.consumeable then v:start_materialize() end
                                            end
                                            G["load_shop_crcr_boosters"..i] = nil
                                        else
                                            for j = 1, self.config.slots do
                                                G["shop_crcr_boosters"..i]:emplace(CrissCross.KEYS.create_card_for_shop(G["shop_crcr_boosters"..i], {{type = "Booster", val = 1}}, self.key))
                                            end
                                        end
                                    end
                                end
                                if not nosave_shop then SMODS.calculate_context({starting_shop = true}) end
                                if not nosave_shop then G.E_MANAGER:add_event(Event({ func = function()
                                    G.GAME.crcr_not_reroll_cost = CrissCross.KEYS.Shops.crisscrossshop_crcr_booster_depot.config.bonus_pick_cost
                                    G.GAME.crcr_not_reroll_cost_b = CrissCross.KEYS.Shops.crisscrossshop_crcr_booster_depot.config.bonus_card_cost
                                    G.GAME.crcr_bonus_booster_cards = G.GAME.crcr_bonus_booster_cards + 1
                                    G.GAME.modifiers.booster_size_mod = (G.GAME.modifiers.booster_size_mod or 0) + 1
                                    G.GAME.crcr_bonus_booster_picks = G.GAME.crcr_bonus_booster_picks + 1
                                    G.GAME.modifiers.booster_choice_mod = (G.GAME.modifiers.booster_choice_mod or 0) + 1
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
function G.UIDEF.crisscross_booster_depot(slots)
    local slot_uis = {}
    for i = 1, slots do
        G["shop_crcr_boosters"..i] = CardArea(
            G.hand.T.x+0,
            G.hand.T.y+G.ROOM.T.y + 9,
            3.57*G.CARD_W,
            1.05*G.CARD_H,
            {card_limit = CrissCross.KEYS.Shops.crisscrossshop_crcr_booster_depot.config.slots, type = 'shop', highlight_limit = 1, negative_info = true}
        )
        slot_uis[#slot_uis + 1] = 
            {n=G.UIT.R, config={align = "cm", padding = 0.4, r=0.2, colour = G.C.CLEAR, emboss = 0.05, minw = 8.2}, nodes={
                {n=G.UIT.O, config={object = G["shop_crcr_boosters"..i]}},
            }}
    end
    return CrissCross.KEYS.shop_shell(
        {{n=G.UIT.C, config={align = "tm", padding = 0.01}, nodes=slot_uis},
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
            {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
                {n=G.UIT.C, config={align = "cm", minw = 2.8, minh = 1.6, r=0.15,colour = G.C.PURPLE, button = 'crcr_bonus_pick', func = 'crcr_can_obtain_bonus_pick', hover = true,shadow = true}, nodes = {
                  {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}}, nodes={
                    {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                      {n=G.UIT.T, config={text = localize('k_crcr_bonus_choice'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
                    }},
                    {n=G.UIT.R, config={align = "cm", maxw = 1.3, minw = 1}, nodes={
                      {n=G.UIT.T, config={text = localize('$'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                      {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_not_reroll_cost', --[[used so Reroll Surplus and Reroll Glut doesn't work]] scale = 0.75, colour = G.C.WHITE, shadow = true}},
                    }}
                  }}
                }},
            }},
            {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
                {n=G.UIT.C, config={align = "cm", minw = 2.8, minh = 1.6, r=0.15,colour = G.C.GREEN, button = 'crcr_bonus_card', func = 'crcr_can_obtain_bonus_card', hover = true,shadow = true}, nodes = {
                  {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}}, nodes={
                    {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                      {n=G.UIT.T, config={text = localize('k_crcr_bonus_card'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
                    }},
                    {n=G.UIT.R, config={align = "cm", maxw = 1.3, minw = 1}, nodes={
                      {n=G.UIT.T, config={text = localize('$'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                      {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_not_reroll_cost_b', --[[used so Reroll Surplus and Reroll Glut doesn't work]] scale = 0.75, colour = G.C.WHITE, shadow = true}},
                    }}
                  }}
                }},
            }},
            {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
                {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}}, nodes={
                    {n=G.UIT.R, config={align = "cm", maxw = 2.4}, nodes={
                      {n=G.UIT.T, config={text = localize('k_crcr_bonus_picks'), scale = 0.9, colour = G.C.WHITE, shadow = true}},
                      {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_bonus_booster_picks', scale = 0.9, colour = G.C.FILTER, shadow = true}},
                    }}
                }},
            }},
            {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
                {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}}, nodes={
                    {n=G.UIT.R, config={align = "cm", maxw = 2.4}, nodes={
                      {n=G.UIT.T, config={text = localize('k_crcr_bonus_cards'), scale = 0.9, colour = G.C.WHITE, shadow = true}},
                      {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_bonus_booster_cards', scale = 0.9, colour = G.C.FILTER, shadow = true}},
                    }}
                }},
            }}
        }}
    }, "crcr_ShopSigns", 'crcr_gateway_booster_depot', 5)
end
  G.FUNCS.crcr_toggle_booster_depot = function(e)
    G.FUNCS.toggle_shop(e)
  end
  G.FUNCS.crcr_can_obtain_bonus_pick = function(e)
    if ((G.GAME.dollars-G.GAME.bankrupt_at) - G.GAME.crcr_not_reroll_cost < 0) and G.GAME.crcr_not_reroll_cost ~= 0 then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C.PURPLE
        e.config.button = 'crcr_bonus_pick'
    end
  end
  G.FUNCS.crcr_bonus_pick = function(e)
    if G.GAME.crcr_not_reroll_cost > 0 then
      inc_career_stat('c_shop_dollars_spent', G.GAME.crcr_not_reroll_cost)
      ease_dollars(-G.GAME.crcr_not_reroll_cost)
    end
    G.GAME.crcr_bonus_booster_picks = G.GAME.crcr_bonus_booster_picks + 1
    G.GAME.modifiers.booster_choice_mod = (G.GAME.modifiers.booster_choice_mod or 0) + 1
    G.GAME.crcr_not_reroll_cost = G.GAME.crcr_not_reroll_cost + 1
  end
  G.FUNCS.crcr_can_obtain_bonus_card = function(e)
    if ((G.GAME.dollars-G.GAME.bankrupt_at) - G.GAME.crcr_not_reroll_cost_b < 0) and G.GAME.crcr_not_reroll_cost_b ~= 0 then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C.GREEN
        e.config.button = 'crcr_bonus_card'
    end
  end
  G.FUNCS.crcr_bonus_card = function(e)
    if G.GAME.crcr_not_reroll_cost_b > 0 then
      inc_career_stat('c_shop_dollars_spent', G.GAME.crcr_not_reroll_cost_b)
      ease_dollars(-G.GAME.crcr_not_reroll_cost_b)
    end
    G.GAME.crcr_bonus_booster_cards = G.GAME.crcr_bonus_booster_cards + 1
    G.GAME.modifiers.booster_size_mod = (G.GAME.modifiers.booster_size_mod or 0) + 1
    G.GAME.crcr_not_reroll_cost_b = G.GAME.crcr_not_reroll_cost_b + 1
  end
