CrissCross.Team {
    name = "Artrush",
    colour = HEX "9d79d8",
    credit_rows = { 3 },
}

CrissCross.Developer {
    name = "pangaea47",
    team = "Artrush",
    colour = HEX "fffbcd",
    text_effect = "crcr_argel_credits",
    atlas = "crcr_artrush_credits",
    pos = { x = 0, y = 0 },
}

SMODS.DynaTextEffect {
	key = "argel_credits",
	func = function(dynatext, index, letter)
		letter.offset.y = math.min(0, math.sin((G.TIMERS.REAL + index * 0.5) * 4) * 15)
	end,
}

CrissCross.Developer {
    name = "notmario",
    team = "Artrush",
    colour = SMODS.Gradient {
        key = "fac_notmario_gradient",
        colours = {
            HEX("d64ef4"),
            HEX("ff6868")
        }
    },
    text_effect = "crcr_mf_credits",
    atlas = "crcr_artrush_credits",
    pos = { x = 1, y = 0 },

    calculate = function(self, context)
        if context.end_of_round and context.main_eval and context.beat_boss then
            if G.GAME.crcr_artrush_eoa_hand_size then
                G.hand:change_size(G.GAME.crcr_artrush_eoa_hand_size)
                G.GAME.crcr_artrush_eoa_hand_size = nil
            end
            if G.GAME.crcr_artrush_eoa_c_slot then
                G.consumeables:change_size(G.GAME.crcr_artrush_eoa_c_slot)
                G.GAME.crcr_artrush_eoa_c_slot = nil
            end
        end
    end
}

SMODS.DynaTextEffect {
	key = "mf_credits",
	func = function(dynatext, index, letter)
		letter.offset.y = math.sin((G.TIMERS.REAL + index * 0.5) * 4) * 15
	end,
}

local function draw_letter(letter, self)
    local real_pop_in = self.config.min_cycle_time == 0 and 1 or letter.pop_in
    local _shadow_norm = self.ARGS.draw_shadow_norm
    _shadow_norm.x, _shadow_norm.y =
        self.shadow_parrallax.x/math.sqrt(self.shadow_parrallax.y*self.shadow_parrallax.y + self.shadow_parrallax.x*self.shadow_parrallax.x)*self.font.FONTSCALE/G.TILESIZE,
        self.shadow_parrallax.y/math.sqrt(self.shadow_parrallax.y*self.shadow_parrallax.y + self.shadow_parrallax.x*self.shadow_parrallax.x)*self.font.FONTSCALE/G.TILESIZE
    love.graphics.draw(
        letter.letter,
        0.5*(letter.dims.x - letter.offset.x)*self.font.FONTSCALE/G.TILESIZE + _shadow_norm.x,
        0.5*(letter.dims.y - letter.offset.y)*self.font.FONTSCALE/G.TILESIZE + _shadow_norm.y,
        letter.r or 0,
        real_pop_in*letter.scale*self.scale*self.font.FONTSCALE/G.TILESIZE,
        real_pop_in*letter.scale*self.scale*self.font.FONTSCALE/G.TILESIZE,
        0.5*letter.dims.x/(self.scale),
        0.5*letter.dims.y/(self.scale)
    )
end

SMODS.Shader{
    key = "artrush_lusha_text",
    path = "artrush/lusha_text.fs",
}

SMODS.DynaTextEffect{
    key = "lusha_credits",
    func = function(dynatext, index, letter)
		letter.offset.x = math.sin((G.TIMERS.REAL) * 1.0) * 15 * (index - 3)
	end,
    draw_letter = function(self, _, letter)
        G.SHADERS.crcr_artrush_lusha_text:send("real_time", G.TIMERS.REAL)
        love.graphics.setShader(G.SHADERS.crcr_artrush_lusha_text)
        draw_letter(letter, self)
        love.graphics.setShader()
    end
}

CrissCross.Developer {
    name = "Lusha",
    team = "Artrush",
    colour = HEX "f35555",
    text_effect = "crcr_lusha_credits",
    atlas = "crcr_artrush_credits",
    pos = { x = 2, y = 0 },

    click = function(...)
        love.system.openURL("https://lushabun.carrd.co/")
    end
}
