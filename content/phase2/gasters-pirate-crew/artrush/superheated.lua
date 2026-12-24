SMODS.Atlas {
	key = "wdg_artrush_blaze_cake",
	path = "phase2/gasters-pirate-crew/Artrush/blaze_cake.png",
	px = 71,
	py = 95,
}

CrissCross.WingGaster.Status{
	key = "superheated",
	atlas = "artrush_phase1",
	pos = {x=3,y=0},
	can_apply = function(self, card)
		return card.config.center.crank and card.config.center.set == "Joker"
	end,
	config = {
		cranks = 1
	},
	badge_colour = HEX("8eceff"),
	loc_vars = function(self, info_queue, card, info_queue_only)
		local data = CrissCross.WingGaster.get_status_data(card, self)
		return {vars = {data.config.cranks*data.amt,data.amt==1 and "" or "s"}}
	end,
	calculate = function(self, card, context)
		if context.setting_blind then
			local data = CrissCross.WingGaster.get_status_data(card, self)
			CrissCross.Teams.Artrush.crank(card, card, data.config.cranks*data.amt)
		end
	end,
	mechanics = {"contraptions"},
	max_level = 2,
	collection_key = true,
	crcr_credits = {
		art = "slimestuff",
		code = "slimestuff",
		team = "gasters_pirate_crew"
	},
}

CrissCross.WingGaster.SpriteStepShader{
	key = "superheated",
	path = "gasters-pirate-crew/superheated.fs"
}


CrissCross.WingGaster.Potion{ -- Burnt | Flaming Potion
	key = "blaze_cake",
	atlas = "wdg_artrush_blaze_cake",
	pos = {x = 0, y = 0},
	mechanics = {'contraptions'},
	config = {status = "crcr_wdg_s_superheated", max_highlighted = 1},
	crcr_credits = {
		art = "aikoyori",
		code = "foo54",
		team = "gasters_pirate_crew"
	},
	cauldron_colours = {HEX("712828"), HEX("ffff00"), HEX("ffc03d")}
}

SMODS.SpriteStep {
	key = "superheated",
	mechanics = {'contraptions'},
	func = function(self, image, quad, sprite)
		local shader = CrissCross.WingGaster.Shaders.superheated.shader
		love.graphics.setShader(shader)

		local card = sprite.parent or sprite.role.major
		local status = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_superheated")
		
		local w,h = quad:getTextureDimensions()
		local sw,sh = quad:getViewport()

		shader:send("offset", {w,h,sw,sh})
		shader:send("seed", card.unique_val)
		shader:send("amp", status.amt)
		shader:send("size", {sprite.scale.x,sprite.scale.y})
		shader:send("time", G.TIMERS.REAL)

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		if card and card.facing == "front" and card.ability then
			return CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_superheated")
		end
		return false
	end,
	order = 1
}