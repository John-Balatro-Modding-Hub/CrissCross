
CrissCross.WingGaster.Status{
	key = "honeyed",
	atlas = "centers",
	pos = {x=2,y=1},
	prefix_config = {atlas=false},
	can_apply = function(self, card)
		return card.config.center.set == "Default" or card.config.center.set == "Enhanced" 
	end,
	config = {
		xscv = 0.3,
		addmult = 1, -- permanent +5 mult per trigger is insane what were yall thinking
	},
	mechanics = { 'contraptions' },
	badge_colour = HEX('ca7812'),
	loc_vars = function(self, info_queue, card, info_queue_only)
        if info_queue_only then return end
		local data = CrissCross.WingGaster.get_status_data(card, self)
		return {vars = {
            data.config.xscv,
            SMODS.signed(data.config.addmult),
        }}
	end,
	crcr_credits = {
		art = {"aikoyori"},
		code = {"aikoyori"},
		team = "gasters_pirate_crew"
	},
    calculate = function (self, card, context, level)
        if context.before and context.cardarea == G.play then
            return {
                func = function ()
		            local data = CrissCross.WingGaster.get_status_data(card, self)
                    for _, cd in ipairs(context.full_hand or {}) do
                        if cd ~= card then
							SMODS.calculate_effect({
								func = function ()
                            		cd.ability.perma_mult = (cd.ability.perma_mult or 0) + data.config.addmult
								end,
								message = localize('k_upgrade_ex'),
							}, cd)
                        end
                    end
                end
            }
        end
    end,
	max_level = 1
}

CrissCross.WingGaster.SpriteStepShader{
	key = "honeyed",
	path = "gasters-pirate-crew/honeyed.fs"
}

SMODS.Atlas{
	key = "wdg_chunks_honeycomb",
	path = "phase2/gasters-pirate-crew/chunks/honeycomb.png",
	px = 240,
	py = 140,
}

SMODS.Atlas{
	key = "wdg_chunks_bee",
	path = "phase2/gasters-pirate-crew/chunks/beeblind.png",
	atlas_table = "ANIMATION_ATLAS",
	px = 34,
	py = 34,
    frames = 21
}

SMODS.SpriteStep {
	key = "honeyed",
	func = function(self, image, quad, sprite)
		local honeyed = CrissCross.WingGaster.Shaders.honeyed.shader
		love.graphics.setShader(honeyed)

		honeyed:send("time", G.TIMERS.REAL)
		honeyed:send("honeycomb", SMODS.Atlases.crcr_wdg_chunks_honeycomb.image)
		honeyed:send("ratio", {sprite.image_dims[1]/140,sprite.image_dims[2]/240})
		honeyed:send("card_pos", {sprite.T.x, sprite.T.y})

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		if card and card.facing == "front" and card.ability then
			return CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_honeyed")
		end
		return false
	end
}

local hook_scoring_stuff = SMODS.calculate_individual_effect
SMODS.calculate_individual_effect = function(effect, scored_card, key, amount, from_edition)
	local honeying = CrissCross.WingGaster.get_status_data(scored_card, "crcr_wdg_s_honeyed")
    if type(amount) == 'number' and honeying then
        amount = amount * honeying.config.xscv
    end
    return hook_scoring_stuff(effect, scored_card, key, amount, from_edition)
end


SMODS.Blind {
	key = 'wdg_chunks_the_bee',
	atlas = 'crcr_wdg_chunks_bee',
	crcr_credits = {
		art = {"azazel"},
		code = {"aikoyori"},
		team = "gasters_pirate_crew"
	},
    mechanics = { "chunks_alt_blinds", },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('fab346'),
	pos = { y = 0 },
    chunks_is_skip_blind = true,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = G.GAME.round_resets.hands + 2 },
                { type = "shop",    score = math.max(G.GAME.starting_params.play_limit, G.GAME.round_resets.hands) * 2 },
                { type = "cashout", dollars = 8, score = G.GAME.round_resets.hands * G.GAME.starting_params.play_limit - 1 },
            },
        }
    end,
    loc_vars = function(self)
        return { vars = { (G.GAME.round_resets.hands or 4) * ((G.GAME.starting_params or {}).play_limit or 5) - 1 } }
    end,
    collection_loc_vars = function(self)
        return { vars = { (G.GAME.round_resets.hands or 4) * ((G.GAME.starting_params or {}).play_limit or 5) - 1 } }
    end,
    calculate = function(self, blind, context)
        if context.before then
            return {
                func = function ()
                    for _, cd in ipairs(context.full_hand or {}) do
						SMODS.calculate_effect({
							func = function ()
								CrissCross.WingGaster.add_status{card = cd, status = "crcr_wdg_s_honeyed" } 
								CrissCross.chunks.addScore(1)
							end,
							message = localize('k_crcr_wdg_honeyed_ex'),
						}, cd)
                    end
                end,
				effect = true,
            }
        end
    end,
	
}
