
--#region Shocked

SMODS.Atlas {
	key = "wdg_artrush_taser",
	path = "phase2/gasters-pirate-crew/Artrush/taser.png",
    atlas_table = "ANIMATION_ATLAS",
	px = 71,
	py = 95,
    frames = 4,
}

CrissCross.WingGaster.Potion{
	key = "taser",
	atlas = "wdg_artrush_taser",
	config = {status = "crcr_wdg_s_shocked", max_highlighted = 1},
    mechanics = { "contraptions", "wdg_status" },
	crcr_credits = {
		art = "aikoyori",
		code = "foo54",
		team = "gasters_pirate_crew"
	},
	cauldron_colours = {HEX("ffff00"), HEX("FFaa00"), HEX("ffbb12")}
}


CrissCross.WingGaster.SpriteStepShader{
	key = "shocked",
	path = "gasters-pirate-crew/shocked.fs"
}


SMODS.SpriteStep {
	key = "shocked",
	func = function(self, image, quad, sprite)
		local card = sprite.parent or sprite.role.major or {}
		local status = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_shocked")
		local shocked_shader = CrissCross.WingGaster.Shaders.shocked.shader
		love.graphics.setShader(shocked_shader)

		shocked_shader:send("time", G.TIMERS.REAL)
		-- these are used so cards don't flash at the same time (it would look kinda bad)
		-- instead of adding a random value to the card i just use x, y pos
		shocked_shader:send("card_x", (card.T or {x = 0}).x)
		shocked_shader:send("card_y", (card.T or {x = 0}).y)

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		if card and card.facing == "front" and card.ability then
			return CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_shocked")
		end
		return false
	end
}

CrissCross.WingGaster.Status{
	key = "shocked",
	atlas = "Joker",
	prefix_config = {atlas=false},
	can_apply = function(self, card)
		return card.config.center.set == "Joker"
	end,
    mechanics = { "contraptions", "wdg_status" },
	config = {
	},
	loc_vars = function (self, info_queue, card, info_queue_only)
		if info_queue_only then return end
		return {
			vars = {
				colours = {
					(card.wdg_status_collection or card.fake_card) and G.C.UI.TEXT_LIGHT or G.C.UI.TEXT_DARK
				}
			}

		}
	end,
	badge_colour = HEX("ffff00"),
	calculate = function (self, card, context, level)
		if context.post_trigger and card.area and card.area.cards then
			return {
				func = function ()
					local ind = CrissCross.WingGaster.find_index_in_table(card.area.cards, card)
					if card.area.cards[ind + 1] then
						CrissCross.Teams.Artrush.crank(card.area.cards[ind + 1], card, 1)
					end
				end
			}
		end
	end,
	max_level = 1,
	crcr_credits = {
		art = "aikoyori",
		code = {"aikoyori"},
		team = "gasters_pirate_crew"
	},
}

--#endregion
