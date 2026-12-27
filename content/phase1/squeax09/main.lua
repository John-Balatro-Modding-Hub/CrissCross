

loc_colour()
G.C.SQX_INJECT_BLUE = HEX('00bbff')
G.C.SQX_INJECT_ORANGE = HEX('ffaf00')

SMODS.Gradient {
    key = "sqx_inject_gradient",
    colours = {
        G.C.SQX_INJECT_BLUE,
        G.C.SQX_INJECT_ORANGE
    },
    cycle = 4,
    update = update_exp_colour,
}

G.ARGS.LOC_COLOURS["inject_blue"] = G.C.SQX_INJECT_BLUE
G.ARGS.LOC_COLOURS["inject_orange"] = G.C.SQX_INJECT_ORANGE
G.ARGS.LOC_COLOURS["inject_gradient"] = SMODS.Gradients.crcr_sqx_inject_gradient

-- extra attributes i added
local attributes = {
    "c_to_m", -- chips to mult inject
    "m_to_c", -- vice versa
    "inject_manip",
    --[[
        Does one or more of the following:
        - Influences the amount of % transferred in total
        - Affects the amount taken away or added while still maintaining the intended total
    ]]
    "inject_outlier", -- >100% or <0% Inject
}

for i, attr in ipairs(attributes) do 
    SMODS.Attribute({
        key = attr
    })
end

for i=1, 2 do
	SMODS.Sound({
        key = "sqx_p2editor_blip_" .. i,
        path = "/squeax09/portal_2_ed_" .. i .. ".ogg",
        pitch = 1.2
    })
end

SMODS.Atlas {
    key = "gabby",
    path = "phase1/squeax09/gabby.png",
    px = 147,
    py = 95,
}

SMODS.Atlas {
    key = "sqx_p1_jokers",
    path = "phase1/squeax09/sqx_p1_jkr.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
	key = "sqx_p1_blinds",
	atlas_table = 'ANIMATION_ATLAS',
	frames = 21,
	px = 34,
	py = 34,
	path = "phase1/squeax09/sqx_p1_blind.png",
}

SMODS.Atlas {
    key = "tiq_skip",
    path = "phase1/squeax09/sqx_tiq_skip.png",
    px = 127,
    py = 122,
}


CrissCross.Developer {
    name = "squeax09",
    colour = HEX("c551bd"),

    atlas = "crcr_gabby",
    pos = { x = 0, y = 0 },
    pixel_size = { w = 147, h = 95 },
    display_size = { w = 147, h = 95 },
    credit_overrides = {
        w = (G.CARD_W / 1.25) * 2.07,
    },
    loc_vars = function(self, q, card)
        local s = G.TILESCALE*G.TILESIZE*2
		return {
			vars = {
                elements = {
                    SMODS.create_sprite(0, 0, 127/s, 122/s, "crcr_tiq_skip", { x = 0, y = 0 })
                }
            },
		}
	end,
}

CrissCross.Mechanic {
    key = "inject",
    atlas = "sqx_p1_jokers",
    colour = SMODS.Gradients.crcr_sqx_inject_gradient,
    pos = { x = 2, y = 1 },
    soul_pos = { x = 3, y = 1 },
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
}


-- Jokers

SMODS.Joker {
    key = "sqx_hopeful",
    atlas = "sqx_p1_jokers",
    pos = { x = 0, y = 0 },
    pixel_size = {w = 71, h = 67},
    cost = 7,
    rarity = 2,
    config = {
        extra = { chips_base = 11, inject_perc = .8, chips = 0 }, -- The Eleventh Hour
    },
    mechanics = { "inject" },
    attributes = { "c_to_m" }, 
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    loc_vars = function(self, q, card)
        card.ability.extra.chips = card.ability.extra.chips_base * (G.GAME and (G.GAME.round_resets.hands - G.GAME.current_round.hands_left) or 0)
		return {
			vars = { card.ability.extra.chips_base, (card.ability.extra.inject_perc * 100), card.ability.extra.chips},
		}
	end,
	calculate = function(self, card, context)
        if context.joker_main then
            card.ability.extra.chips = card.ability.extra.chips_base * (G.GAME.round_resets.hands - G.GAME.current_round.hands_left)
            local ret = {
                chips = card.ability.extra.chips
            }
            if G.GAME.current_round.hands_left == 0 then
                ret = {
                    chips = card.ability.extra.chips,
                    crcr_sqx_inject = card.ability.extra.inject_perc,
                    from = {"hand_chips", hand_chips},
                    to = {"mult", mult}
                }
            end
            return ret
        end
    end,
}

SMODS.Joker {
    key = "sqx_pdv",
    atlas = "sqx_p1_jokers",
    pos = { x = 1, y = 0 },
    soul_pos = { x = 2, y = 0 },
    cost = 4,
    rarity = 1,
    config = {},
    mechanics = { "inject" },
    attributes = { "inject_manip" }, 
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    loc_vars = function(self, q, card)
	end,
	calculate = function(self, card, context)
    end,
}

-- Credit to Haya i think for this one

local funny_str = "!\"#$%&'()+-*,./\\:;<=>?[]^_~"
local font_cache = {}
SMODS.DynaTextEffect {
    key = "sqx_glitching",
    func = function(dynatext, index, letter)
        if not letter.normal_letter then
            letter.normal_letter = letter.letter
        end
        local st = pseudorandom('skip_' .. index, 1, #funny_str)
        local rnd = string.sub(funny_str, st, st + 1)
        font_cache[dynatext.font.key or dynatext.font.file] = font_cache[dynatext.font.key or dynatext.font.file] or {}
        font_cache[dynatext.font.key or dynatext.font.file][rnd] = font_cache[dynatext.font.key or dynatext.font.file]
            [rnd] or love.graphics.newText(dynatext.font.FONT, rnd)
        --print(rnd)
        letter.letter = font_cache[dynatext.font.key or dynatext.font.file][rnd]
    end
}


SMODS.Joker {
    key = "sqx_faulty_judgement",
    atlas = "sqx_p1_jokers",
    pos = { x = 3, y = 0 },
    cost = 3,
    rarity = 1,
    config = {
        extra = { inject_perc = .5, mult = 1 }, 
    },
    mechanics = { "inject" },
    attributes = { "m_to_c" }, 
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    loc_vars = function(self, q, card)
		return {
			vars = { (card.ability.extra.inject_perc * 100), card.ability.extra.mult},
		}
	end,
	calculate = function(self, card, context)
        if context.initial_scoring_step then
            card.ability.extra.inject_perc = pseudorandom('crcr_sqx_faulty_judgement', .15, 2.00)
            return {
                crcr_sqx_inject = card.ability.extra.inject_perc,
                from = {"mult", mult},
                to = {"hand_chips", hand_chips}
            }
        end
        if context.joker_main then
            return {
                mult = card.ability.extra.mult
            }
        end
    end,
}

SMODS.Joker {
    key = "sqx_timecard",
    atlas = "sqx_p1_jokers",
    pos = { x = 0, y = 1 },
    cost = 9,
    rarity = 3,
    config = {
        extra = { inject_perc = 1.5, rank = "2" }, 
    },
    mechanics = { "inject" },
    attributes = { "c_to_m", "inject_outlier" }, 
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    loc_vars = function(self, q, card)
        card.ability.extra.rank = tonumber(os.date("%I"))
        local ret = ""
        if card.ability.extra.rank > 10 then
            if card.ability.extra.rank > 11 then
                ret = "Queen"
            else
                ret = "Jack"
            end
        else
            ret = card.ability.extra.rank
        end
		return {
			vars = { (card.ability.extra.inject_perc * 100), ret },
		}
	end,
	calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            card.ability.extra.rank = tonumber(os.date("%I"))
            if context.other_card:get_id() == card.ability.extra.rank then
                return {
                    crcr_sqx_inject = card.ability.extra.inject_perc,
                    from = {"mult", mult},
                    to = {"hand_chips", hand_chips}
                }
            end
        end
    end,
}

SMODS.Joker {
    key = "sqx_double_esp",
    atlas = "sqx_p1_jokers",
    pos = { x = 1, y = 1 },
    cost = 6,
    rarity = 2,
    config = {
        extra = { inject_perc = 1, inject_perc_reduce = 0.2 }, 
    },
    mechanics = { "inject" },
    attributes = { "m_to_c", "food", "skip" }, 
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    loc_vars = function(self, q, card)
		return {
			vars = { (card.ability.extra.inject_perc * 100), (card.ability.extra.inject_perc_reduce * 100)},
		}
	end,
	calculate = function(self, card, context)
        if context.setting_blind and not context.blueprint and not context.blind.boss then
            card.ability.extra.inject_perc = card.ability.extra.inject_perc - card.ability.extra.inject_perc_reduce
            if card.ability.extra.inject_perc <= 0 then
				G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound('tarot1')
                        card.T.r = -0.2
                        card:juice_up(0.3, 0.4)
                        card.states.drag.is = true
                        card.children.center.pinch.x = true
                        G.E_MANAGER:add_event(Event({
                            trigger = 'after',
                            delay = 0.3,
                            blockable = false,
                            func = function()
                                card:remove()
                                return true
                            end
                        }))
                        return true
                    end
                }))
				return {
                    message = "Drank!",
                    colour = SMODS.Gradients.crcr_sqx_inject_gradient
                }
			else
				return {
                    message = "-" .. (card.ability.extra.inject_perc_reduce * 100) .. "% Inject",
                    colour = SMODS.Gradients.crcr_sqx_inject_gradient
                }
			end
        end
        if context.individual and context.cardarea == G.play then
            return {
                crcr_sqx_inject = card.ability.extra.inject_perc,
                from = {"hand_chips", hand_chips},
                to = {"mult", mult}
            }
        end
    end,
}

-- Blinds

SMODS.Blind {
	key = 'sqx_lie',
	atlas = 'sqx_p1_blinds',
	pos = { x = 0, y = 0 },
    mechanics = { "inject" },
	dollars = 5,
	mult = 2,
	boss = { min = 5 },
	boss_colour = HEX('cecece'), 
    calculate = function(self, blind, context)
        if blind.disabled then return end

        if context.modify_hand then

            -- hardcoded this one as i cba but it should be fine now
            blind.triggered = true

            local crcr_sqx_inject_mix = false

            local new_blind_total = G.GAME.blind.chips + (hand_chips * 0.9)
            hand_chips = mod_chips(hand_chips * 0.1)
            G.GAME.blind.chips = new_blind_total
            G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
            G.GAME.blind.role.major.role.major.UIRoot.children[2].children[2].children[2].children[2].children[3]:juice_up()
            
            G.E_MANAGER:add_event(Event({
                trigger = "immediate",
                func = function()
                    play_sound("crcr_sqx_p2editor_blip_1")
                    ease_colour(G.C.UI_CHIPS, mix_colours(G.C.SQX_INJECT_BLUE, G.C.UI_CHIPS, .9))
                    ease_colour(G.C.DYN_UI.MAIN, mix_colours(G.C.SQX_INJECT_ORANGE, G.C.DYN_UI.MAIN, .9))
                    ease_background_colour{new_colour = mix_colours(G.C.SQX_INJECT_ORANGE, G.C.DYN_UI.MAIN, .9), special_colour = darken(mix_colours(G.C.SQX_INJECT_ORANGE, G.C.DYN_UI.MAIN, .9), 0.2), contrast = 1.5}

                
                    if not crcr_sqx_inject_mix then
                        crcr_sqx_inject_mix = true
                        G.E_MANAGER:add_event(Event({
                            trigger = "after",
                            blockable = false,
                            blocking = false,
                            delay = 5.9,
                            func = function()
                                
                                ease_colour(G.C.UI_CHIPS, G.C.BLUE, 2)
                                ease_background_colour_blind(nil, 'bl_crcr_sqx_lie')

                                crcr_sqx_inject_mix = false
                                return true
                            end,
                        }))
                    end
                    return true
                end,
            }))

            return {
                func = function()
                    blind:wiggle()
                end
            }
        end
    end
}
