SMODS.Atlas{
    atlas_table = "ANIMATION_ATLAS",
    px = 128,
    py = 128,
    key = "workshop",
    path = "phase2/The-Keychains/workshop.png",
    sprite_args = {
        start_pos = {x = 0, y = 0},
        frames = 8
    }
}
CrissCross.KEYS.Shop{
    key = "workshop",
    order = 4739,
    autogen_gateway = {
        atlas = "workshop",
        autogen_key = {
            pos = {x = 2, y = 1},
	        crcr_credits = {
	        	art = "Incognito",
	        	code = "UnusedParadox",
                team = "The Keychains",
	        },
        }
    },
    config = {slots = 4, crank_all_price = 7},
    mechanics = {"keys", "contraptions"},
    update = function(self, dt)
        if not G.STATE_COMPLETE then
            stop_use()
            ease_background_colour_blind(G.STATES.SHOP)
            local shop_exists = not not G.shop
            G.shop = G.shop or UIBox {
              definition = G.UIDEF.crisscross_workshop(),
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
                                    for i = 1, 2 do 
                                        if G["load_shop_crisscross_workshop_area_"..i] then
                                            nosave_shop = true
                                            G["shop_crisscross_workshop_area_"..i]:load(G["load_shop_crisscross_workshop_area_"..i])
                                            for k, v in ipairs(G["shop_crisscross_workshop_area_"..i].cards) do
                                                CrissCross.KEYS.create_shop_card_ui(v)
                                                if v.ability.consumeable then v:start_materialize() end
                                                for _kk, vvv in ipairs(G.GAME.tags) do
                                                    if vvv:apply_to_run({type = 'store_joker_modify', card = v}) then break end
                                                end
                                            end
                                            G["load_shop_crisscross_workshop_area_"..i] = nil
                                        else
                                            if i == 1 then
                                                for j = 1, self.config.slots do
                                                    G.shop_crisscross_workshop_area_1:emplace(CrissCross.KEYS.create_card_for_shop_expanded({area = G.shop_crisscross_workshop_area_1,
                                                    rates = {{attributes = {"contraptions"}, val = 1, set = "Joker"}}, shop = self.key}))
                                                end
                                            else
                                                for j = 1, self.config.slots do
                                                    G.shop_crisscross_workshop_area_2:emplace(CrissCross.KEYS.create_card_for_shop_expanded({area = G.shop_crisscross_workshop_area_2,
                                                    rates = {{val = 1, set = "Wrench"}}, shop = self.key}))
                                                end
                                            end
                                        end
                                    end
                                end
                                if not nosave_shop then SMODS.calculate_context({starting_shop = true}); G.GAME.crcr_not_reroll_cost = self.config.crank_all_price end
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
function G.UIDEF.crisscross_workshop()
    local workshop = CrissCross.KEYS.Shops.crisscrossshop_crcr_workshop
    G.shop_crisscross_workshop_area_1 = CardArea(
        G.hand.T.x+0,
        G.hand.T.y+G.ROOM.T.y + 9,
        3.57*G.CARD_W,
        1.05*G.CARD_H, 
        {card_limit = workshop.config.slots, type = 'shop', highlight_limit = 1, negative_info = true}
    )
    G.shop_crisscross_workshop_area_2 = CardArea(
        G.hand.T.x+0,
        G.hand.T.y+G.ROOM.T.y + 9,
        3.57*G.CARD_W,
        1.05*G.CARD_H, 
        {card_limit = workshop.config.slots, type = 'shop', highlight_limit = 1, negative_info = true}
    )
    return CrissCross.KEYS.shop_shell(
        {{n=G.UIT.C, config={align = "tm", padding = 0.01}, nodes={
            {n=G.UIT.R, config={align = "cm", padding = 0.01, r=0.2, colour = G.C.CLEAR, emboss = 0.05, minw = 8.2}, nodes={
                {n=G.UIT.O, config={object = G.shop_crisscross_workshop_area_1}},
            }},
            {n=G.UIT.R, config={align = "cm", minh = 0.1, r=0.2, colour = G.C.CLEAR, emboss = 0.05, minw = 8.2}, nodes={}},
            {n=G.UIT.R, config={align = "cm", padding = 0.01, r=0.2, colour = G.C.CLEAR, emboss = 0.05, minw = 8.2}, nodes={
                {n=G.UIT.O, config={object = G.shop_crisscross_workshop_area_2}},
            }},
        }},
        {n=G.UIT.C, config={align = "cm", padding = 0.1}, nodes={
            {n=G.UIT.R, config={align = "cm", padding = 0.1}, nodes={
                {n=G.UIT.C,config={id = 'next_round_button', align = "cm", minw = 2.8, minh = 1.6, r=0.15,colour = G.C.RED, one_press = true, button = 'toggle_shop_from_gateway', hover = true,shadow = true}, nodes = {
                    {n=G.UIT.R, config={align = "cm", padding = 0.01}, nodes={
                        {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
                            {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                                {n=G.UIT.T, config={text = (#CrissCross.KEYS.calc_valid_gateways() > 1 and localize('b_selshops_1') or localize('b_next_round_1')), scale = 0.4, colour = G.C.WHITE, shadow = true}}
                            }},
                            {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                                {n=G.UIT.T, config={text = (#CrissCross.KEYS.calc_valid_gateways() > 1 and localize('b_selshops_2') or localize('b_next_round_2')), scale = 0.4, colour = G.C.WHITE, shadow = true}}
                            }}
                        }}
                    }},
                }},
            }},
            {n=G.UIT.R, config={align = "cm", padding = 0.1}, nodes={
                {n=G.UIT.C, config={align = "cm", padding = 0.1}, nodes={
                    {n=G.UIT.R, config={align = "cm", minw = 2.8, minh = 1.6, r=0.15,colour = G.C.SECONDARY_SET.Spectral, button = 'crcr_reroll_workshop', func = 'crcr_can_reroll_workshop', hover = true,shadow = true}, nodes = {
                      {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
                        {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                          {n=G.UIT.T, config={text = localize('k_crcr_reroll_wrenches'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
                        }},
                        {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                          {n=G.UIT.T, config={text = localize('$'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                          {n=G.UIT.T, config={ref_table = G.GAME.current_round, ref_value = 'reroll_cost', scale = 0.75, colour = G.C.WHITE, shadow = true}},
                        }}
                      }}
                    }}
                }}
            }},
            {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
                {n=G.UIT.C, config={align = "cm", minw = 2.8, minh = 1.6, r=0.15,colour = G.C.PURPLE, button = 'crcr_crank_all', func = 'crcr_can_crank_all', hover = true,shadow = true}, nodes = {
                  {n=G.UIT.R, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}}, nodes={
                    {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                      {n=G.UIT.T, config={text = localize('k_crcr_crank_all'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
                    }},
                    {n=G.UIT.R, config={align = "cm", maxw = 1.3, minw = 1}, nodes={
                      {n=G.UIT.T, config={text = localize('$'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                      {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_not_reroll_cost', scale = 0.75, colour = G.C.WHITE, shadow = true}},
                    }}
                  }}
                }},
            }},
        }}
    }, "crcr_ShopSigns", "crcr_workshop_flavor", 7)
end
  G.FUNCS.crcr_can_reroll_workshop = function(e)
    if ((G.GAME.dollars-G.GAME.bankrupt_at) - G.GAME.current_round.reroll_cost < 0) and G.GAME.current_round.reroll_cost ~= 0 then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C.GREEN
        e.config.button = 'crcr_reroll_workshop'
    end
  end

  G.FUNCS.crcr_reroll_workshop = function(e) 
    stop_use()
    G.CONTROLLER.locks.shop_reroll = true
    if G.CONTROLLER:save_cardarea_focus('shop_crisscross_workshop_area_2') then G.CONTROLLER.interrupt.focus = true end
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
          for i = #G.shop_crisscross_workshop_area_2.cards,1, -1 do
            local c = G.shop_crisscross_workshop_area_2:remove_card(G.shop_crisscross_workshop_area_2.cards[i])
            c:remove()
            c = nil
          end

          --save_run()

          play_sound('coin2')
          play_sound('other1')
          
          for i = 1, CrissCross.KEYS.Shops.crisscrossshop_crcr_workshop.config.slots - #G.shop_crisscross_workshop_area_2.cards do
            local new_shop_card = CrissCross.KEYS.create_card_for_shop_expanded({area = G.shop_crisscross_workshop_area_2, rates = {{val = 1, set = "Wrench"}}, shop = "crisscrossshop_crcr_workshop"})
            G.shop_crisscross_workshop_area_2:emplace(new_shop_card)
            new_shop_card:juice_up()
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
            G.CONTROLLER:recall_cardarea_focus('shop_crisscross_workshop_area_2')
            SMODS.calculate_context({reroll_shop = true, cost = reroll_cost})
            return true
          end
        }))
        return true
      end
    }))
    G.E_MANAGER:add_event(Event({ func = function() save_run(); return true end}))
  end
  G.FUNCS.crcr_can_crank_all = function(e)
    if ((G.GAME.dollars-G.GAME.bankrupt_at) - G.GAME.crcr_not_reroll_cost < 0) and G.GAME.crcr_not_reroll_cost ~= 0 then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C.FILTER
        e.config.button = 'crcr_crank_all'
    end
  end
  G.FUNCS.crcr_crank_all = function(e)
    if G.GAME.crcr_not_reroll_cost > 0 then 
      inc_career_stat('c_shop_dollars_spent', G.GAME.crcr_not_reroll_cost)
      ease_dollars(-G.GAME.crcr_not_reroll_cost)
    end
    G.GAME.crcr_not_reroll_cost = G.GAME.crcr_not_reroll_cost + 1
    for _, other_card in ipairs(G.jokers.cards) do
        CrissCross.Teams.Artrush.crank(other_card, {juice_up = function(input1, input2) end}, 1)
    end
  end