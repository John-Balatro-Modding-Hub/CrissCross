SMODS.Atlas{
    atlas_table = "ANIMATION_ATLAS",
    px = 128,
    py = 128,
    key = "hyperspace",
    path = "phase1/The-Keychains/hyperspace.png",
    sprite_args = {
        start_pos = {x = 0, y = 0},
        frames = 20
    }
}
CrissCross.KEYS.Shop{
    key = "hyperspace",
    order = 4,
    autogen_gateway = {
        atlas = "hyperspace",
        autogen_key = {
            pos = {x = 2, y = 0},
	        crcr_credits = {
	        	art = "AbelSketch",
	        	code = "UnusedParadox",
                team = "The Keychains",
	        },
        }
    },
    config = {bundle_cost = 2, bundle_slots = 2, bundle_columns = 2, bundle_rows = 2},
    update = function(self, dt)
        if not G.STATE_COMPLETE then
            stop_use()
            ease_background_colour_blind(G.STATES.SHOP)
            local shop_exists = not not G.shop
            G.shop = G.shop or UIBox {
              definition = G.UIDEF.crisscross_hyperspace(),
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
                                    --cardarea naming convention: shop_bundles_[which bundle, 1 for left 2 for right]_[within bundle, 1 for top row 2 for bottom]
                                    for i = 1, self.config.bundle_slots do 
                                        for j = 1, self.config.bundle_rows do
                                            if G["load_shop_bundles_"..i.."_"..j] then
                                                nosave_shop = true
                                                G["shop_bundles_"..i.."_"..j]:load(G["load_shop_bundles_"..i.."_"..j])
                                                for k, v in ipairs(G["shop_bundles_"..i.."_"..j].cards) do
                                                    if CrissCross.KEYS.Debug.prints then print("creating card for bundle "..i.." in row "..j.." number "..k) end
                                                    if v.ability.consumeable then v:start_materialize() end
                                                end
                                                G["load_shop_bundles_"..i.."_"..j] = nil
                                            else
                                                local hyperspace = CrissCross.KEYS.Shops.crisscrossshop_crcr_hyperspace
                                                G.GAME.crcr_not_reroll_cost = hyperspace.config.bundle_cost
                                                for k = 1, self.config.bundle_columns do
                                                    if CrissCross.KEYS.Debug.prints then print("creating card for bundle "..i.." in row "..j.." number "..k) end
                                                    G["shop_bundles_"..i.."_"..j]:emplace(CrissCross.KEYS.create_card_for_shop(G["shop_bundles_"..i.."_"..j], {{type = "Planet", val = 1}}, self.key, nil, nil, true))
                                                end
                                            end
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
function G.UIDEF.crisscross_hyperspace()
    local hyperspace = CrissCross.KEYS.Shops.crisscrossshop_crcr_hyperspace
    for i = 1, hyperspace.config.bundle_slots do 
        for j = 1, hyperspace.config.bundle_rows do
            G["shop_bundles_"..i.."_"..j] = CardArea(
                G.hand.T.x+0,
                G.hand.T.y+G.ROOM.T.y + 9,
                2*G.CARD_W,
                1.05*G.CARD_H, 
                {card_limit = hyperspace.config.bundle_columns, type = 'shop', highlight_limit = 0, negative_info = true}
            )
            G["shop_bundles_"..i.."_"..j].cards = G["shop_bundles_"..i.."_"..j].cards or {}
        end
    end
    --[[local bundles = {}
    for i = 1, hyperspace.config.bundle_slots do
        bundles[i] = {n=G.UIT.C, config={align = "cm", padding = 0.01, r=0.2, colour = G.C.CLEAR, emboss = 0.05, maxw = 2.4}, nodes={}}
        for j = 1, hyperspace.config.bundle_rows do
            bundles[i].nodes[j] = {n=G.UIT.O, config={object = G["shop_bundles_"..i.."_"..j], maxw = 2.4}}
        end
    end]]--
    return CrissCross.KEYS.shop_shell(
        {{n=G.UIT.C, config={align = "tm", padding = 0.01}, nodes={
            {n=G.UIT.R, config={align = "cm", padding = 0.01}, nodes={
                {n=G.UIT.C, config={align = "cm", padding = 0.01, colour = G.C.GREY, r = 0.2}, nodes={
                    {n=G.UIT.R, config={align = "cm", padding = 0.1, r=0.2, colour = G.C.CLEAR, emboss = 0.05}, nodes={
                        {n=G.UIT.O, config={object = G.shop_bundles_1_1}},
                    }},
                    {n=G.UIT.R, config={align = "cm", padding = 0.1, r=0.2, colour = G.C.CLEAR, emboss = 0.05}, nodes={
                        {n=G.UIT.O, config={object = G.shop_bundles_1_2}},
                    }},
                    {n=G.UIT.R, config={align = "cm", padding = 0.1}, nodes={
                        {n=G.UIT.C,config={align = "cm", minw = 2.8, minh = 1.5, r=0.15,colour = G.C.RED, button = 'crcr_purchase_bundle_1', func = "crcr_can_purchase_bundle_1", hover = true,shadow = true}, nodes = {
                            {n=G.UIT.R, config={align = "cm", padding = 0.01}, nodes={
                                {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
                                    {n=G.UIT.R, config={align = "cm", maxw = 2}, nodes={
                                            {n=G.UIT.T, config={text = localize('k_crcr_buy_and_use_all'), scale = 0.4, colour = G.C.WHITE, shadow = true}}
                                    }},
                                    {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                                      {n=G.UIT.T, config={text = localize('$'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                                      {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_not_reroll_cost', scale = 0.75, colour = G.C.WHITE, shadow = true}},
                                    }}
                                }}
                            }},
                        }},
                    }},
                }},
                {n=G.UIT.C, config={align = "cm", padding = 0.1}},
                {n=G.UIT.C, config={align = "cm", padding = 0.01, colour = G.C.GREY, r = 0.2}, nodes={
                    {n=G.UIT.R, config={align = "cm", padding = 0.1, r=0.2, colour = G.C.CLEAR, emboss = 0.05}, nodes={
                        {n=G.UIT.O, config={object = G.shop_bundles_2_1}},
                    }},
                    {n=G.UIT.R, config={align = "cm", padding = 0.1, r=0.2, colour = G.C.CLEAR, emboss = 0.05}, nodes={
                        {n=G.UIT.O, config={object = G.shop_bundles_2_2}},
                    }},
                    {n=G.UIT.R, config={align = "cm", padding = 0.1}, nodes={
                        {n=G.UIT.C,config={align = "cm", minw = 2.8, minh = 1.5, r=0.15,colour = G.C.RED, button = 'crcr_purchase_bundle_2', func = "crcr_can_purchase_bundle_2", hover = true,shadow = true}, nodes = {
                            {n=G.UIT.R, config={align = "cm", padding = 0.01}, nodes={
                                {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
                                    {n=G.UIT.R, config={align = "cm", maxw = 2}, nodes={
                                            {n=G.UIT.T, config={text = localize('k_crcr_buy_and_use_all'), scale = 0.4, colour = G.C.WHITE, shadow = true}}
                                    }},
                                    {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                                      {n=G.UIT.T, config={text = localize('$'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                                      {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_not_reroll_cost', scale = 0.75, colour = G.C.WHITE, shadow = true}},
                                    }}
                                }}
                            }},
                        }},
                    }},
                }},
            }}
        }},
        {n=G.UIT.C, config={align = "cm", padding = 0.01}, nodes={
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
                    {n=G.UIT.R, config={align = "cm", minw = 2.8, minh = 1.6, r=0.15,colour = G.C.GREEN, button = 'crcr_reroll_hyperspace', func = 'crcr_can_reroll_hyperspace', hover = true,shadow = true}, nodes = {
                      {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
                        {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                          {n=G.UIT.T, config={text = localize('k_reroll'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
                        }},
                        {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                          {n=G.UIT.T, config={text = localize('$'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                          {n=G.UIT.T, config={ref_table = G.GAME.current_round, ref_value = 'reroll_cost', scale = 0.75, colour = G.C.WHITE, shadow = true}},
                        }}
                      }}
                    }}
                }}
            }},
        }}
    }, "crcr_ShopSigns", 'crcr_gateway_hyperspace', 1)
end

  G.FUNCS.crcr_toggle_hyperspace = function(e)
    G.FUNCS.toggle_shop(e)
  end
  G.FUNCS.crcr_can_toggle_hyperspace = function(e)
    if G.crcr_keys_using_bundle then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C.RED
        e.config.button = 'crcr_toggle_hyperspace'
    end
  end
  G.FUNCS.crcr_reroll_hyperspace = function(e)
    local hyperspace = CrissCross.KEYS.Shops.crisscrossshop_crcr_hyperspace
    stop_use()
    G.CONTROLLER.locks.shop_reroll = true
    local reroll_cost = G.GAME.current_round.reroll_cost
    if G.GAME.current_round.reroll_cost > 0 then 
      inc_career_stat('c_shop_dollars_spent', G.GAME.current_round.reroll_cost)
      inc_career_stat('c_shop_rerolls', 1)
      ease_dollars(-G.GAME.current_round.reroll_cost)
    end
    G.E_MANAGER:add_event(Event({
        trigger = 'immediate',
        func = function()
          local final_free = G.GAME.current_round.free_rerolls > 0
          G.GAME.current_round.free_rerolls = math.max(G.GAME.current_round.free_rerolls - 1, 0)
          G.GAME.round_scores.times_rerolled.amt = G.GAME.round_scores.times_rerolled.amt + 1

          calculate_reroll_cost(final_free)
          for i = 1, hyperspace.config.bundle_slots do 
              for j = 1, hyperspace.config.bundle_rows do
                  for k = #G["shop_bundles_"..i.."_"..j].cards,1, -1 do
                    local c = G["shop_bundles_"..i.."_"..j]:remove_card(G["shop_bundles_"..i.."_"..j].cards[k])
                    c:remove()
                    c = nil
                  end
              end
          end

          --save_run()

          play_sound('coin2')
          play_sound('other1')
          
          for i = 1, hyperspace.config.bundle_slots do 
              for j = 1, hyperspace.config.bundle_rows do
                  local cardarea = G["shop_bundles_"..i.."_"..j]
                  for k = 1, hyperspace.config.bundle_columns - #cardarea.cards do
                    local new_shop_card = CrissCross.KEYS.create_card_for_shop(cardarea, {{type = "Planet", val = 1}}, hyperspace.key, nil, nil, true)
                    cardarea:emplace(new_shop_card)
                    new_shop_card:juice_up()
                  end
              end
          end
          return true
        end
      }))
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.3,
        func = function()
        G.E_MANAGER:add_event(Event({
          func = function()
            G.CONTROLLER.interrupt.focus = false
            G.CONTROLLER.locks.shop_reroll = false
            G.CONTROLLER:recall_cardarea_focus('shop_bundles_')
            SMODS.calculate_context({reroll_shop = true, cost = reroll_cost})
            return true
          end
        }))
        return true
      end
    }))
    G.E_MANAGER:add_event(Event({ func = function() save_run(); return true end}))
  end
  G.FUNCS.crcr_can_reroll_hyperspace = function(e)
    if (((G.GAME.dollars-G.GAME.bankrupt_at) - G.GAME.current_round.reroll_cost < 0) and G.GAME.current_round.reroll_cost ~= 0) or G.crcr_keys_using_bundle then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C.GREEN
        e.config.button = 'crcr_reroll_hyperspace'
    end
  end
for i = 1, 2 do
  local bundle = i
  G.FUNCS["crcr_can_purchase_bundle_"..bundle] = function(e)
    if (((G.GAME.dollars-G.GAME.bankrupt_at) - G.GAME.crcr_not_reroll_cost < 0) and G.GAME.crcr_not_reroll_cost ~= 0)
    or G.crcr_keys_using_bundle or (not next(G["shop_bundles_"..bundle.."_1"].cards)) or (not next(G["shop_bundles_"..bundle.."_1"].cards)) then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C.SECONDARY_SET.Planet
        e.config.button = 'crcr_purchase_bundle_'..bundle
    end
  end
  G.FUNCS["crcr_purchase_bundle_"..bundle] = function(e)
    if G.GAME.crcr_not_reroll_cost > 0 then 
      inc_career_stat('c_shop_dollars_spent', G.GAME.crcr_not_reroll_cost)
      ease_dollars(-G.GAME.crcr_not_reroll_cost)
    end
    G.E_MANAGER:add_event(Event({
        func = function()
            G.crcr_keys_using_bundle = true
            if G.shop and not G.crcr_keys_py_for_shop then
              G.crcr_keys_py_for_shop = G.shop.alignment.offset.y
              G.shop.alignment.offset.y = G.ROOM.T.y + 29
            end
            for j = 1, 2  do
                for k = 1, 2 do
                    G["shop_bundles_"..bundle.."_"..j].cards[k]:use_consumeable()
                    G["shop_bundles_"..bundle.."_"..j].cards[k]:start_dissolve()
                end
            end
            G.E_MANAGER:add_event(Event({func = function()
                G.crcr_keys_using_bundle = false
                return true
             end}))
            if G.shop and G.crcr_keys_py_for_shop then
              G.shop.alignment.offset.y = G.crcr_keys_py_for_shop
              G.crcr_keys_py_for_shop = nil
              if G.shop.alignment.offset.py then
                G.shop.alignment.offset.py = G.shop.alignment.offset.y
              end
            end
            G.STATE = G.STATES.KEYS_CUSTOM_SHOP
            return true
        end
    }))
  end
end