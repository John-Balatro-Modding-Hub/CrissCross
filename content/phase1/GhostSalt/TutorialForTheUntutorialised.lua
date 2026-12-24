--thanks, Fish and Chips!
G.PROFILES[G.SETTINGS.profile].crcr_die_tutorial_seen = G.PROFILES[G.SETTINGS.profile].crcr_die_tutorial_seen or false

SMODS.Joker({
	key = "wawitsmeuwu",
	in_pool = function(self, args)
		return false
	end,
	atlas = "MeUwU",
	no_collection = true,
	loc_txt = {
		name = "dkjfgndfngkdf",
		text = {
			"awawawawa",
		},
	},
	draw = function(self, card, layer)
		card.children.center:draw_shader("booster", nil, card.ARGS.send_to_shader)
	end
})

--[[local card_should_draw_base_ref = Card.should_draw_base_shader
function Card:should_draw_base_shader()
    if self.config.center.key == "j_crcr_wawitsmeuwu" then return false end
    return card_should_draw_base_ref(self)
end]]-- this looks cool, but it's not appropriate here

function CrissCross.crcr_die_shop_tutorial()
	if G.PROFILES[G.SETTINGS.profile].crcr_die_tutorial_seen then
		return
	end
	G.SETTINGS.tutorial_progress = { does_it_really_need_to_exist_though = true }
	G.PROFILES[G.SETTINGS.profile].crcr_die_tutorial_seen = true
	G.SETTINGS.paused = true
	local step = 1
	step = tutorial_info({
		text_key = "crcr_die_shop_tutorial_1",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_shop_tutorial_2",
		highlight = { G.crcr_shop_dice },
		attach = {
			major = G.crcr_shop_dice,
			type = "cm",
			offset = { x = -5, y = 0 },
		},
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_shop_tutorial_3a",
		highlight = { G.crcr_shop_dice },
		attach = {
			major = G.crcr_shop_dice,
			type = "cm",
			offset = { x = -5, y = 0 },
		},
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_shop_tutorial_3b",
		highlight = { G.crcr_shop_dice },
		attach = {
			major = G.crcr_shop_dice,
			type = "cm",
			offset = { x = -5, y = 0 },
		},
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_shop_tutorial_4",
		highlight = { G.crcr_shop_dice },
		attach = {
			major = G.crcr_shop_dice,
			type = "cm",
			offset = { x = -5, y = 0 },
		},
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_shop_tutorial_5",
		highlight = { G.crcr_shop_dice },
		attach = {
			major = G.crcr_shop_dice,
			type = "cm",
			offset = { x = -5, y = 0 },
		},
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_shop_tutorial_6",
		highlight = { G.crcr_shop_dice },
		attach = {
			major = G.crcr_shop_dice,
			type = "cm",
			offset = { x = -5, y = 0 },
		},
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_shop_tutorial_7",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		step = step,
		crcr_die_tutorial = true,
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
					G.OVERLAY_TUTORIAL:remove()
					G.OVERLAY_TUTORIAL = nil
					return true
				end
				return G.OVERLAY_TUTORIAL.step > step or G.OVERLAY_TUTORIAL.skip_steps
			end,
		}),
		"tutorial"
	)
	G.SETTINGS.paused = false
end

function CrissCross.crcr_die_deck_tutorial()
	if G.PROFILES[G.SETTINGS.profile].crcr_die_tutorial_seen then
		return
	end
	G.SETTINGS.tutorial_progress = { does_it_really_need_to_exist_though = true }
	G.PROFILES[G.SETTINGS.profile].crcr_die_tutorial_seen = true
	G.SETTINGS.paused = true
	local step = 1
	step = tutorial_info({
		text_key = "crcr_die_deck_tutorial_1",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_deck_tutorial_2",
		highlight = { G.crcr_dice_area },
		attach = {
			major = G.crcr_dice_area,
			type = "cm",
			offset = { x = -3, y = 0 },
		},
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_deck_tutorial_3a",
		highlight = { G.crcr_dice_area },
		attach = {
			major = G.crcr_dice_area,
			type = "cm",
			offset = { x = -3, y = 0 },
		},
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_deck_tutorial_3b",
		highlight = { G.crcr_dice_area },
		attach = {
			major = G.crcr_dice_area,
			type = "cm",
			offset = { x = -3, y = 0 },
		},
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_deck_tutorial_4",
		highlight = { G.crcr_dice_area },
		attach = {
			major = G.crcr_dice_area,
			type = "cm",
			offset = { x = -3, y = 0 },
		},
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_deck_tutorial_5",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_deck_tutorial_6",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_deck_tutorial_7",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		step = step,
		crcr_die_tutorial = true,
	})
	step = tutorial_info({
		text_key = "crcr_die_deck_tutorial_8",
		attach = { major = G.ROOM_ATTACH, type = "cm", offset = { x = 0, y = 0 } },
		step = step,
		crcr_die_tutorial = true,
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
					G.OVERLAY_TUTORIAL:remove()
					G.OVERLAY_TUTORIAL = nil
					return true
				end
				return G.OVERLAY_TUTORIAL.step > step or G.OVERLAY_TUTORIAL.skip_steps
			end,
		}),
		"tutorial"
	)
	G.SETTINGS.paused = false
end

--[[local skip_tutorial_hook = G.FUNCS.skip_tutorial_section
function G.FUNCS.skip_tutorial_section(e)
	skip_tutorial_hook(e)
	if FishAndChips.in_tutorial then check_for_unlock({ type = 'fac_tutorial' }) end
	FishAndChips.in_tutorial = nil
end
]]
