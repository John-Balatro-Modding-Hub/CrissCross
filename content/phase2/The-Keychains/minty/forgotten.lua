SMODS.Atlas{
    atlas_table = "ANIMATION_ATLAS",
    px = 214,
    py = 182,
    key = "forgotten",
    path = "phase2/The-Keychains/tree.png",
    sprite_args = {
        start_pos = {x = 0, y = 0},
        frames = 21,
        fps = 1,
        frame_duration = 0.12
    }
}
CrissCross.KEYS.Shop{
    key = "forgotten",
    update = function(self, dt)
        if not G.STATE_COMPLETE then
            stop_use()
		    ease_background_colour {
		    	new_colour = HEX("A00080"),
		    	special_colour = HEX("202040"),
		    	contrast = 5
		    }
            G.shop = G.shop or UIBox {
              definition = G.UIDEF.crisscross_forgotten(),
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
        G.GAME.crcr_forgotten_dialogue_timer = (G.GAME.crcr_forgotten_dialogue_timer or 0) + dt
        if ((G.GAME.crcr_forgotten_man_dialogue == 1) or (G.GAME.crcr_forgotten_man_dialogue == 2) or (G.GAME.crcr_forgotten_man_dialogue == 4) or (G.GAME.crcr_forgotten_man_dialogue == 5)) then
            if G.GAME.crcr_forgotten_dialogue_timer >= 4 then
                G.GAME.crcr_forgotten_man_dialogue = G.GAME.crcr_forgotten_man_dialogue + 1
                G.GAME.crcr_forgotten_man_dialogue_text = localize("crcr_forgotten_"..G.GAME.crcr_forgotten_man_dialogue)
                G.GAME.crcr_forgotten_dialogue_timer = 0
            end
        end
    end
}
SMODS.Sound {
	key = "music_man",
	path = "phase2/The-Keychains/man.ogg",
	pitch = 1,
    sync = false,
	select_music_track = function(self)
		if G.GAME and G.GAME.crisscross_current_shop == "crisscrossshop_crcr_forgotten" then
            return 1e308
        end
	end,
}
function G.UIDEF.crisscross_forgotten()
    local _size = 4.5
    local w = "crcr_forgotten" and _size or 71 / 95 * _size
    local sprite = SMODS.create_sprite(0, 0, w, _size, "crcr_forgotten", {x = 0, y = 0})
    G.GAME.crcr_forgotten_man_dialogue = 1
    G.GAME.crcr_forgotten_man_dialogue_text = localize("crcr_forgotten_"..G.GAME.crcr_forgotten_man_dialogue)
    return CrissCross.KEYS.shop_shell(
        {{n=G.UIT.C, config={align = "cm", padding = 0.01}, nodes={
            {n=G.UIT.R, config={align = "tm", padding = 0.01}, nodes={
                { n = G.UIT.O, config = { object = sprite, sprite = sprite } },
            }},
            {n=G.UIT.R, config ={align = "cm", padding = 0.1}, nodes = {
                {n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_forgotten_man_dialogue_text', scale = 0.75, colour = G.C.WHITE, shadow = true}},
            }},
            {n=G.UIT.R, config ={align = "cm", padding = 0.1, minw = 7.8}, nodes = {
                {n=G.UIT.C,config={align = "cm", minw = 2.1, minh = 1.2, r=0.15,colour = G.C.RED, button = "crcr_button_forgotten_yes", func = "crcr_update_forgotten_buttons", hover = true,shadow = true, id = "crcr_button_forgotten_yes"}, nodes = {
                    {n=G.UIT.R, config={align = "cm", padding = 0.01}, nodes={
                        {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
                            {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                                {n=G.UIT.T, config={text = localize('crcr_forgotten_yes'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                            }}
                        }}
                    }},
                }},
                {n=G.UIT.C,config={align = "cm", minw = 0.75}},
                {n=G.UIT.C,config={align = "cm", minw = 2.1, minh = 1.2, r=0.15,colour = G.C.RED, button = "toggle_shop_forgotten", func = "crcr_update_forgotten_button_exit", hover = true,shadow = true}, nodes = {
                    {n=G.UIT.R, config={align = "cm", padding = 0.01}, nodes={
                        {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
                            {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                                {n=G.UIT.T, config={text = localize('crcr_forgotten_exit'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                            }}
                        }}
                    }},
                }},
                {n=G.UIT.C,config={align = "cm", minw = 0.75}},
                {n=G.UIT.C,config={align = "cm", minw = 2.1, minh = 1.2, r=0.15,colour = G.C.RED, button = "crcr_button_forgotten_no", func = "crcr_update_forgotten_buttons", hover = true,shadow = true, id = "crcr_button_forgotten_no"}, nodes = {
                    {n=G.UIT.R, config={align = "cm", padding = 0.01}, nodes={
                        {n=G.UIT.C, config={align = "cm", padding = 0.07, focus_args = {button = 'x', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
                            {n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
                                {n=G.UIT.T, config={text = localize('crcr_forgotten_no'), scale = 0.7, colour = G.C.WHITE, shadow = true}},
                            }}
                        }}
                    }},
                }},
            }},
        }},
    }, "crcr_ShopSigns", 'crcr_gateway_forgotten', 4)
end
function G.FUNCS.crcr_update_forgotten_buttons(e)
    if G.GAME.crcr_forgotten_man_dialogue == 3 then
        if (e.config.id ~= "crcr_button_forgotten_yes") or (G.consumeables.config.card_limit > #G.consumeables.cards) then
            e.states.visible = true
            e.config.button = e.config.id
            e.config.colour = G.C.RED
        else
            e.states.visible = true
            e.config.button = nil
            e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        end
    else
        e.states.visible = false
        e.config.button = nil
    end
end
function G.FUNCS.crcr_update_forgotten_button_exit(e)
    if G.GAME.crcr_forgotten_man_dialogue >= 4 then
        e.states.visible = true
        e.config.button = "toggle_shop_forgotten"
    else
        e.states.visible = false
        e.config.button = nil
    end
end
function G.FUNCS.crcr_button_forgotten_yes(e)
    G.GAME.crcr_forgotten_dialogue_timer = 0
    G.GAME.crcr_forgotten_man_dialogue = 4
    G.GAME.crcr_forgotten_man_dialogue_text = localize("crcr_forgotten_"..G.GAME.crcr_forgotten_man_dialogue)
    G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.4,
        func = function()
            if G.consumeables.config.card_limit > #G.consumeables.cards then
                SMODS.add_card({ key = "c_crcr_minty_egg_hat_card" })
            end
            return true
        end
    }))
end
function G.FUNCS.crcr_button_forgotten_no(e)
    G.GAME.crcr_forgotten_dialogue_timer = 0
    G.GAME.crcr_forgotten_man_dialogue = 5
end
function G.FUNCS.toggle_shop_forgotten(e)
    G.FUNCS.toggle_shop(e)
    G.STATE = G.STATES.KEYS_GATEWAY_SELECT
    G.GAME.crisscross_current_shop = nil
end
--yeah sure whatever gaster can go here
local modcalc = CrissCross.calculate or function(self, context) end
function CrissCross.calculate(self, context)
    if context.card_added then
        if context.card.config.center.key == "j_egg" or context.card.config.center.key == "c_crcr_minty_egg_hat_card" then
            G.GAME.crcr_keys_issue = true
        end
    end
    return modcalc(self, context)
end
for i = 2, 8, 2 do
    SMODS.Achievement{
        key = 'completewithoutissue_'..i,
        bypass_all_unlocked = true,
        hidden_name = true,
        hidden_text = false,
        unlock_condition = function(self, args)
            return args.type == 'ante_up' and args.ante == i+1 and not G.GAME.crcr_keys_issue
        end
    }
end