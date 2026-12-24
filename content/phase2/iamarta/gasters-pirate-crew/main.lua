SMODS.Atlas {
    key = "crcr_iamarta_potions",
    path = "phase2/iamarta/gasters-pirate-crew/potions.png",
    px = 71,
    py = 95,
}

CrissCross.WingGaster.Potion{
	key = "arta_sparkling",
	atlas = "crcr_iamarta_potions",
    mechanics = {"cache"},
	config = {status = "crcr_wdg_s_arta_intangible", max_highlighted = 1},
	crcr_credits = {
		art = "iamarta",
        code = "iamarta"
	},
	cauldron_colours = {HEX("7118ff"), HEX("bba2d8"), HEX("6b696e")}
}



CrissCross.WingGaster.Status{
	key = "arta_intangible",
	atlas = "centers",
	pos = {x=2,y=1},
	prefix_config = {atlas=false},
    mechanics = {"cache"},
	can_apply = function(self, card)
		return card.config.center.set == "Default" or card.config.center.set == "Enhanced"
	end,
	config = {
		extra = {
            xblind_perlevel = 0.02,
            odds = 4
        }
	},
	badge_colour = G.C.JOKER_GREY,
	loc_vars = function(self, info_queue, card, info_queue_only)
        local status = CrissCross.WingGaster.get_status_data(card, self)
        local numerator, denominator = SMODS.get_probability_vars(card, 1, status.config.extra.odds, "crcr_arta_intangible")
		return {vars = {
            1 - (status.config.extra.xblind_perlevel * status.amt),
            status.config.extra.xblind_perlevel,
            numerator,
            denominator
        }}
	end,
	calculate = function(self, card, context)
		if context.main_scoring and context.cardarea == G.crcr_cache then
            local status = CrissCross.WingGaster.get_status_data(card, self)
            return {xblindsize = 1 - (status.config.extra.xblind_perlevel * status.amt)}
		end
	end,
    on_apply = function(self, card, levels, initial)
        local status = CrissCross.WingGaster.get_status_data(card, self)
        if not initial and SMODS.pseudorandom_probability(card, "crcr_arta_intangible", 1, status.config.extra.odds) then
            SMODS.destroy_cards(card, nil, nil, true)
        end
    end,
	max_level = 3,
	crcr_credits = {
		art = "iamarta",
        code = "iamarta"
	},
}

CrissCross.WingGaster.SpriteStepShader{
	key = "arta_intangible",
	path = "phase2/iamarta/gasters-pirate-crew/intangible.fs"
}

SMODS.SpriteStep {
	key = "arta_intangible",
	func = function(self, image, quad, sprite)
        local shader = CrissCross.WingGaster.Shaders.arta_intangible.shader
		love.graphics.setShader(shader)

        local card = sprite.parent or sprite.role.major
		local status = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_arta_intangible")

        shader:send("time", G.TIMERS.REAL)
        shader:send("amt", (status or {amt = 1}).amt)
        shader:send("ratio", {sprite.image_dims[1],sprite.image_dims[2]})
		shader:send("dims", {sprite.scale.x,sprite.scale.y})

        love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		if card and card.facing == "front" and card.ability then
			return CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_arta_intangible") or card.config.center_key == "c_crcr_wdg_potion_arta_sparkling"
		end
		return false
	end,
	order = 2
}