CrissCross.WingGaster.Status {
	key = "weighted",
	atlas = "crcr_Dice",
	pos = { x = 5, y = 0 },
	can_apply = function(self, card)
		return card.config.center.set == "crcr_Die"
	end,
	collection_key = true,
	badge_colour = CrissCross.Dice.C.Die,
	loc_vars = function(self, info_queue, card, info_queue_only)
		if info_queue_only then return end
		local status = CrissCross.WingGaster.get_status_data(card, self)
		local odds = { 2, 5, 10 }
		return { vars = { odds[status.amt] or 10 } }
	end,
	crcr_credits = {
		art = { "GhostSalt" },
		code = { "GhostSalt" }
	},
	mechanics = { "dice", "wdg_status" },
	max_level = 3,
	crcr_on_die_in_collection = true
}

CrissCross.WingGaster.SpriteStepShader {
	key = "weighted",
	path = "phase2/GhostSalt/crcr_weighted.fs"
}

SMODS.SpriteStep {
	key = "weighted",
	order = -1,
	func = function(self, image, quad, sprite)
		local weighted_shader = CrissCross.WingGaster.Shaders.weighted.shader
		love.graphics.setShader(weighted_shader)

		local card = sprite.parent or sprite.role.major
		local status = card.crcr_die_weighted_selected or CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_weighted") or 0

		local sw, sh = quad:getViewport()
		weighted_shader:send("time", G.TIMERS.REAL)
		weighted_shader:send("level", status.amt)
		weighted_shader:send("ratio", { sprite.image_dims[1], sprite.image_dims[2] })
		weighted_shader:send("dims", { sprite.scale.x, sprite.scale.y })
		weighted_shader:send("offset", { sw, sh })

		love.graphics.draw(image, quad, 0, 0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		return card and card.facing == "front" and (CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_weighted") or card.crcr_die_weighted_selected)
	end
}
