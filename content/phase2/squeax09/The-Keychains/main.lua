-- 2

for i=1, 7 do
    SMODS.Sound({
        key = "sqx_p1_radio_" .. i,
        path = "/squeax09/dinosaur" .. i .. ".ogg",
    })
end

for i=1, 3 do
    SMODS.Sound({
        key = "sqx_p1_radio_kill_" .. i,
        path = "/squeax09/dinosaur_fizzle" .. i .. ".ogg",
    })
end

SMODS.Atlas {
    key = "sqx_gateways",
    path = "phase2/squeax09/The-Keychains/sqx_gateways.png",
    px = 128,
    py = 128,
}

SMODS.Atlas {
    key = "sqx_keys",
    path = "phase2/squeax09/The-Keychains/sqx_keys.png",
    px = 71,
    py = 95
}

-- Keys/Gateways

-- largely based this off the astral plane one in terms of initial setup but ofc i Tinkered
CrissCross.KEYS.Shop{
    key = "sqx_exhibition_night",
    order = 69,
    autogen_gateway = {
        pos = {x = 0, y = 0},
        atlas = "sqx_gateways",
        autogen_key = {
            pos = {x = 0, y = 0},
            atlas = "sqx_keys",
            crcr_credits = {
                art = "squeax09",
                code = "squeax09",
            },
            loc_vars = function(self, info_queue, card)
                info_queue[#info_queue + 1] = {key = "crisscrossgateway_crcr_sqx_exhibition_night", set = "CrissCross_Gateways"}
                return {
                    key = self.key
                }
            end,
            autogen_consumable = {
                atlas = "sqx_keys",
                crcr_credits = {
                    art = "squeax09",
                    code = "squeax09",
                },
                loc_vars = function(self,info_queue,card)
                    info_queue[#info_queue + 1] = {key = "crisscrossgateway_crcr_sqx_exhibition_night", set = "CrissCross_Gateways"}
                    return {vars = {localize({type = "name_text", set = "CrissCross_Keys", key = card.ability.extra.key_key}),
                    localize({type = "name_text", set = "CrissCross_Gateways", key = card.ability.extra.gateway_key})}, key = "c_crcr_keys_key_consumable_generic_alt"}
                end
            }
        }
    },
    config = {bonus_choice_cost = 10, slots = 3, sqx_exhibition_limited_choices = true},
    update = function(self, dt)
        if not G.STATE_COMPLETE then
            stop_use()
            ease_background_colour_blind(G.STATES.SHOP)
            local shop_exists = not not G.shop
            G.shop = G.shop or UIBox {
              definition = G.UIDEF.crisscross_sqx_exhibition_night(),
              config = { align = 'tmi', offset = { x = 0, y = G.ROOM.T.y + 11.5 }, major = G.hand, bond = 'Weak' }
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
                                        if G["load_shop_crisscross_exhibition_night_area_"..i] then
                                            nosave_shop = true
                                            G["shop_crisscross_exhibition_night_area_"..i]:load(G["load_shop_crisscross_exhibition_night_area_"..i])
                                            for k, v in ipairs(G["shop_crisscross_exhibition_night_area_"..i].cards) do
                                                CrissCross.KEYS.create_shop_card_ui(v, true, "sqx_exhibition")
                                                if v.ability.consumeable then v:start_materialize() end
                                                for _kk, vvv in ipairs(G.GAME.tags) do
                                                    if vvv:apply_to_run({type = 'store_joker_modify', card = v}) then break end
                                                end
                                            end
                                            G["load_shop_crisscross_exhibition_night_area_"..i] = nil
                                        else
                                            for j = 1, self.config.slots do
                                                local cardy = CrissCross.KEYS.create_card_for_shop(G["shop_crisscross_exhibition_night_area_"..i], {{type = "Joker", val = 1, }}, self.key, true, "sqx_exhibition")
                                                if pseudorandom("spookey") < 69 / 100 then
                                                    cardy.ability.perishable = true
                                                    cardy.ability.perish_tally = pseudorandom("play sugary spire", 4, 6)
                                                end
                                                G["shop_crisscross_exhibition_night_area_"..i]:emplace(cardy)
                                            end
                                        end
                                    end
                                end
                                if not nosave_shop then SMODS.calculate_context({starting_shop = true}) end
                                if not nosave_shop then
                                    G.E_MANAGER:add_event(Event({
                                        func = function()
                                            G.E_MANAGER:add_event(Event({
                                                func = function()
                                                    G.GAME.crcr_sqx_exhibition_shop_choices = G.GAME.current_round.hands_left + G.GAME.current_round.discards_left
                                                    local crcr_sqx_inject_mix = false
                                                    G.GAME.current_round.hands_left = 0
                                                    G.GAME.current_round.discards_left = 0
                                                    G.HUD:get_UIE_by_ID('hand_UI_count'):juice_up()
                                                    G.HUD:get_UIE_by_ID('discard_UI_count'):juice_up()
                                                    
                                                    G.E_MANAGER:add_event(Event({
                                                        trigger = "immediate",
                                                        func = function()
                                                            play_sound("crcr_sqx_p2editor_blip_1")
                                                            ease_colour(G.C.DYN_UI.MAIN, mix_colours(G.C.SQX_INJECT_ORANGE, G.C.DYN_UI.MAIN, 1))
                                                            ease_background_colour{new_colour = mix_colours(G.C.SQX_INJECT_ORANGE, G.C.DYN_UI.MAIN, 1), special_colour = darken(mix_colours(G.C.SQX_INJECT_ORANGE, G.C.DYN_UI.MAIN, 1), 0.2), contrast = 1.5}

                                                        
                                                            if not crcr_sqx_inject_mix then
                                                                crcr_sqx_inject_mix = true
                                                                G.E_MANAGER:add_event(Event({
                                                                    trigger = "after",
                                                                    blockable = false,
                                                                    blocking = false,
                                                                    delay = 5.9,
                                                                    func = function()
                                                                        ease_colour(G.C.DYN_UI.MAIN, mix_colours(G.C.RED, G.C.BLACK, 0.9))
                                                                        ease_background_colour{new_colour = G.C.BLIND['Small'], contrast = 1}
                                                                        crcr_sqx_inject_mix = false
                                                                        return true
                                                                    end,
                                                                }))
                                                            end
                                                            return true
                                                        end,
                                                    }))
                                                    return true
                                                end
                                            }))
                                            save_run();
                                            return true
                                        end
                                    }))
                                end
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

function G.UIDEF.crisscross_sqx_exhibition_night()
    G.GAME.crcr_not_reroll_cost = CrissCross.KEYS.Shops.crisscrossshop_crcr_sqx_exhibition_night.config.bonus_choice_cost
    G.shop_crisscross_exhibition_night_area_1 = CardArea(
        G.hand.T.x+0,
        G.hand.T.y+G.ROOM.T.y + 9,
        4.57*G.CARD_W,
        1.05*G.CARD_H, 
        {card_limit = CrissCross.KEYS.Shops.crisscrossshop_crcr_sqx_exhibition_night.config.slots, type = 'shop', highlight_limit = 1, negative_info = true}
    )
    G.shop_crisscross_exhibition_night_area_2 = CardArea(
        G.hand.T.x+0,
        G.hand.T.y+G.ROOM.T.y + 9,
        4.57*G.CARD_W,
        1.05*G.CARD_H, 
        {card_limit = CrissCross.KEYS.Shops.crisscrossshop_crcr_sqx_exhibition_night.config.slots, type = 'shop', highlight_limit = 1, negative_info = true}
    )
    return CrissCross.KEYS.shop_shell({
        {n=G.UIT.R, config={align = "tm", padding = 0.01}, nodes={
            {n=G.UIT.R, config={align = "cm", padding = 0.01, r=0.2, colour = G.C.CLEAR, emboss = 0.05, minw = 8.2}, nodes={
                {n=G.UIT.O, config={object = G.shop_crisscross_exhibition_night_area_1}},
            }},
            {n=G.UIT.R, config={align = "cm", padding = 0.01, r=0.2, colour = G.C.CLEAR, emboss = 0.05, minw = 8.2}, nodes={
                {n=G.UIT.O, config={object = G.shop_crisscross_exhibition_night_area_2}},
            }},
        }},
        {n=G.UIT.R, config={align = "cm"}, nodes={
            {n=G.UIT.C, config={align = "cm", padding = 0.1}, nodes={
                {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}}, nodes={
                    {n=G.UIT.C, config={align = "cm", maxw = 2.4, padding = 0.2}, nodes={
                      {n=G.UIT.T, config={text = localize('k_crcr_remaining'), scale = 0.6, colour = G.C.WHITE, shadow = true}},
                    }},
                    {n=G.UIT.C, config={align = "cm", maxw = 2.4, minw = 1}, nodes={
                      {n=G.UIT.T, config={text = localize('k_crcr_choices'), scale = 0.6, colour = G.C.WHITE, shadow = true}},
                      {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_sqx_exhibition_shop_choices', scale = 0.6, colour = G.C.FILTER, shadow = true}},
                    }}
                }},
            }},
            {n=G.UIT.C, config={align = "cm", padding = 0.15}, nodes={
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
            {n=G.UIT.C, config={align = "cm", padding = 0.1}, nodes={
                {n=G.UIT.C, config={align = "cm", padding = 0.1}, nodes={
                    {n=G.UIT.R, config={align = "cm", minw = 2.8, minh = 1.6, r=0.15,colour = G.C.PURPLE, button = 'crcr_can_reroll_exhibition', func = 'crcr_can_reroll_exhibition', hover = true,shadow = true}, nodes = {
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
        }},
    },
    nil,
    "ph_keys_shop_crisscrossshop_crcr_sqx_exhibition_night"
    )
end
G.FUNCS.crcr_can_reroll_exhibition = function(e)
    if ((G.GAME.dollars-G.GAME.bankrupt_at) - G.GAME.current_round.reroll_cost < 0) and G.GAME.current_round.reroll_cost ~= 0 then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C.PURPLE
        e.config.button = 'crcr_reroll_exhibition'
    end
end
G.FUNCS.crcr_reroll_exhibition = function(e) 
    stop_use()
    G.CONTROLLER.locks.shop_reroll = true
    if G.CONTROLLER:save_cardarea_focus('shop_crisscross_exhibition_night_area_1') then G.CONTROLLER.interrupt.focus = true end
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
            for i = #G.shop_crisscross_exhibition_night_area_1.cards,1, -1 do
                local c = G.shop_crisscross_exhibition_night_area_1:remove_card(G.shop_crisscross_exhibition_night_area_1.cards[i])
                c:remove()
                c = nil
            end
            for i = #G.shop_crisscross_exhibition_night_area_2.cards,1, -1 do
                local c = G.shop_crisscross_exhibition_night_area_2:remove_card(G.shop_crisscross_exhibition_night_area_2.cards[i])
                c:remove()
                c = nil
            end

            --save_run()

            play_sound('coin2')
            play_sound('other1')
            
            for i = 1, CrissCross.KEYS.Shops.crisscrossshop_crcr_sqx_exhibition_night.config.slots - #G.shop_crisscross_exhibition_night_area_1.cards do
                local new_shop_card = CrissCross.KEYS.create_card_for_shop(G.shop_crisscross_exhibition_night_area_1, {{type = "Joker", val = 1}}, "crisscrossshop_crcr_sqx_exhibition_night", true, "sqx_exhibition")
                if pseudorandom("spookey") < 69 / 100 then
                    new_shop_card.ability.perishable = true
                    new_shop_card.ability.perish_tally = pseudorandom("play sugary spire", 4, 6)
                end
                G.shop_crisscross_exhibition_night_area_1:emplace(new_shop_card)
                new_shop_card:juice_up()
            end
            for i = 1, CrissCross.KEYS.Shops.crisscrossshop_crcr_sqx_exhibition_night.config.slots - #G.shop_crisscross_exhibition_night_area_2.cards do
                local new_shop_card = CrissCross.KEYS.create_card_for_shop(G.shop_crisscross_exhibition_night_area_2, {{type = "Joker", val = 1}}, "crisscrossshop_crcr_sqx_exhibition_night", true, "sqx_exhibition")
                if pseudorandom("spookey") < 69 / 100 then
                    new_shop_card.ability.perishable = true
                    new_shop_card.ability.perish_tally = pseudorandom("play sugary spire", 4, 6)
                end
                G.shop_crisscross_exhibition_night_area_2:emplace(new_shop_card)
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
                G.CONTROLLER:recall_cardarea_focus('shop_crisscross_exhibition_night_area_1')
                SMODS.calculate_context({reroll_shop = true, cost = reroll_cost})
                return true
                end
            }))
            return true
        end
    }))
    G.E_MANAGER:add_event(Event({ func = function() save_run(); return true end}))
end





-- Keys/Gateways + Potions
SMODS.Joker {
    key = "sqx_radio",
    atlas = "sqx_p2_jokers",
    pos = { x = 0, y = 0 },
    cost = 7,
    rarity = 2,
    config = {
        extra = { gateway = "None" },
    },
    mechanics = { "keys", "wdg_status" },
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    loc_vars = function(self, q, card)
        if G.jokers then
            if card.ability.extra.gateway == "None" then 
                card.ability.extra.gateway = pseudorandom_element(CrissCross.KEYS.Gateways, pseudoseed("doug ratmann")).key
            end
            return {
                vars = { localize{ type = "name_text", set = "CrissCross_Gateways", key = CrissCross.KEYS.Gateways[card.ability.extra.gateway].key } },
            }
        else
            return {
                vars = { "None" },
            }
        end
	end,
	calculate = function(self, card, context)
        if context.joker_type_destroyed and context.card == card and not G.GAME.sqx_radio_flag then
            play_sound('crcr_sqx_p1_radio_kill_' .. pseudorandom("Doug Rattmann", 1, 3))
        end
        if G.STATE == G.STATES.KEYS_CUSTOM_SHOP and G.GAME.crisscross_current_shop == CrissCross.KEYS.Shops[CrissCross.KEYS.Gateways[card.ability.extra.gateway].shop].key and not G.GAME.sqx_radio_flag then
            G.GAME.sqx_radio_flag = true
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    play_sound('crcr_sqx_p1_radio_' .. pseudorandom("Doug Rattmann", 1, 7))
                    card.children.center:set_sprite_pos({x = 1, y = 0})
                    card:juice_up()
                    return true
                end
            }))
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 4,
                func = function()
                    SMODS.destroy_cards(card)
                    for i=1, 3 do
                        SMODS.add_card({set = 'crcr_wdg_Potion', key = 'c_crcr_wdg_potion_mundane', edition = 'e_negative'})
                    end
                    return true
                end
            }))
        end
    end,
    in_pool = function(self, args)
        return not G.GAME.sqx_radio_flag
    end
}