G.PROFILES[G.SETTINGS.profile].crcr_wdg_tutorial_seen = G.PROFILES[G.SETTINGS.profile].crcr_wdg_tutorial_seen or false


function CrissCross.WingGaster.tutorial()
	if G.PROFILES[G.SETTINGS.profile].crcr_wdg_tutorial_seen then
		return
	end
	G.SETTINGS.tutorial_progress = { this_just_needs_to_exist = true }
	G.PROFILES[G.SETTINGS.profile].crcr_wdg_tutorial_seen = true
	CrissCross.WingGaster.in_tutorial = true
	G.SETTINGS.paused = true
	CrissCross.WingGaster.old_gamespeed = G.SETTINGS.GAMESPEED
	G.SETTINGS.GAMESPEED = 1
	CrissCross.WingGaster.brew_game.card1, CrissCross.WingGaster.brew_game.card2, CrissCross.WingGaster.brew_game.card3 = nil, nil, nil
	local step = 1
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_1",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_2",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		crcr_wdg_do_something = function()
			CrissCross.WingGaster.brew_game.card1 = SMODS.add_card{key = "j_joker"}
		end,
		step = step,
		crcr_wdg_tutorial = true,
	})
	local flag1 = false
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_2a",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		highlight = {
			function() return CrissCross.WingGaster.brew_game.card1 end,
			function() return JokerDisplay and JokerDisplay.config.enabled and CrissCross.WingGaster.brew_game.card1.children.joker_display end,
			function() if CrissCross.WingGaster.brew_game.card1.highlighted and not flag1 then flag1 = true; G.FUNCS.tut_next() end end,
		},
		no_button = true,
		step = step,
		crcr_wdg_tutorial = true,
	})
	if JokerDisplay and JokerDisplay.config.enabled then
		local flag2 = false
		step = tutorial_info({
			text_key = "crcr_wdg_brewing_2_joker_display",
			attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
			highlight = {
				function() return CrissCross.WingGaster.brew_game.card1 end,
				function() return CrissCross.WingGaster.brew_game.card1.children.joker_display end,
				function() if CrissCross.WingGaster.brew_game.card1.joker_display_values.disabled and not flag2 then flag2 = true; G.FUNCS.tut_next() end end,
			},
			no_button = true,
			step = step,
			crcr_wdg_tutorial = true,
		})
	end
	local maybe_flag4 = false
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_2b",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		highlight = {
			function() return CrissCross.WingGaster.brew_game.card1 end,
			function() if not maybe_flag4 and CrissCross.WingGaster.brew_game.card1.area == G.crcr_wdg_ingredients then maybe_flag4 = true; G.FUNCS.tut_next() end end
		},
		no_button = true,
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_2c",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		highlight = {
			function() return CrissCross.WingGaster.brew_game.card2 end
		},
		crcr_wdg_do_something = function()
			CrissCross.WingGaster.brew_game.card2 = SMODS.add_card{key = "j_oops"}
		end,
		button_listen = "crcr_wdg_add_ingredient",
		no_button = true,
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_2d",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		highlight = {
			function() return CrissCross.WingGaster.brew_game.card3 end,
			JokerDisplay and JokerDisplay.config.enabled and function() return CrissCross.WingGaster.brew_game.card3.children.joker_display end or nil,
		},
		crcr_wdg_do_something = function()
			CrissCross.WingGaster.brew_game.card3 = SMODS.add_card{key = "j_blueprint"}
		end,
		button_listen = "crcr_wdg_add_ingredient",
		no_button = true,
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_3",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = 2, y = 5 } },
		highlight = {G.crcr_wdg_ingredients},
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_4a",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = 2, y = 5 } },
		highlight = {G.crcr_wdg_ingredients},
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_4b",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = 2, y = 5 } },
		highlight = {G.crcr_wdg_ingredients},
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_5a",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = 2, y = 5 } },
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_5b",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = 2, y = 5 } },
		step = step,
		crcr_wdg_tutorial = true,
	})
	if G.consumeables.config.card_limit <= G.consumeables.config.card_count then
		local maybe_flag5 = false
		step = tutorial_info({
			text_key = "crcr_wdg_brewing_5b_no_room",
			attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = 2, y = 5 } },
			highlight = {
				G.consumeables,
				function() if G.consumeables.config.card_limit > G.consumeables.config.card_count and not maybe_flag5 then maybe_flag5 = true; G.FUNCS.tut_next() end end
			},
			step = step,
			no_button = true,
			crcr_wdg_tutorial = true,
		})
	end
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_6",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = 2, y = 5 } },
		highlight = {G.crcr_wdg_brewery:get_UIE_by_ID("crcr_wdg_start_button")},
		step = step,
		crcr_wdg_tutorial = true,
		no_button = true,
		button_listen = "crcr_wdg_start_minigame"
	})
	-- minigame
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_7",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = -7, y = 5 } },
		highlight = {
			function () return G.crcr_wdg_brewery_game end,
			function () return G.crcr_wdg_spoon end
		},
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_8",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = -7, y = 5 } },
		highlight = {
			function () return G.crcr_wdg_brewery_game:get_UIE_by_ID("crcr_wdg_stability_bar") end,
		},
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_12",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = -7, y = 5 } },
		highlight = {
			function () return G.crcr_wdg_brewery_game:get_UIE_by_ID("crcr_wdg_left_red_bar") end,
			function () return G.crcr_wdg_brewery_game:get_UIE_by_ID("crcr_wdg_right_red_bar") end,
		},
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_9",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = -7, y = 5 } },
		highlight = {
			function () return G.crcr_wdg_brewery_game:get_UIE_by_ID("crcr_wdg_progress_bar") end,
		},
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_10a",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = -7, y = 5 } },
		highlight = {
			function () return G.crcr_wdg_game_cauldron end,
			function () return G.crcr_wdg_spoon end
		},
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_10b",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = -7, y = 5 } },
		highlight = {
			function () return G.crcr_wdg_brewery_game:get_UIE_by_ID("crcr_wdg_stability_bar") end,
			function () return G.crcr_wdg_game_cauldron end,
			function () return G.crcr_wdg_spoon end
		},
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_11",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = -7, y = 5 } },
		highlight = {
			function () return G.crcr_wdg_brewery_game:get_UIE_by_ID("crcr_wdg_stability_bar") end,
			function () return G.crcr_wdg_brewery_game:get_UIE_by_ID("crcr_wdg_progress_bar") end,
		},
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_13",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = -7, y = 5 } },
		highlight = {
			function () return G.crcr_wdg_brewery_game:get_UIE_by_ID("crcr_wdg_stability_bar") end,
			function () return G.crcr_wdg_brewery_game:get_UIE_by_ID("crcr_wdg_progress_bar") end,
		},
		step = step,
		crcr_wdg_tutorial = true,
	})
	local flag3 = false
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_13",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = -7, y = 5 } },
		highlight = {
			function () return G.crcr_wdg_brewery_game end,
			function () return G.crcr_wdg_spoon end,
			function () if not CrissCross.WingGaster.brew_game.active and not flag3 then flag3 = true; G.FUNCS.tut_next() end end,
			function () if G.OVERLAY_TUTORIAL.Jimbo and G.OVERLAY_TUTORIAL.Jimbo.children.speech_bubble then G.OVERLAY_TUTORIAL.Jimbo.children.speech_bubble.states.visible = false end end,
		},
		crcr_wdg_do_something = function()
			CrissCross.WingGaster.brew_game.ignore_tutorial = true
		end,
		no_button = true,
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_14",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = -7, y = 5 } },
		highlight = {
			function () return G.play and G.play.cards[1] or nil end,
		},
		step = step,
		crcr_wdg_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_wdg_brewing_15",
		attach = { major = G.ROOM_ATTACH, type = "tm", offset = { x = -7, y = 5 } },
		step = step,
		crcr_wdg_tutorial = true,
	})
	G.E_MANAGER:add_event(
		Event({
			blockable = false,
			timer = "REAL",
			func = function()
				if
					(G.OVERLAY_TUTORIAL.step == step and not G.OVERLAY_TUTORIAL.step_complete)
					or G.OVERLAY_TUTORIAL.skip_steps
				then
					if G.OVERLAY_TUTORIAL.Jimbo then
						G.OVERLAY_TUTORIAL.Jimbo:remove()
					end
					if G.OVERLAY_TUTORIAL.content then
						G.OVERLAY_TUTORIAL.content:remove()
					end
					if CrissCross.WingGaster.brew_game.card1 and not CrissCross.WingGaster.brew_game.card1.REMOVED then SMODS.destroy_cards(CrissCross.WingGaster.brew_game.card1) end
					if CrissCross.WingGaster.brew_game.card2 and not CrissCross.WingGaster.brew_game.card2.REMOVED then SMODS.destroy_cards(CrissCross.WingGaster.brew_game.card2) end
					if CrissCross.WingGaster.brew_game.card3 and not CrissCross.WingGaster.brew_game.card3.REMOVED then SMODS.destroy_cards(CrissCross.WingGaster.brew_game.card3) end
					G.OVERLAY_TUTORIAL:remove()
					G.OVERLAY_TUTORIAL = nil
					CrissCross.WingGaster.in_tutorial = nil
					G.SETTINGS.GAMESPEED = CrissCross.WingGaster.old_gamespeed
					CrissCross.WingGaster.old_gamespeed = nil
					return true
				end
				return G.OVERLAY_TUTORIAL.step > step or G.OVERLAY_TUTORIAL.skip_steps
			end,
		}),
		"tutorial"
	)
	G.SETTINGS.paused = false
end

local skip_tutorial_hook = G.FUNCS.skip_tutorial_section
function G.FUNCS.skip_tutorial_section(e)
	skip_tutorial_hook(e)
	if CrissCross.WingGaster.brew_game.card1 and not CrissCross.WingGaster.brew_game.card1.REMOVED then SMODS.destroy_cards(CrissCross.WingGaster.brew_game.card1) end
	if CrissCross.WingGaster.brew_game.card2 and not CrissCross.WingGaster.brew_game.card2.REMOVED then SMODS.destroy_cards(CrissCross.WingGaster.brew_game.card2) end
	if CrissCross.WingGaster.brew_game.card3 and not CrissCross.WingGaster.brew_game.card3.REMOVED then SMODS.destroy_cards(CrissCross.WingGaster.brew_game.card3) end
	CrissCross.WingGaster.in_tutorial = nil
	G.SETTINGS.GAMESPEED = CrissCross.WingGaster.old_gamespeed
	CrissCross.WingGaster.old_gamespeed = nil
end
