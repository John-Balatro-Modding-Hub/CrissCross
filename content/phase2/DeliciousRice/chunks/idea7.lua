local chunks = CrissCross.chunks

SMODS.Blind {
    key = "delrice_idea7",
    atlas = "delrice_blind",
    mechanics = { "chunks_alt_blinds", "delrice_imbue"},
    pos = { x = 0, y = 0 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('6615e8'),
    chunks_is_skip_blind = true,
    config = {
    },
    loc_vars = function(self)
        -- return { vars = { self.config.hand_num, localize(self.config.hand_type, "poker_hands") } }
    end,
    collection_loc_vars = function(self)
        -- return { vars = { self.config.hand_num, localize(self.config.hand_type, "poker_hands") } }
    end,
    calculate = function(self, blind, context)
        if context.before then
            for i, v in ipairs(context.scoring_hand) do
                if not v.crcr_delrice_imbues then return end
            end
            local score = G.GAME.hands[context.scoring_name].level
            if score > G.GAME.chunks_alt_score.current then
                return {
                    func = function() chunks.setScore(score) end,
                    effect = true,
                }
            end
        end
    end,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = 2 },
                { type = "shop",    score = 5 },
                { type = "cashout", dollars = 8, score = 8 },
            },
        }
    end,
}