SMODS.Atlas {
    key = "crcr_iamarta_contraptions",
    path = "phase2/iamarta/artrush/contraptions.png",
    px = 71,
    py = 95,
}

SMODS.Joker {
    key = "arta_printing",
    atlas = "crcr_iamarta_contraptions",
    rarity = 1,
    cost = 6,
    gear_pos = {0.5, 0},
    mechanics = {"contraptions", "cache"},
    attributes = {"generation"},
    crcr_credits = {
        code = "iamarta",
        art = "iamarta"
    },
    blueprint_compat = true,
    config = {
        contraption = true
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { localize((G.GAME.current_round.crcr_arta_printing_card or {}).rank or "Ace", "ranks"), localize((G.GAME.current_round.crcr_arta_printing_card or {}).suit or "Spades", "suits_plural") } }
    end,
    crank = function(self, card, source)
        if #G.crcr_cache.cards < G.crcr_cache.config.card_limit then
            local other_card = SMODS.create_card({
                set = "Playing Card",
                no_edition = true,
                rank = G.GAME.current_round.crcr_arta_printing_card.rank,
                suit = G.GAME.current_round.crcr_arta_printing_card.suit,
                enhanced_poll = 1
            })
            G.crcr_cache:emplace(other_card)
            play_sound("card1")
        end
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

local function reset_crcr_arta_printing()
    G.GAME.current_round.crcr_arta_printing_card = {rank = pseudorandom_element(SMODS.Ranks, "crcr_arta_printing"..G.GAME.round_resets.ante).key, suit = pseudorandom_element(SMODS.Suits, "crcr_arta_printing"..G.GAME.round_resets.ante).key}
end

local crisscross_reset_game_globals_ref = CrissCross.reset_game_globals
function CrissCross.reset_game_globals (...)
	local ret = crisscross_reset_game_globals_ref(...)
	reset_crcr_arta_printing()
	return ret
end