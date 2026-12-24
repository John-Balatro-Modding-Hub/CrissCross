--#region Placebo
CrissCross.WingGaster.Status{
	key = "placebo",
	atlas = "centers",
	pos = {x=1,y=0},
	prefix_config = {atlas=false},
	can_apply = function (self, card)
		return true
	end,
	badge_colour = adjust_alpha(G.C.UI.TEXT_INACTIVE, 1),
	crcr_credits = {
		code = "foo54",
		team = "gasters_pirate_crew"
	},
}
--#endregion

--#region Burnt
local burn_c = {
	HEX('a7544f'),
	HEX('de8647'),
	HEX('fdc857')
}
local burn_c = SMODS.Gradient({
	key = "elle_burn",
	colours = {
		burn_c[1],
		burn_c[2],
		burn_c[3],
		burn_c[2]
	},
	cycle = 5
})

CrissCross.WingGaster.Status{
	key = "burnt",
	atlas = "centers",
	pos = {x=2,y=1},
	prefix_config = {atlas=false},
	can_apply = function(self, card)
		return card.config.center.set == "Default" or card.config.center.set == "Enhanced"
	end,
	config = {
		perlevel = .5
	},
	can_overlevel = true,
	on_overlevel = function(self, card, levels)
		SMODS.destroy_cards(card)
	end,
	collection_key = true,
	badge_colour = burn_c,
	max_level = 3,
	loc_vars = function(self, info_queue, card)
		local status = CrissCross.WingGaster.get_status_data(card, self)
		return {vars = {status.config.perlevel * status.amt + 1, status.config.perlevel}}
	end,
	crcr_credits = {
		art = "slimestuff",
		code = "slimestuff",
		team = "gasters_pirate_crew"
	},
}

CrissCross.WingGaster.SpriteStepShader{
	key = "burn",
	path = "gasters-pirate-crew/burns.fs"
}

SMODS.SpriteStep {
	key = "burnt",
	func = function(self, image, quad, sprite)
		local burn_shader = CrissCross.WingGaster.Shaders.burn.shader
		love.graphics.setShader(burn_shader)

		local card = sprite.parent or sprite.role.major
		local status = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_burnt")
		
		local w,h = quad:getTextureDimensions()
		local sw,sh = quad:getViewport()

		burn_shader:send("offset", {w,h,sw,sh})
		burn_shader:send("seed", card.unique_val)
		burn_shader:send("amp", status.amt)
		burn_shader:send("size", {sprite.scale.x,sprite.scale.y})

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		if card and card.facing == "front" and card.ability then
			return CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_burnt")
		end
		return false
	end,
	order = 1
}
--#endregion

--#region Sticky
CrissCross.WingGaster.Status{
	key = "sticky",
	atlas = "centers",
	pos = {x=2,y=1},
	prefix_config = {atlas=false},
	can_apply = function(self, card)
		return card.config.center.set == "Default" or card.config.center.set == "Enhanced"
	end,
	config = {
		reduction = 0.75
	},
	badge_colour = HEX("ECE932"),
	loc_vars = function(self, info_queue, card, info_queue_only)
		if info_queue_only then return end
		return {vars = {CrissCross.WingGaster.get_status_data(card, self).config.reduction}}
	end,
	calculate = function(self, card, context)
		if context.stay_flipped and context.from_area == G.play and context.to_area == G.discard and context.other_card == card then
			return {modify = {to_area = G.hand}}
		end
	end,
	max_level = 1,
	crcr_credits = {
		art = "slimestuff",
		code = {"foo54"},
		team = "gasters_pirate_crew"
	},
}

CrissCross.WingGaster.SpriteStepShader{
	key = "sticky",
	path = "gasters-pirate-crew/sticky.fs"
}

SMODS.SpriteStep {
	key = "sticky",
	func = function(self, image, quad, sprite)
		local shader = CrissCross.WingGaster.Shaders.sticky.shader
		love.graphics.setShader(shader)

		local card = sprite.parent or sprite.role.major
		
		local w,h = quad:getTextureDimensions()
		local sw,sh = quad:getViewport()

		shader:send("offset", {w,h,sw,sh})
		shader:send("seed", card.unique_val)
		shader:send("size", {sprite.scale.x,sprite.scale.y})
		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		if card and card.facing == "front" and card.ability then
			return CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_sticky")
		end
		return false
	end,
	order = 0
}
--[[SMODS.Atlas{
	key = "wdg_glue",
	path = "phase1/gasters-pirate-crew/glue.png",
	px = 77,
	py = 113,
}

SMODS.DrawStep{
	key = "wdg_glue",
	order = 11,
	conditions = { vortex = false, facing = 'front' },
	func = function(card, layer)
		if CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_sticky") then

			if not card.children.crcr_wdg_glue then
				card.children.crcr_wdg_glue = SMODS.create_sprite(card.T.x, card.T.y, card.T.w / 71 * 77, card.T.h / 95 * 113, "crcr_wdg_glue")
				card.children.crcr_wdg_glue.custom_draw = true
				card.children.crcr_wdg_glue.states.hover = card.states.hover
				card.children.crcr_wdg_glue.states.click = card.states.click
				card.children.crcr_wdg_glue.states.drag = card.states.drag
				card.children.crcr_wdg_glue.states.collide.can = false
				card.children.crcr_wdg_glue:set_role({major = card, role_type = "Glued", wh_bond = "Weak", draw_major = card})
				card.children.crcr_wdg_glue.crcr_wdg_custom_logic = true
				card.children.crcr_wdg_glue:set_alignment({type = "cm", wh_bond = "Weak"})
			end

			card.children.crcr_wdg_glue:draw_shader("dissolve")
			
		end
	end
}]]

--#endregion

--#region Frozen
CrissCross.WingGaster.Status{
	key = "frozen",
	atlas = "Joker",
	prefix_config = {atlas=false},
	can_apply = function (self, card)
		return card.config.center.set == "Joker"
	end,
	badge_colour = HEX("5084be"),
	can_overlevel = function (self, card)
		return CrissCross.WingGaster.get_status_data(card, self).amt >= self.max_level
	end,
	on_overlevel = function (self, card, levels)
		local data = CrissCross.WingGaster.get_status_data(card, self).config
		data.xmult = (data.xmult - 1) * (data.dim ^ levels) + 1
	end,
	on_remove = function (self, card, levels, remove)
		local data = CrissCross.WingGaster.get_status_data(card, self)
		if data.amt + levels > self.max_level then
			local dl = data.amt + levels - math.max(data.amt, self.max_level)
			data.config.xmult = (data.config.xmult - 1) / (data.config.dim ^ dl) + 1
		end
	end,
	max_level = 3,
	config = {xmult = 1.5, decrease = 1, active = false, dim = 0.90},
	loc_vars = function(self, info_queue, card, info_queue_only)
		if info_queue_only then return end
		local data = CrissCross.WingGaster.get_status_data(card, self).config
		return {vars = {math.max(1, data.xmult), data.decrease}}
	end,
	calculate = function(self, card, context, level)
		local data = CrissCross.WingGaster.get_status_data(card, self)
		local config = data.config
		if context.before or context.after then
			config.active = not config.active
		end
		if config.active and context.post_trigger and context.other_card == card then
			return {
				xmult = math.max(1, config.xmult),
				message_card = card,
			}
		end
		if context.end_of_round and context.main_eval then
			if not (#SMODS.find_card("j_crcr_wdg_kori") > 0 and data.amt <= self.max_level) then
				CrissCross.WingGaster.remove_status{card = card, status = self.key, amount = config.decrease}
				return nil, true
			end
		end
	end,
	crcr_credits = {
		art = "slimestuff",
		code = "foo54",
		team = "gasters_pirate_crew"
	},
}

CrissCross.WingGaster.SpriteStepShader{
	key = "frozen",
	path = "gasters-pirate-crew/frozen.fs"
}

SMODS.SpriteStep {
	key = "frozen",
	func = function(self, image, quad, sprite)
		local shader = CrissCross.WingGaster.Shaders.frozen.shader
		love.graphics.setShader(shader)

		local card = sprite.parent or sprite.role.major
		local status = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_frozen")
		
		local w,h = quad:getTextureDimensions()
		local sw,sh = quad:getViewport()

		shader:send("offset", {w,h,sw,sh})
		-- shader:send("seed", card.unique_val)
		shader:send("amp", status.amt)
		shader:send("size", {sprite.scale.x,sprite.scale.y})

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		if card and card.facing == "front" and card.ability then
			return CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_frozen")
		end
		return false
	end,
	order = 1
}
--#endregion

--#region Infected
CrissCross.WingGaster.Status{
	key = "infected",
	atlas = "centers",
	pos = {x=2,y=1},
	prefix_config = {atlas=false},
	can_apply = function(self, card)
		return card.config.center.set == "Default" or card.config.center.set == "Enhanced"
	end,
	config = {
		perlevel_xmult = 0.25,
	},
	collection_key = true,
	badge_colour = HEX("47f76d"),
	loc_vars = function(self, info_queue, card, info_queue_only)
		if info_queue_only then return end
		local dat = CrissCross.WingGaster.get_status_data(card, self) 
		local n, d = SMODS.get_probability_vars(card, 1, 1 + dat.amt, "crcr_wdg_infected_chance")
		return {
			vars = {
				1 + dat.config.perlevel_xmult * dat.amt,
				n,
				d,
				dat.config.perlevel_xmult,
			},
			key = dat.amt == self.max_level and self.key.."_third"
		}
	end,
	can_overlevel = true,
	on_overlevel = function(self, card, levels)
		SMODS.destroy_cards(card)
	end,
	calculate = function (self, card, context, level)
		if context.status_effect_main and context.cardarea == G.play then
			local data = CrissCross.WingGaster.get_status_data(card, self)
			return {
				xmult = ( 1 + level * data.config.perlevel_xmult )
			}
		end
		if context.after and context.cardarea == G.play then
			local data = CrissCross.WingGaster.get_status_data(card, self)
			local success = SMODS.pseudorandom_probability(card, "crcr_wdg_infected_chance", 1, 1 + data.amt)
			if success then
				return {
					func = function ()
						CrissCross.WingGaster.add_status{card = card, status = self.key, silent = true}
					end,
					message = data.amt ~= self.max_level and localize('k_upgrade_ex') or nil
				}
			end
		end
	end,
	max_level = 3,
	crcr_credits = {
		art = "slimestuff",
		code = {"aikoyori"},
		team = "gasters_pirate_crew"
	},
}

CrissCross.WingGaster.SpriteStepShader{
	key = "bubbles",
	path = "gasters-pirate-crew/bubbles.fs"
}

SMODS.Atlas{
	key = "wdg_bubbles",
	path = "phase1/gasters-pirate-crew/bubbles.png",
	px = 128,
	py = 128
}

SMODS.SpriteStep {
	key = "infected",
	order = 2,
	func = function(self, image, quad, sprite)
		local shader = CrissCross.WingGaster.Shaders.bubbles.shader
		love.graphics.setShader(shader)
		
		local card = sprite.parent or sprite.role.major
		local status = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_infected")
		
		shader:send("time", G.TIMERS.REAL)
		shader:send("adims", {sprite.image_dims[1], sprite.image_dims[2]})
		shader:send("bubbles", SMODS.Atlases.crcr_wdg_bubbles.image)
		shader:send("ratio", {sprite.image_dims[1]/128,sprite.image_dims[2]/128})
		shader:send("level", status.amt)

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		return card and card.facing == "front" and (CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_infected"))
	end
}

--#endregion

--#region Starry
CrissCross.WingGaster.Status{
	key = "starry",
	atlas = "Tarot",
	pos = {x=8,y=3},
	prefix_config = {atlas=false},
	can_apply = function(self, card)
		return card.config.center.set == "Planet"
	end,
	config = {
		perlevel = 1 -- Kinda redundant but this could be used for evil fucked up value manip by other mechanics
	},
	collection_key = true,
	badge_colour = G.C.SECONDARY_SET.Planet,
	loc_vars = function(self, info_queue, card, info_queue_only)
		if info_queue_only then return end
		local status = CrissCross.WingGaster.get_status_data(card, self)
		local amt = status.config.perlevel * status.amt
		return {vars = {amt, card.ability.consumeable and card.ability.consumeable.hand_type, amt == 1 and "" or "s"}}
	end,
	crcr_credits = {
		art = {"slimestuff", "cloudsbelow"}, -- original shader creator, not team member
		code = {"slimestuff"},
		team = "gasters_pirate_crew"
	},
	max_level = 2
}

CrissCross.WingGaster.SpriteStepShader{
	key = "starry",
	path = "gasters-pirate-crew/starry.fs"
}

SMODS.SpriteStep {
	key = "starry",
	order = -1,
	func = function(self, image, quad, sprite)
		local starry_shader = CrissCross.WingGaster.Shaders.starry.shader
		love.graphics.setShader(starry_shader)

		local mag = 16
		local spd = 10
		starry_shader:send("time", G.TIMERS.REAL)
		starry_shader:send("cpos", {sprite.CT.x*mag,sprite.CT.y*mag-G.TIMERS.REAL*spd})

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		return card and card.facing == "front" and (CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_starry") or card.config.center_key == "c_crcr_wdg_potion_celestial")
	end
}
--#endregion

--#region Prophesized
CrissCross.WingGaster.Status{
	key = "prophesized",
	atlas = "Tarot",
	pos = {x=1,y=1},
	prefix_config = {atlas=false},
	can_apply = function(self, card)
		return card.config.center.set == "Tarot" and card.ability.max_highlighted
	end,
	on_apply = function (self, card, levels, initial)
		if card.config.center.crcr_wdg_prophesized then
			card.config.center:crcr_wdg_prophesized(card, levels)
		end
	end,
	config = {
		perlevel = 1 -- Same as Starry
	},
	collection_key = true,
	badge_colour = G.C.SECONDARY_SET.Tarot,
	loc_vars = function(self, info_queue, card, info_queue_only)
		if info_queue_only then return end
		local status = CrissCross.WingGaster.get_status_data(card, self)
		return {vars = {status.config.perlevel * status.amt}}
	end,
	crcr_credits = {
		art = {"foo54", "slimestuff"},
		code = {"slimestuff"},
		team = "gasters_pirate_crew"
	},
	max_level = 2
}

CrissCross.WingGaster.SpriteStepShader{
	key = "prophecy",
	path = "gasters-pirate-crew/prophecy.fs"
}

SMODS.Atlas{
	key = "wdg_depths",
	path = "phase1/gasters-pirate-crew/depths.png",
	px = 256,
	py = 256
}

SMODS.SpriteStep {
	key = "prophecy",
	func = function(self, image, quad, sprite)
		local prophecy_shader = CrissCross.WingGaster.Shaders.prophecy.shader
		love.graphics.setShader(prophecy_shader)

		prophecy_shader:send("time", G.TIMERS.REAL)
		prophecy_shader:send("depths_texture", SMODS.Atlases.crcr_wdg_depths.image)
		prophecy_shader:send("ratio", {sprite.image_dims[1]/256,sprite.image_dims[2]/256})

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		if card and card.facing == "front" and card.ability then
			return CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_prophesized")
		end
		return false
	end
}

--#endregion

--#region Suggestible
CrissCross.WingGaster.SpriteStepShader{
	key = "suggestion",
	path = "gasters-pirate-crew/suggestion.fs"
}

SMODS.SpriteStep {
	key = "suggestion",
	func = function(self, image, quad, sprite)
		local suggestion_shader = CrissCross.WingGaster.Shaders.suggestion.shader
		love.graphics.setShader(suggestion_shader)

		local card = sprite.parent or sprite.role.major
		local status = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_suggestible")

		local potion = card.config.center_key == "c_crcr_wdg_potion_trancing"

		local sw,sh = quad:getViewport()
		suggestion_shader:send("offset", {sw,sh})
		suggestion_shader:send("time", G.TIMERS.REAL * (potion and .4 or 1))
		suggestion_shader:send("level", potion and 3 or status.amt)
		suggestion_shader:send("ratio", {sprite.image_dims[1],sprite.image_dims[2]})
		suggestion_shader:send("dims", {sprite.scale.x,sprite.scale.y})

		suggestion_shader:send("center", {.5,.5 + (potion and 18/95 or 0)})
		suggestion_shader:send("domask", potion)

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		if card and card.facing == "front" and card.ability then
			return CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_suggestible") or card.config.center_key == "c_crcr_wdg_potion_trancing"
		end
		return false
	end
}

CrissCross.WingGaster.Status{
	key = "suggestible",
	atlas = "Joker",
	prefix_config = {atlas=false},
	collection_key = true,
	can_apply = function (self, card)
		return card.config.center.set == "Joker"
	end,
	badge_colour = HEX("ea57d1"),
	max_level = 3,
	config = {num = 1, dem = 5},
	loc_vars = function(self, info_queue, card, info_queue_only)
		if info_queue_only then return end
		local data = CrissCross.WingGaster.get_status_data(card, self)
		if card.fake_card or (card.area and card.area.config.collection) then
			return {vars = {data.config.num, data.config.dem - 1}}
		end
		local num, dem = SMODS.get_probability_vars(card, data.config.num, data.config.dem - data.amt, "wdg_s_suggestible")
		local best = {sell_cost = -math.huge, crcr_wdg_failed = true}
		for _, _card in ipairs(G.jokers.cards) do
			best = best.sell_cost > _card.sell_cost and best or _card
		end
		local compatible = not best.crcr_wdg_failed and best.config.center.blueprint_compat
		local compat_bubble = {
			n = G.UIT.C,
			config = { align = "bm", minh = 0.4 },
			nodes = {
				{
					n = G.UIT.C,
					config = { ref_table = card, align = "m", colour = compatible and mix_colours(G.C.GREEN, G.C.JOKER_GREY, 0.8) or mix_colours(G.C.RED, G.C.JOKER_GREY, 0.8), r = 0.05, padding = 0.06 },
					nodes = {
						{ n = G.UIT.T, config = { text = ' ' .. localize('k_' .. (compatible and 'compatible' or 'incompatible')) .. ' ', colour = G.C.UI.TEXT_LIGHT, scale = 0.32 * 0.8 } },
					}
				}
			}
		}
		return {vars = {num, dem, elements = {compat_bubble}}}
	end,
	calculate = function(self, card, context, level)
		if ((context.mod_probability or context.fix_probability or context.pseudorandom_result) and context.identifier == "crcr_wdg_suggestible") then return end
		local best = {sell_cost = -math.huge, crcr_wdg_failed = true}
		for _, _card in ipairs(G.jokers.cards) do
			best = best.sell_cost > _card.sell_cost and best or _card
		end
		if
			not best.crcr_wdg_failed and not context.no_blueprint and best.config.center.blueprint_compat
			and not (
				CrissCross.WingGaster.table_contains(context.blueprint_copiers_stack, card) or
				context.blueprint_copier == best
			)
		then
			local data = CrissCross.WingGaster.get_status_data(card, self).config
			if SMODS.pseudorandom_probability(card, "crcr_wdg_suggestible", data.num, data.dem - level) then
				return SMODS.blueprint_effect(card, best, context)
			end
		end
	end,
	can_overlevel = false,
	crcr_credits = {
		art = {"slimestuff", "alexi"},
		code = {"foo54", "alexi"},
		team = "gasters_pirate_crew"
	},
}

--#endregion
