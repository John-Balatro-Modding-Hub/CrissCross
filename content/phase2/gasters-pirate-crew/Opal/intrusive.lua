-- Here we go. -chesh
CrissCross.WingGaster.intrusive = {textbox = ""}

SMODS.current_mod.optional_features.retrigger_joker = true

--#region Asset importing
SMODS.Atlas {
	key = "intrusive_wheel",
	path = "phase2/gasters-pirate-crew/Opal/intrusive/wheel.png",
	px = 399,
	py = 560
}

SMODS.Atlas {
	key = "intrusive",
	path = "phase2/gasters-pirate-crew/Opal/intrusive/intrusive.png",
	atlas_table = 'ANIMATION_ATLAS',
	px = 310,
	py = 550,
	frames = 200,
	frame_duration = 0.07
}

SMODS.Atlas {
	key = "intrusive_spinner",
	path = "phase2/gasters-pirate-crew/Opal/intrusive/spinner.png",
	px = 48,
	py = 77,
}

SMODS.Atlas {
	key = "intrusive_icons",
	path = "phase2/gasters-pirate-crew/Opal/intrusive/icons.png",
	px = 30,
	py = 30,
}

SMODS.Atlas {
	key = "intrusive_bg",
	path = "phase2/gasters-pirate-crew/Opal/intrusive/ink.png",
	atlas_table = 'ANIMATION_ATLAS',
	px = 400,
	py = 400,
	frames = 60,
	frame_duration = 0.06
}

SMODS.Font {
	key = "barcode",
	path = "phase2/gasters-pirate-crew/Opal/barcode.ttf",
	render_scale = 400
}

SMODS.Font {
	key = "beech",
	path = "phase2/gasters-pirate-crew/Opal/beech.ttf",
	render_scale = 175
}

SMODS.Font {
	key = "spacemono",
	path = "phase2/gasters-pirate-crew/Opal/spacemono.ttf",
	render_scale = 175
}
--#endregion

SMODS.Joker{
	key = "intrusive",
	atlas = "crcr_intrusive",
	display_size = { w = 310/550 * 95, h = 95 },
	mechanics = {"wheel"},
	blueprint_compat = true,
	in_pool = function(self,args)
		return #CrissCross.WingGaster.intrusive.get_prizes()>=2
	end,
	rarity = 4,
	cost = 20,
	loc_vars = function(self, info_queue, card)
		CrissCross.WingGaster.intrusive.populate_info_queue(info_queue)
	end,
	calculate = function(self, card, context)
		if context.joker_main then
			return CrissCross.WingGaster.intrusive.spin({card=card})
		end
	end,
	remove_from_deck = function(self, card, from_debuff)
		if #SMODS.find_card('j_crcr_intrusive')==0 then
			G.E_MANAGER:add_event(Event{
				trigger = 'ease',
				delay = .2,
				ease = 'inoutquad',
				ref_table = G.ARGS,
				blockable = false,
				ref_value = "crcr_intrusive_alpha",
				ease_to = 0,
				pause_force = true
			})
		end
	end,
	add_to_deck = function(self, card, from_debuff)
		card.T.scale = 0.1
		G.E_MANAGER:add_event(Event{func=function()
			card.T.x = G.ROOM_ATTACH.T.w/2 - card.T.w/2
			card.T.y = G.ROOM_ATTACH.T.h/2 - card.T.h/2
			card.VT.x = card.T.x
			card.VT.y = card.T.y
			card.area:remove_card(card)
			card.states.drag.can = false
			card.states.hover.can = false
		return true end})
		G.E_MANAGER:add_event(Event{
			trigger = 'ease',
			delay = 7,
			ease = 'inoutquad',
			ref_table = card.T,
			ref_value = "scale",
			ease_to = 1.5,
			pause_force = true
		})
		G.E_MANAGER:add_event(Event{
			trigger = 'ease',
			delay = 7,
			ease = 'inoutquad',
			ref_table = G.ARGS,
			blockable = false,
			ref_value = "crcr_intrusive_alpha",
			ease_to = 1,
			pause_force = true
		})
		G.E_MANAGER:add_event(Event{trigger="before",delay=2,func=function()
			card.T.scale = 1
			G.jokers:emplace(card)
			card.states.drag.can = true
			card.states.hover.can = true
		return true end})
	end,
	crcr_credits = {
		art = {"Rusty Iron Pole", "corru works"}, -- intentional capitalization btw, this is how it's capitalized on their yt channel
		code = {"slimestuff", "alexi"},
		team = "gasters_pirate_crew"
	}
}

--#region Wheel Bullshit
function CrissCross.WingGaster.intrusive.get_prizes(all)
	local ret = {}
	for _, v in ipairs(G.P_CENTER_POOLS.crcr_Prize) do
		if v.intrusive then
			local yes = true
			if not all then
				for _, v2 in ipairs(v.mechanics) do
					yes = yes and (G.GAME.crcr_enabled_mechanics or {})[v2]
				end
			end
			if yes or all then ret[#ret+1] = v.key end
		end
	end
	return ret
end

function CrissCross.WingGaster.intrusive.populate_info_queue(info_queue)
	local all = not G.GAME.crcr_enabled_mechanics
	local t = CrissCross.WingGaster.intrusive.get_prizes(all)
	for _, v in pairs(t) do
		info_queue[#info_queue+1] = G.P_CENTERS[v]
	end
end

function CrissCross.WingGaster.intrusive.spin(t)
	t = t or {}
	t.duration = t.duration or 3

	local mechanics = CrissCross.WingGaster.intrusive.get_prizes()
	t.count = #mechanics
	t.forced_keys = mechanics

	t.intrusive = true -- Use the EVIL wheel code >%^)

	G.E_MANAGER:add_event(Event{func=function()
		CrissCross.Wheel.spin_wheel(t)
	return true end})
end
--#endregion

--#region Prizes
CrissCross.Prize{
	key = 'intrusive_dice',
	atlas = "intrusive_icons",
	pos = {x=0, y=0},
	attributes = {'pz_prize', 'generation'},
	mechanics = {'dice'},
	intrusive = true,
	use = function(self, card, area)
		G.E_MANAGER:add_event(Event{func=function()
			SMODS.add_card({key='die_crcr_intrusive_bomb'})
		return true end})
	end
}

CrissCross.Prize{
	key = 'intrusive_contraptions',
	atlas = "intrusive_icons",
	pos = {x=1, y=0},
	attributes = {'pz_prize', 'joker'},
	mechanics = {'contraptions'},
	intrusive = true,
	use = function(self, card, area)
		G.E_MANAGER:add_event(Event{func=function()
			for _, v in ipairs(G.jokers.cards) do
				CrissCross.Teams.Artrush.crank(v, card, 1)
			end
		return true end})
	end
}

CrissCross.Prize{
	key = 'intrusive_status',
	atlas = "intrusive_icons",
	pos = {x=2, y=0},
	attributes = {'pz_prize', 'generation'},
	mechanics = {'wdg_status'},
	intrusive = true,
	loc_vars = function(self, info_queue, card)
		--info_queue[#info_queue+1] = G.P_CENTERS.crcr_wdg_s_intrusive
		return{}
	end,
	use = function(self, card, area)
		G.E_MANAGER:add_event(Event{func=function()
			if #G.hand.cards>0 then
				local target = pseudorandom_element(G.hand.cards,'crcr_intrusive_wheel_status')
				CrissCross.WingGaster.add_status({card=target,status="crcr_wdg_s_intrusive"})
			end
		return true end})
	end
}

CrissCross.Prize{
	key = 'intrusive_cache',
	atlas = "intrusive_icons",
	pos = {x=0, y=1},
	attributes = {'pz_prize', 'enhancements'},
	mechanics = {'cache'},
	intrusive = true,
	use = function(self, card, area)
		G.E_MANAGER:add_event(Event{func=function()
			if #G.hand.cards>0 then
				local target = pseudorandom_element(G.hand.cards,'crcr_intrusive_wheel_cache_target',{in_pool = function(v,args)
					return v.config.center_key == "c_base" end})
				
				if #G.crcr_cache.cards<G.crcr_cache.config.card_limits.total_slots then
					local e = SMODS.poll_enhancement({key='crcr_intrusive_wheel_cache_enhancement',guaranteed=true})
					target:set_ability(e, nil, true)
					target:juice_up()
					G.hand:remove_card(target)
					G.crcr_cache:emplace(target)
				else
					alert_no_space(target, G.crcr_cache)
				end
			end
		return true end})
	end
}

CrissCross.Prize{
	key = 'intrusive_hats',
	atlas = "intrusive_icons",
	pos = {x=1, y=1},
	attributes = {'pz_prize', 'generation'},
	mechanics = {'hats'},
	intrusive = true,
	use = function(self, card, area)
		G.E_MANAGER:add_event(Event{func=function()
			if #G.jokers.cards > 0 then
				local target = pseudorandom_element(G.jokers.cards,'crcr_intrusive_wheel_hats_target',{in_pool = function(v,args)
					return not v.ability.crcr_hats or v:crcr_get_hat_capacity()>#v.ability.crcr_hats -- get cards with hat space
				end})
				target = target or pseudorandom_element(G.jokers.cards,'crcr_intrusive_wheel_hats_target')

				local hat = pseudorandom_element(SMODS.Stickers,'crcr_intrusive_wheel_hats_sticker',{in_pool = function(v,args)
					return v.crcr_is_hat end})
				hat:apply(target, true)
				target:juice_up()
			end
		return true end})
	end
}

CrissCross.Prize{
	key = 'intrusive_atyp',
	atlas = "intrusive_icons",
	pos = {x=2, y=1},
	config = {extra={display_base = 9}},
	loc_vars = function(self, info_queue, card)
		local mulch = {n = G.UIT.T, config = {colour = G.C.IMPORTANT, scale = 0.32, ref_table = card.ability.extra, ref_value = "display_base"}}
		return { vars = { elements = {mulch} } }
	end,
	attributes = {'pz_prize', 'economy', 'score'},
	mechanics = {'atypical_operation'},
	intrusive = true,
	use = function(self, card, area)
		G.E_MANAGER:add_event(Event{func=function()
			ease_dollars(Base10_to_BaseB(G.GAME.dollars,pseudorandom('crcr_intrusive_wheel_atyp_dollars')*2+8)-G.GAME.dollars)
			SMODS.mod_score({set=Base10_to_BaseB(G.GAME.chips,pseudorandom('crcr_intrusive_wheel_atyp_dollars')*2+8)})
		return true end})
	end,
	update = function(self, card, dt)
		card.ability.extra.display_base = math.random()*2+8 -- evil math.random call
	end
}
--#endregion

--#region Dice stuff
SMODS.Atlas {
	key = "intrusive_die",
	path = "phase2/gasters-pirate-crew/Opal/intrusive/die.png",
	px=31,
	py=31
}

G.ARGS.LOC_COLOURS.crcr_intrusive = HEX("ff00ff")

CrissCross.Dice.Die {
	key = "intrusive_bomb",
	atlas = "crcr_intrusive_die",
	pos = { x = 0, y = 0 },
	in_pool = function() return false end,
	config = {extra = {timer = 100,timer_formatted=100}, extra_slots_used = -1},
	crcr_die_pips = {
		{ key = "die_face_crcr_intrusive1", pos = { x = 0, y = 0 } },
		{ key = "die_face_crcr_intrusive2", pos = { x = 1, y = 0 }, no_init = true },
		{ key = "die_face_crcr_intrusive3", pos = { x = 2, y = 0 }, no_init = true },
		{ key = "die_face_crcr_intrusive4", pos = { x = 3, y = 0 }, no_init = true },
		{ key = "die_face_crcr_intrusive5", pos = { x = 4, y = 0 }, no_init = true },
		{ key = "die_face_crcr_intrusive6", pos = { x = 5, y = 0 }, no_init = true }
	},
	calculate = function(self, die, context)
		if context.after then
			die:crcr_roll_die()
		end
	end,
	crcr_unrolled_loc_vars = function(self,info_queue,die)
		return {vars={die.config.center.config.extra.timer}}
	end,
	crcr_die_update = function(self,die,dt)
		if die.area and die.area.config.collection or G.OVERLAY_MENU then return end

		local t = die.ability.extra.timer
		die.ability.extra.timer = die.ability.extra.timer - G.real_dt
		die.ability.extra.timer_formatted = math.max(math.floor(die.ability.extra.timer+.5),0)

		if die.ability.extra.timer % 5 > t % 5 then
			die:juice_up()
			if die.ability.extra.timer < 20 then
				play_sound()
			end
		end
		if die.ability.extra.timer <= 0 and not die.kil then
			SMODS.destroy_cards(die)
			die.kil = true
		end
	end,
	crcr_credits = {
		art = "slimestuff",
		code = "slimestuff",
		team = "gasters_pirate_crew"
	}
}

CrissCross.Dice.Face {
	key = "intrusive1",
	crcr_number = 1,
	apply = function(self, die, config)
		if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
			G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
			G.E_MANAGER:add_event(Event({
				func = (function()
					SMODS.add_card {
						set = "Consumeables",
						key_append = 'crcr_dice_intrusive1'
					}
					G.GAME.consumeable_buffer = 0
					die:juice_up()
					return true
				end)
			}))
		end
	end
}

CrissCross.Dice.Face {
	key = "intrusive2",
	crcr_number = 2,
	config = {extra={xmult=2}},
	loc_vars = function(self, info_queue, face, config)
		return {vars = {config.extra.xmult}}
	end,
	calculate = function(self, die, config, context)
		if context.individual and context.cardarea == G.play then
			return { xmult = config.extra.xmult, message_card = context.other_card }
		end
	end
}

CrissCross.Dice.Face {
	key = "intrusive3",
	crcr_number = 3,
	config = {extra={odds=3}},
	loc_vars = function(self, info_queue, face, config)
		local num, denom = SMODS.get_probability_vars(face, 1, config.extra.odds, "crcr_dice_intrusive3")
		return { vars = { num, denom } }
	end,
	calculate = function(self, die, config, context)
		if context.retrigger_joker_check and not context.retrigger_joker and context.other_card.area == G.jokers and SMODS.pseudorandom_probability(die, "crcr_dice_intrusive3", 1, config.extra.odds) then
			return {
				message = localize("k_again_ex"),
				repetitions = 1,
				card = context.other_card,
				message_card = die
			}
		end
	end
}

CrissCross.Dice.Face {
	key = "intrusive4",
	crcr_number = 4,
	apply = function(self, die, config)
		local c = SMODS.add_card({key="die_crcr_intrusive_bomb"})
		die.ability.extra.timer = die.ability.extra.timer/2
		c.ability.extra.timer = die.ability.extra.timer
	end
}

CrissCross.Dice.Face {
	key = "intrusive5",
	crcr_number = 5,
	apply = function(self, die, config)
		CrissCross.WingGaster.intrusive.spin({card=die})
	end
}

CrissCross.Dice.Face {
	key = "intrusive6",
	crcr_number = 6,
	apply = function(self, die, config)
		local target = pseudorandom_element(G.crcr_dice_area.cards, "crcr_dice_intrusive6")
		target:crcr_roll_die()
	end
}

function CrissCross.WingGaster.intrusive.create_timer_ui(die)
	return UIBox{
		definition = {
			n = G.UIT.ROOT,
			config = {align = "cm",colour=G.C.CLEAR},
			nodes = {{
				n = G.UIT.T,
				config = {
					ref_table = die.ability.extra,
					ref_value = "timer_formatted",
					scale = .5,
					font = SMODS.Fonts.crcr_beech,
					colour = HEX("ff00ff")
				}
			}}
		},
		config = {
			align = 'bm',
			major = die,
			parent = die,
			offset = { x = 0, y = 0.1 }
		}
	}
end

SMODS.DrawStep {
	key = 'crcr_intrusive_timer',
	order = 10,
	func = function(die, layer)
		if die.children.crcr_intrusive_timer then
			die.children.crcr_intrusive_timer:draw()
		elseif die.config.center_key == "die_crcr_intrusive_bomb" and not (die.area and die.area.config.collection) then
			die.children.crcr_intrusive_timer = CrissCross.WingGaster.intrusive.create_timer_ui(die)
		end
	end
}
--#endregion

--#region Status effect
CrissCross.WingGaster.Status{
	key = "intrusive",
	atlas = "centers",
	pos = {x=2,y=1},
	prefix_config = {atlas=false},
	can_apply = function(self, card) return true end,
	config = {
		odds = 4
	},
	badge_colour = HEX("ff00ff"),
	loc_vars = function(self, info_queue, card, info_queue_only)
		local dat = CrissCross.WingGaster.get_status_data(card, self)
		local n, d = SMODS.get_probability_vars(card, 1, dat.config.odds, "crcr_wdg_infected_chance")
		return {vars = { n, d }}
	end,
	crcr_credits = {
		art = "slimestuff",
		code = "slimestuff",
		team = "gasters_pirate_crew"
	},
	max_level = 1,
	calculate = function (self, card, context, level)
		local dat = CrissCross.WingGaster.get_status_data(card,self)
		if context.main_scoring and context.cardarea == G.play and SMODS.pseudorandom_probability(card,'crcr_intrusive_status',1,dat.config.odds) then
			CrissCross.WingGaster.intrusive.spin({card=card})
		end
	end
}

CrissCross.WingGaster.SpriteStepShader{
	key = "intrusive_status",
	path = "gasters-pirate-crew/intrusive_status.fs"
}

SMODS.Atlas{
	key = "intrusive_step",
	path = "phase2/gasters-pirate-crew/Opal/intrusive/step.png",
	px = 158,
	py = 158
}

SMODS.SpriteStep {
	key = "intrusive_status",
	func = function(self, image, quad, sprite)
		local shader = CrissCross.WingGaster.Shaders.intrusive_status.shader
		love.graphics.setShader(shader)

		shader:send("time", G.TIMERS.REAL)
		shader:send("img", SMODS.Atlases.crcr_intrusive_step.image)
		--shader:send("ratio", {sprite.image_dims[1]/158,sprite.image_dims[2]/158})
		shader:send("ratio", {sprite.image_dims[1]/790,sprite.image_dims[2]/158})
		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		if card and card.facing == "front" and card.ability then
			return CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_intrusive")
		end
		return false
	end
}
--#endregion

--#region evil fucking wheel code i hate this what the fuck
function CrissCross.WingGaster.intrusive.create_intwheel_UI(objs)
	local nodes = {}
	for _, v in ipairs(objs) do
		nodes[#nodes+1] = {n=G.UIT.O, config = {object = v}}
	end
	return {n=G.UIT.ROOT, config = {colour = G.C.CLEAR, align = 'bm', minh = 17}, nodes = nodes}
end

function CrissCross.WingGaster.intrusive.create_inttext_UI(list)
	local nodes = {}
	for i = 1, 6 do
		local v = list[i] and i..". "..localize("name_"..list[i]) or " "
		nodes[#nodes+1] = {n=G.UIT.R, config = {align = 'tl',padding=.08}, nodes = {{
			n=G.UIT.T,config={colour=G.C.WHITE,scale=.25,font=SMODS.Fonts.crcr_spacemono,text=v}}}}
	end

	return {n=G.UIT.ROOT, config = {colour = G.C.CLEAR, align = 'tl'}, nodes = {{n=G.UIT.R, config = {align = 'tl'}, nodes = nodes}}
	}
end

function CrissCross.WingGaster.intrusive.create_intdesc_UI()
	return {n=G.UIT.ROOT, config = {colour = G.C.CLEAR, align = 'cm'}, nodes = {
		{n=G.UIT.T,config={colour=G.C.WHITE,scale=.25,font=SMODS.Fonts.crcr_spacemono,ref_table=CrissCross.WingGaster.intrusive,ref_value="textbox"}}
	}}
end

local cwh = CrissCross.Wheel.create_wheel
function CrissCross.Wheel.create_wheel(t)
	if t.intrusive then
		t.scale = t.scale or 5.0
		local scale_f = 560/399
		t.container.wheel_sprite = Sprite(0,0,t.scale,t.scale*scale_f,G.ASSET_ATLAS.crcr_intrusive_wheel)
		t.container.wheel_sprite:define_draw_steps({
			{shader = 'dissolve', shadow_height = 0.05},
			{shader = 'dissolve'}
		})
		t.container.wheel_sprite_extra = Sprite(0,0,t.scale*(48/399),t.scale*(77/399),G.ASSET_ATLAS.crcr_intrusive_spinner)
		t.container.wheel_sprite_extra:define_draw_steps({
			{shader = 'dissolve', shadow_height = 0.05},
			{shader = 'dissolve'}
		})
		t.container.wheel_prizes = CardArea(0, -10, 0, 0, {card_limit = t.count or 8, type = 'title', highlight_limit = 0, crcr_wheel_prizes = true})

		t.container.CRCR_WHEEL = UIBox{
			definition = CrissCross.WingGaster.intrusive.create_intwheel_UI({t.container.wheel_sprite,t.container.wheel_prizes,t.container.wheel_sprite_extra}),
			config = {
				align = "cm",
				major = G.ROOM_ATTACH,
				bond = 'Weak',
				offset = {x=-G.ROOM_ATTACH.T.w/4, y=-18},
				instance_type = "CARD"
			}
		}
		t.container.crcr_list = UIBox{
			definition = CrissCross.WingGaster.intrusive.create_inttext_UI(CrissCross.WingGaster.intrusive.get_prizes()),
			config = {
				align = "cm",
				major = t.container.CRCR_WHEEL,
				bond = 'Weak',
				offset = {x=.9, y=5.3},
				instance_type = "CARD"
			}
		}
		t.container.crcr_desc = UIBox{
			definition = CrissCross.WingGaster.intrusive.create_intdesc_UI(),
			config = {
				align = "cm",
				major = t.container.CRCR_WHEEL,
				bond = 'Weak',
				offset = {x=-.5, y=7.2},
				instance_type = "CARD"
			}
		}

		t.container.crcr_list.T.r = .2
		t.container.crcr_list.VT.r = .2
		t.container.crcr_desc.T.r = .36
		t.container.crcr_desc.VT.r = .36

		-- local _x = t.card and (t.card.T.x - t.container.CRCR_WHEEL.T.x - t.card.T.w/2) or 0
		-- _x = _x + (t.offset and t.offset.x or 0)

		--t.container.CRCR_WHEEL.alignment.offset.x = 0
		
		CrissCross.WingGaster.intrusive.changed_textbox = false

		local spinner = t.container.wheel_sprite_extra
		local starttime = G.TIMERS.REAL

		local winangle
		wheel_update_ref = t.container.wheel_sprite.update
		function t.container.wheel_sprite:update(dt)
			-- 106,255 from 399,560
			local wheelx = t.scale*106/399
			local wheely = t.scale*255/560*scale_f

			if not winangle and t.container.winning_card then
				for i, v in ipairs(t.container.wheel_prizes.cards) do
					if v == t.container.winning_card then winangle = i end
				end
				winangle = math.pi+self.T.r + (2*winangle-1)*math.pi/(t.count or 8)
				print(winangle)
			end

			if G.TIMERS.REAL <= t.container.crcr_wheel.stop and winangle then
				-- TODO: Replace with actual intrusive wheel animation
				local _wt = G.TIMERS.REAL - t.container.crcr_wheel.last_spun
				spinner.T.r = spinner.T.r + 80*G.real_dt
			elseif starttime < t.container.crcr_wheel.stop and t.container.winning_card and not CrissCross.WingGaster.intrusive.changed_textbox then
				local win = t.container.winning_card
				spinner.T.r = winangle
				
				CrissCross.WingGaster.intrusive.changed_textbox = true
				CrissCross.WingGaster.intrusive.textbox = localize("flavour_"..win.config.center_key)
			end
			spinner.VT.r = spinner.T.r
			
			spinner.T.x = self.VT.x + wheelx - spinner.VT.w/2 + math.sin(spinner.T.r) * spinner.VT.h/2
			spinner.T.y = self.VT.y + wheely - spinner.VT.h/2 - math.cos(spinner.T.r) * spinner.VT.h/2
			spinner.VT.x = spinner.T.x
			spinner.VT.y = spinner.T.y

			for k, v in ipairs(t.container.wheel_prizes.cards) do
				local angle = self.T.r - (2*k-1)*math.pi/(t.count or 8)--k*math.pi/t.count*2
				v.T.scale = 0.2 *t.scale
				v.T.x = self.VT.x + wheelx - v.VT.w/2 + math.sin(angle) * .175 *t.scale
				v.T.y = self.VT.y + wheely - v.VT.h/2 + math.cos(angle) * .175 *t.scale
				v.VT.scale = v.T.scale

				--v.T.x = math.sin(angle) *.175*t.scale
				--v.T.x = -((t.scale/4.0))*math.sin(self.T.r - ((((2*k)-1)*math.pi)/(t.count or 8))) + self.T.x + self.T.w/2 - v.T.w/2
				--v.T.y = ((t.scale/4.0))*math.cos(self.T.r - ((((2*k)-1)*math.pi)/(t.count or 8))) + self.T.y + self.T.h/2 - v.T.h/2
				v.VT.x = v.T.x
				v.VT.y = v.T.y
			end
			
			return wheel_update_ref(self, dt)
		end
	else
		cwh(t)
	end
end
--#endregion

--#region background shit made at least in part by alexi
SMODS.Shader {
	key = 'intrusive_bg',
	path = 'gasters-pirate-crew/intrusive_bg.fs'
}

local gsr = Game.start_run
function Game:start_run(...)
    local ret = gsr(self, ...)
    if not G.CRCR_INTRUSIVE_BG then
        G.CRCR_INTRUSIVE_BG = Sprite(-30, -6, G.ROOM.T.w+60, G.ROOM.T.h+12, G.ASSET_ATLAS["ui_1"], {x = 2, y = 0}) -- edit this
        G.CRCR_INTRUSIVE_BG:set_alignment({
            major = G.SPLASH_BACK,
            type = 'cm',
            bond = 'Strong',
            offset = {x=0,y=0}
        })
        G.ARGS.crcr_intrusive_alpha = 0
        G.CRCR_INTRUSIVE_BG:define_draw_steps({{
            shader = 'crcr_intrusive_bg', -- make sure to create this
			-- this defines what gets sent to the shader
            send = {
                {name = 'time', ref_table = G.TIMERS, ref_value = 'REAL_SHADER'},
                {name = 'alpha', ref_table = G.ARGS, ref_value = 'crcr_intrusive_alpha'},
                {name = 'img', ref_table = SMODS.Atlases.crcr_intrusive_bg, ref_value = 'image'},
                {name = 'ratio', val = {400/G.CRCR_INTRUSIVE_BG.T.w,400/G.CRCR_INTRUSIVE_BG.T.h}},
            }
        }})
    end
	G.ARGS.crcr_intrusive_alpha = (#SMODS.find_card("j_crcr_intrusive") > 0) and 1 or 0
	CrissCross.WingGaster.intrusive.textbox = localize("crcr_intrusive_textstart")
    return ret
end
--#endregion