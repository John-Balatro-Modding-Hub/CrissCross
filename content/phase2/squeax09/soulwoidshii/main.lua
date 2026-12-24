-- 2

-- TWO PLUS TWO IS TEN.... IN BASE FOUR! I'M FINE!
SMODS.Joker {
    key = "sqx_neurotoxin",
    atlas = "sqx_p2_jokers",
    pos = { x = 0, y = 1 },
    cost = 5,
    rarity = 1,
    config = {
        extra = { inject_perc = 0 }
    },
    mechanics = { "inject", "atypical_operation" },
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    loc_vars = function(self, q, card)
        card.ability.extra.inject_perc = math.floor(Base10_to_BaseB(tonumber(os.date("%H" .. "%M")), 4) / 5000) / 100
		return {
			vars = { G.GAME and (card.ability.extra.inject_perc * 100) or 0 },
		}
	end,
	calculate = function(self, card, context)
        if context.joker_main then
            card.ability.extra.inject_perc = math.floor(Base10_to_BaseB(tonumber(os.date("%H" .. "%M")), 4) / 5000) / 100
            return {
                crcr_sqx_inject = card.ability.extra.inject_perc,
                from = {"hand_chips", hand_chips},
                to = {"mult", mult}
            }
        end
    end,
}

SMODS.Joker {
    key = "sqx_16bits_seq",
    atlas = "sqx_p2_jokers",
    pos = { x = 2, y = 0 },
    cost = 3,
    rarity = 1,
    config = {
        extra = { inject_perc = 0 }
    },
    mechanics = { "inject", "atypical_operation" },
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    loc_vars = function(self, q, card)
        card.ability.extra.inject_perc = 1 + (Base10_to_BaseB((G.hand and #G.hand.cards or 0), 16) / 100)
		return {
			vars = { G.GAME and (card.ability.extra.inject_perc * 100) or 0 },
		}
	end,
	calculate = function(self, card, context)
        if context.initial_scoring_step then
            card.ability.extra.inject_perc = 1 + (Base10_to_BaseB((G.hand and #G.hand.cards or 0), 16) / 100)
            return {
                crcr_sqx_inject = card.ability.extra.inject_perc,
                from = {"hand_chips", hand_chips},
                to = {"hand_chips", hand_chips},
            }
        end
    end,
}