SMODS.Joker {
    key = "artrush_radium_clock",

    atlas = "crcr_artrush_phase2_radium_clock",
    pos = { x = 0, y = 0 },
    rarity = 2,
    cost = 6,

    sprite_args = {
        states = {
            ["0"] = {
                start_pos = { x = 0, y = 0 },
                frames = 1
            },
            ["1"] = {
                start_pos = { x = 1, y = 0 },
                frames = 1,
            },
            ["2"] = {
                start_pos = { x = 2, y = 0 },
                frames = 1,
            },
            ["3"] = {
                start_pos = { x = 0, y = 1 },
                frames = 1,
            },
            ["4"] = {
                start_pos = { x = 1, y = 1 },
                frames = 1,
            },
            ["5"] = {
                start_pos = { x = 2, y = 1 },
                frames = 1,
            },
        },
        default_state = "0"
    },

    config = {
        contraption = true,
        extra = {
            x = 0,
            y = 1,
        }
    },

    eternal_compat = true,
    blueprint_compat = true,
    perishable_compat = false,

    mechanics = { "contraptions", "inject" },
    attributes = { "c_to_m" },
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },

    loc_vars = function(self, q, card)
		return {
			vars = { card.ability.extra.x * 60, card.ability.extra.y, 2 * card.ability.extra.x * 60 * card.ability.extra.y * 3.1415926535 / 180 + 1 },
		}
	end,
	calculate = function(self, card, context)
	    if context.joker_main then
			return {
                crcr_sqx_inject = (2 * card.ability.extra.x * 60 * card.ability.extra.y * 3.1415926535 / 180 + 1) / 100,
                from = {"hand_chips", hand_chips},
                to = {"mult", mult}
            }
        end
    end,
    crank = function(self, card, source)
        G.E_MANAGER:add_event(Event({
            func = function()
                card.ability.extra.x = card.ability.extra.x + 1
                if card.ability.extra.x >= 6 then
                    card.ability.extra.x = card.ability.extra.x - 6
                    card.ability.extra.y = card.ability.extra.y + 1
                end
                card:set_sprite_state(card.ability.extra.x .. "")
                return true
            end
        }))
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}
