--- creates the ui for a status
--- @param card Card
--- @param key string
--- @param direction boolean `true` for right side of card, `false` for left
--- @param initial boolean `true` for outermost status
--- @return table ui ui nodes
function G.UIDEF.crcr_wdg_single_status (card, key, direction, initial, shrink, round_top, round_bottom)
	---@type CrissCross.WingGaster.StatusClass
	local center = G.P_CENTERS[key]
	local name = {}
	local desc = {}
	local vars = center.loc_vars and center:loc_vars({}, card) or {}
	localize{type = "name", set = "crcr_wdg_Status", key = vars.key or key, vars = vars.vars, nodes = name, fixed_scale = 0.75}
	localize{type = "descriptions", set = "crcr_wdg_Status", key = vars.key or key, vars = vars.vars, nodes = desc, fixed_scale = 0.75}
	local names = {}
	for _, nodes in ipairs(name) do
		names[#names + 1] = name_from_rows(nodes)
	end
	-- i see no need to implement main_end or main_start when element exists
	local nodes = {
		{n = G.UIT.C, config = {minw = shrink and 0.1 or 0.3}},
		{n = G.UIT.C, config = {align = "tm"}, nodes = {
			{n = G.UIT.R, config = {minh = 0.05}},
			{n = G.UIT.R, config = {align = "cm"}, nodes = {
				center.max_level > 1 and {n = G.UIT.C, config = {align = "cm"}, nodes = {
					{n = G.UIT.C, config = {align = "cm", maxh = 0.4, r = true, no_overflow = true, nofill = true, padding = 0.1, colour = G.C.WHITE}, nodes = {
						{n = G.UIT.O, config = {object = DynaText{
							string = {card.ability.crcr_wdg_statuses[key].amt .. ""},
							colours = {center.badge_colour},
							pop_in_rate = 4,
							bump = true,
							scale = 0.35,
							silent = true,
							shadow = true,
						}}},
						{n = G.UIT.O, config = {object = DynaText{
							string = {"/"},
							colours = {darken(center.badge_colour, 0.2)},
							pop_in_rate = 4,
							bump = true,
							scale = 0.35,
							silent = true,
							shadow = true,
						}}},
						{n = G.UIT.O, config = {object = DynaText{
							string = {center.max_level .. ""},
							colours = {darken(center.badge_colour, 0.2)},
							pop_in_rate = 4,
							bump = true,
							scale = 0.35,
							silent = true,
							shadow = true,
						}}}
					}}
				}} or nil,
				{n = G.UIT.C, config = {align = "cm"}, nodes = names}
			}},
			{n = G.UIT.R, config = {minh = 0.05}},
			desc_from_rows(desc),
			{n = G.UIT.R, config = {minh = 0.1}}
		}},
		{n = G.UIT.C, config = {minw = 0.1}},
	}
	if not direction then nodes[1], nodes[2], nodes[3], nodes[4] = nodes[4], nodes[3], nodes[2], nodes[1] end
	local out = {n = G.UIT.C, config = {
			r = true,
			["crcr_wdg_evil_" .. (direction and "right" or "left")] = not initial and true or nil,
			colour = center.badge_colour,
			emboss = 0.1,
			crcr_wdg_evil_emboss = true,
			outline = 1,
			outline_colour = darken(center.badge_colour, 0.2),
			shader = center.ui_shader,
		}, nodes = {
		{n = G.UIT.R, config = {align = direction and "tr" or "tl"}, nodes = nodes}
	}}
	if direction then
		out.config.crcr_wdg_no_corner_top_left = not round_top
		out.config.crcr_wdg_no_corner_bottom_left = not round_bottom
	else
		out.config.crcr_wdg_no_corner_top_right = not round_top
		out.config.crcr_wdg_no_corner_bottom_right = not round_bottom
	end
	return out
end

-- TODO: fix random padding on left side with 2 rows
function G.UIDEF.crcr_wdg_status_popup (card)
	local direction = card.VT.x < G.ROOM.T.w*0.4
	local out = {n = G.UIT.ROOT, config = {colour = G.C.CLEAR}, nodes = {
		{n = G.UIT.R, config = {crcr_wdg_backwards = direction, align = direction  and "tl" or "tr"}, nodes = {
		}}
	}}
	local index = 1
	local indexed_nodes = out.nodes[index].nodes
	local initial = true
	for i, key in ipairs(card.ability.crcr_wdg_statuses) do
		if #indexed_nodes >= 2 then
			index = index + 1
			initial = true
			out.nodes[index] = {n = G.UIT.R, config = {crcr_wdg_backwards = direction, align = direction  and "tl" or "tr"}, nodes = {
			}}
			indexed_nodes = out.nodes[index].nodes
		end
		local nodes = G.UIDEF.crcr_wdg_single_status(
			card,
			key,
			direction,
			initial,
			#indexed_nodes == 1 or (#indexed_nodes == 0 and i == #card.ability.crcr_wdg_statuses),
			(i == 1 and #card.ability.crcr_wdg_statuses == 1) or i == 2,
			i == #card.ability.crcr_wdg_statuses
		)
		if direction then
			table.insert(indexed_nodes, 1, nodes)
		else
			indexed_nodes[#indexed_nodes+1] = nodes
		end

		if initial then
			initial = false
		end
	end
	return out
end

local custom_collection_tabs_ref = CrissCross.custom_collection_tabs or function() return {} end
function CrissCross.custom_collection_tabs ()
	local ret = custom_collection_tabs_ref()
	local tally = 0
	for _, v in pairs(G.P_CENTER_POOLS.crcr_wdg_Status) do
		if not v.no_collection or type(v.no_collection) ~= "function" or not v:no_collection() then
			tally = tally + (v.discovered and 1 or 0)
		end
	end
	ret[#ret+1] = UIBox_button {
		button = "crcr_wdg_your_collection_statuses",
		label = { localize("b_crcr_wdg_statuses") },
		count = { tally = tally, of = #G.P_CENTER_POOLS.crcr_wdg_Status },
		minw = 5,
		id = "crcr_wdg_your_collection_statuses"
	}
	return ret
end

function G.FUNCS.crcr_wdg_your_collection_statuses (e)
 G.SETTINGS.paused = true
	G.FUNCS.overlay_menu{
		definition = CrissCross.WingGaster.create_UIBox_your_collection_statuses()
	}
end

function CrissCross.WingGaster.create_UIBox_your_collection_statuses()
	return SMODS.card_collection_UIBox(G.P_CENTER_POOLS.crcr_wdg_Status, {4,4}, {
		snap_back = true,
		h_mod = 1.03,
---@diagnostic disable-next-line: assign-type-mismatch
		infotip = localize('ml_crcr_wdg_status_explanation'),
		hide_single_page = true,
		collapse_single_page = true,
		modify_card = function(card, center)
			if center.discovered then card.wdg_status_collection = true; CrissCross.WingGaster.add_status{card = card, status = center.key, silent = true, force = true, no_juice = true} end
		end,
	})
end

function G.UIDEF.crcr_wdg_brewery_button()
	return {n=G.UIT.C, config = {align = "cm", padding= 0.03, colour = G.C.UI.TRANSPARENT_DARK, r=0.1}, nodes={
		{n=G.UIT.R, config = {align = "cm", padding= 0.05, colour = G.C.DARK_EDITION, r=0.1, emboss = 0.2, button = "crcr_wdg_open_brewery"}, nodes={
			{n=G.UIT.R, config={align = "cr", colour = G.C.DYN_UI.BOSS_DARK, r=0.1, padding = 0.12}, nodes={
				{n = G.UIT.T, config = {colour = G.C.DARK_EDITION, vert = true, scale = 0.6, text = localize("b_crcr_wdg_brewery")}}
			}}
		}}
	}}
end

function G.FUNCS.crcr_wdg_open_brewery(e)
	G.STATE = G.STATES.CRCR_WDG_BREW_STATION
	G.STATE_COMPLETE = false
end

function G.FUNCS.crcr_wdg_return_to_shop(e)
    if (G.GAME.crcr_enabled_mechanics or {})["keys"] then
       	G.STATE = CrissCross.KEYS.get_gateway_state()
    else
   	    G.STATE = G.STATES.SHOP
    end
	G.STATE_COMPLETE = false
	if G.shop then G.shop.alignment.offset.y = -5.3 end
	if G.crcr_wdg_brewery then G.crcr_wdg_brewery.alignment.offset.y = G.ROOM.T.y + 35 end
	if G.crcr_wdg_ingredients then
		G.GAME.crcr_wdg_ingredients_save = G.crcr_wdg_ingredients:save()
	end
end

function G.FUNCS.crcr_wdg_can_start_minigame(e)
	if G.consumeables.config.card_limit > G.consumeables.config.card_count and G.crcr_wdg_ingredients and #G.crcr_wdg_ingredients.cards > 0 then
		e.config.colour = G.C.RED
		e.config.button = 'crcr_wdg_start_minigame'
	else
		e.config.colour = G.C.UI.BACKGROUND_INACTIVE
		e.config.button = nil
	end
end

function G.FUNCS.crcr_wdg_start_minigame(e)
	G.STATE = G.STATES.CRCR_WDG_BREW_GAME
	G.STATE_COMPLETE = false
	G.GAME.crcr_wdg_output = CrissCross.WingGaster.determine_output(G.crcr_wdg_ingredients.cards)
	G.GAME.crcr_wdg_ingredients_save = nil
	if G.crcr_wdg_brewery then G.crcr_wdg_brewery.alignment.offset.y = G.ROOM.T.y + 35 end
end

function G.UIDEF.crcr_wdg_brewery()
	G.crcr_wdg_ingredients = CardArea(
		0, 0,
        2.4*G.CARD_W,
        1.1*G.CARD_H,
        {
            card_limit = G.GAME.crcr_wdg_cauldron_size,
            type = "title",
            -- values can be `title`, `title_2`, `joker`, `shop`, `deck`, `hand`, `consumeable`, `voucher`, `play`, `discard`
            highlight_limit = 1,
            --bg_colour = col,
            align_buttons = true,
        }
	)

	if G.GAME.crcr_wdg_ingredients_save then
		G.crcr_wdg_ingredients:load(G.GAME.crcr_wdg_ingredients_save)
	end

	local t = {n=G.UIT.ROOT, config = {align = 'cl', colour = G.C.CLEAR}, nodes={
            UIBox_dyn_container({
				{n=G.UIT.C, config={align = "cm", padding = 0.1, emboss = 0.05, r = 0.1, colour = G.C.DYN_UI.BOSS_MAIN}, nodes={
					{n=G.UIT.R, config={align = "cm", padding = 0.1, emboss = 0.05, r = 0.1}, nodes={
						{n=G.UIT.T, config={text = localize('b_crcr_wdg_ingredients'), scale = 0.8, colour = G.C.WHITE, shadow = true}}
					}},
					{n=G.UIT.R, config={align = "cm", padding = 0.1, emboss = 0.05, minh = 3.7, r = 0.1, colour = G.C.L_BLACK}, nodes={
						{n = G.UIT.R, nodes = {
							{n=G.UIT.O, config={object = G.crcr_wdg_ingredients}},
						}},
						{n = G.UIT.R, nodes = {
							{n = G.UIT.T, config = {text = localize("k_crcr_wdg_max_cap"), scale = 0.4, colour = G.C.WHITE}},
							{n = G.UIT.T, config = {ref_table = G.GAME, ref_value = "crcr_wdg_cauldron_size", scale = 0.4, colour = G.C.WHITE}},
						}}
					}},
					{n=G.UIT.R, config={align = "cm", padding = 0.1, emboss = 0.05, r = 0.1}, nodes={
						{n=G.UIT.R, config = {
							id = 'crcr_wdg_start_button', align = "cm", padding = 0.1, minw = 4.8, minh = 1.3, r=0.15, colour = G.C.RED, one_press = true,
							button = 'crcr_wdg_start_minigame', func = "crcr_wdg_can_start_minigame", hover = true, shadow = true},
						nodes = {
							{n=G.UIT.T, config={text = localize('b_crcr_wdg_brew'), scale = 0.5, colour = G.C.WHITE, shadow = true}}
                        }},

						{n=G.UIT.R, config = {align = "cm", padding = 0.1}, nodes = {
							{n=G.UIT.C, config = {
								id = 'crcr_wdg_back_button', align = "cm", padding = 0.1, minw = 2.6, minh = 1.3, r=0.15, colour = G.C.RED, one_press = true,
								button = 'crcr_wdg_return_to_shop', hover = true, shadow = true},
							nodes = {
								{n=G.UIT.T, config={text = localize('b_back'), scale = 0.4, colour = G.C.WHITE, shadow = true}}
							}},

							{n=G.UIT.C, config = {
								id = 'crcr_wdg_upgrade_button', align = "cm", padding = 0.1, minw = 2.6, minh = 1.3, r=0.15, colour = G.C.MONEY,
								func = "crcr_wdg_can_upgrade_button", button = 'crcr_wdg_upgrade_button', hover = true, shadow = true},
							nodes = {
								{n=G.UIT.R, config={align = "cm", padding = 0.1, focus_args = {button = 'x', orientation = 'cr'}, func = 'set_button_pip'}, nodes={
									{n=G.UIT.R, config={align = "cm", maxw = 1.3}, nodes={
										{n=G.UIT.T, config={text = localize('b_crcr_wdg_upgrade'), scale = 0.4, colour = G.C.WHITE, shadow = true}},
									}},
									{n=G.UIT.R, config={align = "cm", padding = 0.07, maxw = 1.3, minw = 1}, nodes={
										{n=G.UIT.T, config={text = localize('$'), scale = 0.45, colour = G.C.WHITE, shadow = true}},
										{n=G.UIT.T, config={ref_table = G.GAME, ref_value = 'crcr_wdg_upgrade_cost', scale = 0.5, colour = G.C.WHITE, shadow = true}},
									}}
								}}
							}},
						}}
					}},
				}},
				{n=G.UIT.C, config={align = "cm", padding = 0.1, emboss = 0.05, r = 0.1, minw = 5, colour = G.C.DYN_UI.BOSS_MAIN}, nodes={
					{n=G.UIT.O, config=
						{object = SMODS.create_sprite(
							0, 0,
							4, 4,
							"crcr_wdg_cauldron",
							{x = 0, y = 0}
						)}
					}
				}}
			})
		}
	}
	return t
end

function G.FUNCS.crcr_wdg_can_upgrade_button (e)
	if G.GAME.dollars - 10 > G.GAME.bankrupt_at then
		e.config.colour = G.C.MONEY
		e.config.button = 'crcr_wdg_upgrade_button'
	else
		e.config.colour = G.C.UI.BACKGROUND_INACTIVE
		e.config.button = nil
	end
end

function G.FUNCS.crcr_wdg_upgrade_button (e)
	ease_dollars(-G.GAME.crcr_wdg_upgrade_cost)
	G.GAME.crcr_wdg_cauldron_size = G.GAME.crcr_wdg_cauldron_size + 1
	G.crcr_wdg_ingredients.config.card_limit = G.crcr_wdg_ingredients.config.card_limit + 1
end

function G.UIDEF.crcr_wdg_spoon()
	return {n = G.UIT.ROOT, config = {colour = G.C.RED, minw = 0.5, minh = 0.5}}
end

SMODS.Atlas{
	key = "wdg_pointer_bar",
	path = "phase1/gasters-pirate-crew/pointer_bar.png",
	px = 110,
	py = 11
}

SMODS.Atlas{
	key = "wdg_progress_bar",
	path = "phase1/gasters-pirate-crew/progress_bar.png",
	px = 200,
	py = 5
}

SMODS.Atlas{
	key = "wdg_progress_bar_full",
	path = "phase1/gasters-pirate-crew/progress_bar_ful.png",
	px = 200,
	py = 5
}

SMODS.Shader{
	key = "wdg_green_zone",
	path = "gasters-pirate-crew/green.fs",
}
SMODS.Shader{
	key = "wdg_progress_bar",
	path = "gasters-pirate-crew/progress.fs",
	send_vars = function (sprite, card)
		return {
			progress = CrissCross.WingGaster.brew_game.progress,
			highlight = SMODS.Atlases.crcr_wdg_progress_bar_full.image
		}
	end
}

function G.UIDEF.crcr_wdg_brewery_game()
	G.crcr_wdg_game_cauldron = SMODS.create_sprite(
		0, 0,
		4, 4,
		"crcr_wdg_cauldron",
		{x = 0, y = 1}
	)

	-- if G.GAME.crcr_wdg_ingredients_save then
	-- 	G.crcr_wdg_game_cauldron:load(G.GAME.crcr_wdg_ingredients_save)
	-- 	G.GAME.crcr_wdg_ingredients_save = nil
	-- end

	-- local slider = create_slider{
	-- 	h = 0.2,
	-- 	w = 8,
	-- 	ref_table = CrissCross.WingGaster.brew_game,
	-- 	ref_value = "progress",
	-- 	hide_value = true, -- why cartomancer. pr your changes please :sob:
	-- 	background_colour = G.C.CLEAR,
	-- 	colour = G.C.WHITE
	-- }
	-- slider.nodes[1].config.func = "crcr_wdg_dynamic_slider"
	local t = {n=G.UIT.ROOT, config = {align = 'cl', colour = G.C.CLEAR}, nodes={
            UIBox_dyn_container({
				{n=G.UIT.R, config={align = "cm", padding = 0.1, emboss = 0.05, r = 0.1, colour = G.C.DYN_UI.BOSS_MAIN}, nodes={
					{n=G.UIT.R, config={id = "crcr_wdg_stability_bar", align = "cm", padding = 0.1, emboss = 0.05, r = 0.1, minw = 10}, nodes={
						{n = G.UIT.B, config = {w = 0.1, h = 0.8, colour = G.C.RED, id = "crcr_wdg_left_red_bar"}},
						{n = G.UIT.O, config = {shader = {
							shader = "crcr_wdg_green_zone", send = {
								{name = "green", ref_table = CrissCross.WingGaster.brew_game, ref_value = "green_size"}
							}
						}, crcr_wdg_pointer = true, object = SMODS.create_sprite(0, 0, 8, 0.8, "crcr_wdg_pointer_bar")}},
						-- {n = G.UIT.C, config = {minw = 8, minh = 0.8, func = "crcr_wdg_update_brewery", crcr_wdg_pointer = true, r = true, no_overflow = true}, nodes = {
						-- 	{n = G.UIT.B, config = {w = 0, h = 0.8, colour = G.C.GREEN, refresh_movement = true}},
						-- 	{n = G.UIT.B, config = {w = 0, h = 0.8, colour = G.C.DYN_UI.BOSS_MAIN, refresh_movement = true}}
						-- }},
						{n = G.UIT.B, config = {w = 0.1, h = 0.8, colour = G.C.RED, id = "crcr_wdg_right_red_bar"}},
						--{n=G.UIT.T, config={text = "awesome fucking potion progress bar", scale = 0.8, colour = G.C.WHITE, shadow = true}}
					}},
					{n=G.UIT.R, config={align = "cm", padding = 0.1, emboss = 0.05, r = 0.1, minw = 10, id = "crcr_wdg_progress_bar"}, nodes={
						{n = G.UIT.O, config = {shader = {shader = "crcr_wdg_progress_bar", send = {{name = "progress", ref_table = CrissCross.WingGaster.brew_game, ref_value = "progress"}, {name = "highlight", val = SMODS.Atlases.crcr_wdg_progress_bar_full.image}}}, object = SMODS.create_sprite(0, 0, 8, 0.2, "crcr_wdg_progress_bar")}}
					}}
				}},
				{n=G.UIT.R, config={align = "cm", padding = 0.1, emboss = 0.05, r = 0.1, minw = 5, colour = G.C.DYN_UI.BOSS_MAIN}, nodes={
					{n=G.UIT.O, config={object = G.crcr_wdg_game_cauldron}}
				}}
			})
		}
	}
	return t
end

function G.FUNCS.crcr_wdg_can_add(e)
	if G.crcr_wdg_ingredients then
		local card = e.config.ref_table
		local can_use = #G.crcr_wdg_ingredients.cards - (card.ability.extra_slots_used or 0) < G.crcr_wdg_ingredients.config.card_limit + (card.ability.card_limit or 0)

		if can_use then
			e.config.colour = G.C.DARK_EDITION
			e.config.button = 'crcr_wdg_add_ingredient'
		else
			e.config.colour = G.C.UI.BACKGROUND_INACTIVE
			e.config.button = nil
		end
	else
		e.config.colour = G.C.UI.BACKGROUND_INACTIVE
		e.config.button = nil
	end
end

function G.FUNCS.crcr_wdg_add_ingredient(e)
    local card = e.config.ref_table
	card.area:remove_card(card)
	card:remove_from_deck()
	G.crcr_wdg_ingredients:emplace(card)

	SMODS.calculate_context{
		crcr_add_ingredient = true,
		card = card
	}
end

function CrissCross.WingGaster.create_add_button_ui(card)
	return UIBox{
		definition = {
			n = G.UIT.ROOT,
			config = { colour = G.C.CLEAR },
			nodes = {{
				n = G.UIT.C,
				config = {
					align = 'cm',
					padding = 0.1,
					r = 0.08,
					minw = G.CARD_W * 0.8,
					hover = true,
					shadow = true,
					button = 'crcr_wdg_add_ingredient',
					func = 'crcr_wdg_can_add',
					ref_table = card,
				},
				nodes = {{
					n = G.UIT.R,
					nodes = {{
						n = G.UIT.T,
						config = {
							text = localize("b_crcr_wdg_add"),
							scale = 0.45,
						}
					}}
				}}
			}}
		},
		config = {
			align = 'bm',
			major = card,
			parent = card,
			offset = { x = 0, y = -0.05 + (card.config.center.set == "crcr_Die" and .9 or 0) }
		}
	}
end

SMODS.DrawStep {
	key = 'add_button',
	order = -30, -- before the Card is drawn
	func = function(card, layer)
		if card.children.crcr_wdg_add_button then
			card.children.crcr_wdg_add_button:draw()
		end
	end
}
