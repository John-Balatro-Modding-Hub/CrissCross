G.crcr_drawing_cards = false
SMODS.Atlas{
    atlas_table = "ANIMATION_ATLAS",
    px = 128,
    py = 128,
    key = "tarot_reading",
    path = "phase1/The-Keychains/tarot_reading.png",
    sprite_args = {
        start_pos = {x = 0, y = 0},
        frames = 20
    }
}
CrissCross.KEYS.Shop{
    key = "tarot_reading",
    order = 1,
    autogen_gateway = {
        atlas = "tarot_reading",
        autogen_key = {
            pos = {x = 1, y = 0},
	        crcr_credits = {
	        	art = "AbelSketch",
	        	code = "UnusedParadox",
                team = "The Keychains",
	        },
        }
    },
    config = {reshuffle_cost = 3, new_reading_cost = 5, slots = 3},
    update = function(self, dt)
        if not G.STATE_COMPLETE then
            stop_use()
            ease_background_colour_blind(G.STATES.SHOP)
            local shop_exists = not not G.shop
            G.shop = G.shop or UIBox {
              definition = G.UIDEF.crisscross_tarot_reading(),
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
                                    if G.load_shop_crisscross_tarot_reading_area then
                                        nosave_shop = true
                                        G.shop_crisscross_tarot_reading_area:load(G.load_shop_crisscross_tarot_reading_area)
                                        for k, v in ipairs(G.shop_crisscross_tarot_reading_area.cards) do
                                            CrissCross.KEYS.create_shop_card_ui(v, true)
                                            if v.ability.consumeable then v:start_materialize() end
                                            for _kk, vvv in ipairs(G.GAME.tags) do
                                                if vvv:apply_to_run({type = 'store_joker_modify', card = v}) then break end
                                            end
                                        end
                                        G.load_shop_crisscross_tarot_reading_area = nil
                                    else
                                        G.GAME.crcr_not_reroll_cost = CrissCross.KEYS.Shops.crisscrossshop_crcr_tarot_reading.config.new_reading_cost
                                        G.GAME.crcr_not_reroll_cost_b = CrissCross.KEYS.Shops.crisscrossshop_crcr_tarot_reading.config.reshuffle_cost
                                        for i = 1, CrissCross.KEYS.Shops.crisscrossshop_crcr_tarot_reading.config.slots do
                                            G.shop_crisscross_tarot_reading_area:emplace(CrissCross.KEYS.create_card_for_shop(G.shop_crisscross_tarot_reading_area, {{type = "Tarot", val = 1}}, self.key, true))
                                        end
                                    end
                                end
                                if not nosave_shop then SMODS.calculate_context({starting_shop = true}); CrissCross.KEYS.draw_new_hand() end
                                if nosave_shop then CrissCross.KEYS.redraw_hand() end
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
function G.UIDEF.crisscross_tarot_reading()
    G.shop_crisscross_tarot_reading_area = CardArea(
        G.hand.T.x+0,
        G.hand.T.y+G.ROOM.T.y + 9,
        3.57*G.CARD_W,
        1.05*G.CARD_H, 
        {card_limit = 3, type = 'shop', highlight_limit = 1, negative_info = true}
    )
    return CrissCross.KEYS.shop_shell(
        {{n=G.UIT.C, config={align = "tm", padding = 0.01}, nodes={
            {n=G.UIT.R, config={align = "cm", padding = 0.01, r=0.2, colour = G.C.CLEAR, emboss = 0.05, minw = 8.2}, nodes={
                {n=G.UIT.O, config={object = G.shop_crisscross_tarot_reading_area}},
            }},
            {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
                {n=G.UIT.C, config={align = "cm", padding = 0.1}, nodes={
                    {n=G.UIT.R,config={id = 'next_round_button', align = "cm", minw = 2.8, minh = 1.5, r=0.15,colour = G.C.RED, one_press = true, button = 'crcr_toggle_tarot_reading', func = 'crcr_can_leave_tarot_reading', hover = true,shadow = true}, nodes = {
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
                {n=G.UIT.C, config={align = "cm", padding = 0.05}, nodes={
                    {n=G.UIT.R, config={align = "cm", minw = 2.8, minh = 1.5, r=0.15,colour = G.C.SECONDARY_SET.TAROT, button = 'crcr_new_reading', func = 'crcr_can_reroll_tarot_reading', hover = true,shadow = true}, nodes = {
                      {n=G.UIT.R, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}}, nodes={
                        {n=G.UIT.R, config={align = "cm", maxw = 2}, nodes={
                          {n=G.UIT.T, config={text = localize('k_crcr_new_reading'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
                        }},
                        {n=G.UIT.R, config={align = "cm", maxw = 2}, nodes={
                          {n=G.UIT.T, config={text = localize('$'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                          {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_not_reroll_cost', --[[used so Reroll Surplus and Reroll Glut doesn't work]] scale = 0.75, colour = G.C.WHITE, shadow = true}},
                        }}
                      }}
                    }},
                }},
                {n=G.UIT.C, config={align = "cm", padding = 0.05}, nodes={
                    {n=G.UIT.R, config={align = "cm", minw = 2.8, minh = 1.5, r=0.15,colour = G.C.BLUE, button = 'crcr_reshuffle', func = 'crcr_can_reshuffle', hover = true,shadow = true}, nodes = {
                      {n=G.UIT.R, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}}, nodes={
                        {n=G.UIT.R, config={align = "cm", maxw = 2}, nodes={
                          {n=G.UIT.T, config={text = localize('k_crcr_reshuffle'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
                        }},
                        {n=G.UIT.R, config={align = "cm", maxw = 2}, nodes={
                          {n=G.UIT.T, config={text = localize('$'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                          {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_not_reroll_cost_b', --[[used so Reroll Surplus and Reroll Glut doesn't work]] scale = 0.75, colour = G.C.WHITE, shadow = true}},
                        }}
                      }}
                    }},
                }},
            }},
        }}}, "crcr_ShopSigns", 'crcr_gateway_tarot_reading', 0)
end
G.FUNCS.crcr_can_reroll_tarot_reading = function(e)
  if ((G.GAME.dollars-G.GAME.bankrupt_at) - G.GAME.crcr_not_reroll_cost < 0) or G.crcr_drawing_cards then
      e.config.colour = G.C.UI.BACKGROUND_INACTIVE
      e.config.button = nil
  else
      e.config.colour = G.C.SECONDARY_SET.Tarot
      e.config.button = 'crcr_new_reading'
  end
end
G.FUNCS.crcr_new_reading = function(e)
    stop_use()
    G.CONTROLLER.locks.shop_reroll = true
    if G.GAME.crcr_not_reroll_cost > 0 then 
      inc_career_stat('c_shop_dollars_spent', G.GAME.crcr_not_reroll_cost)
      ease_dollars(-G.GAME.crcr_not_reroll_cost)
    end
    G.GAME.crcr_not_reroll_cost = G.GAME.crcr_not_reroll_cost + 1
    G.E_MANAGER:add_event(Event({
        trigger = 'immediate',
        func = function()

          for i = #G.shop_crisscross_tarot_reading_area.cards,1, -1 do
            local c = G.shop_crisscross_tarot_reading_area:remove_card(G.shop_crisscross_tarot_reading_area.cards[i])
            c:remove()
            c = nil
          end

          --save_run()

          play_sound('coin2')
          play_sound('other1')
          
          for i = 1, CrissCross.KEYS.Shops.crisscrossshop_crcr_tarot_reading.config.slots - #G.shop_crisscross_tarot_reading_area.cards do
            local new_shop_card = CrissCross.KEYS.create_card_for_shop(G.shop_crisscross_tarot_reading_area, {{type = "Tarot", val = 1}}, "crisscrossshop_crcr_tarot_reading", true)
            G.shop_crisscross_tarot_reading_area:emplace(new_shop_card)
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
            G.CONTROLLER:recall_cardarea_focus('shop_crisscross_tarot_reading_area')
            return true
          end
        }))
        return true
      end
    }))
    G.E_MANAGER:add_event(Event({ func = function() save_run(); return true end}))
end
G.FUNCS.crcr_can_reshuffle = function(e)
  if ((G.GAME.dollars-G.GAME.bankrupt_at) - G.GAME.crcr_not_reroll_cost_b < 0) or G.crcr_drawing_cards then
      e.config.colour = G.C.UI.BACKGROUND_INACTIVE
      e.config.button = nil
  else
      e.config.colour = G.C.BLUE
      e.config.button = 'crcr_reshuffle'
  end
end
G.FUNCS.crcr_reshuffle = function(e)
    if G.GAME.crcr_not_reroll_cost_b > 0 then 
      inc_career_stat('c_shop_dollars_spent', G.GAME.crcr_not_reroll_cost_b)
      ease_dollars(-G.GAME.crcr_not_reroll_cost_b)
    end
    CrissCross.KEYS.draw_new_hand()
end
CrissCross.KEYS.draw_new_hand = function()
    G.crcr_drawing_cards = true
	G.FUNCS.draw_from_hand_to_discard()
	G.FUNCS.draw_from_discard_to_deck()
	G.E_MANAGER:add_event(Event({
		trigger = "immediate",
		func = function()
			G.deck:shuffle("crcr_draw_new_hand")
			G.deck:hard_set_T()
			G.E_MANAGER:add_event(Event({
                trigger = 'immediate',
                func = function()
                    G.FUNCS.draw_from_deck_to_hand()
                    return true
                end
            }))
			return true
		end,
	}))
end
G.FUNCS.crcr_can_leave_tarot_reading = function(e)
  if G.crcr_drawing_cards then
      e.config.colour = G.C.UI.BACKGROUND_INACTIVE
      e.config.button = nil
  else
      e.config.colour = G.C.RED
      e.config.button = 'crcr_toggle_tarot_reading'
  end
end
G.FUNCS.crcr_toggle_tarot_reading = function(e)
    for i, v in ipairs(G.hand.cards) do
        v.ability.crcr_should_be_drawn = true
    end
	G.FUNCS.draw_from_hand_to_discard()
	G.FUNCS.draw_from_discard_to_deck()
	G.E_MANAGER:add_event(Event({
		trigger = "immediate",
		func = function()
			G.deck:shuffle("crcr_leaving_tarot_reading")
			G.deck:hard_set_T()
			return true
		end,
	}))
    G.FUNCS.toggle_shop_from_gateway(e)
end

CrissCross.KEYS.redraw_hand = function()
    local cards_to_draw = {}
    for i, v in ipairs(G.deck.cards) do
        if v.ability.crcr_should_be_drawn then cards_to_draw[#cards_to_draw+1] = v; v.ability.crcr_should_be_drawn = false end
    end
    for i=1, #cards_to_draw do
        draw_card(G.deck,G.hand, i*100/#cards_to_draw,'up', true, cards_to_draw[i])
    end
end