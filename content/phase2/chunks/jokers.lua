local chunks = CrissCross.chunks

-- Broken Remote
SMODS.Joker {
    key = "chunks_broken_remote",
    unlocked = true,
    discovered = false,
    blueprint_compat = false,
    eternal_compat = false,
    perishable_compat = false,
    mechanics = { "contraptions" },
    crcr_credits = {
        art = { "j8bit" },
        code = { "j8bit" },
        team = "chunks",
    },
    rarity = 2,
    cost = 6,
    atlas = "chunks_jokers",
    pos = { x = 0, y = 0 },
    pixel_size = { w = 55, h = 88 },
    display_size = { w = 55, h = 88 },
    config = {
        extra = {
            cranks = 1,
        }
    },
    loc_vars = function(self, info_queue, card)
        local key
        if G.GAME.crcr_enabled_mechanics and G.GAME.crcr_enabled_mechanics.chunks_alt_blinds then
            key = self.key .. "_alt"
        end
        local blind = G.P_BLINDS["bl_crcr_chunks_alt_machine"]
        info_queue[#info_queue + 1] = blind
        return {
            vars = { card.ability.extra.cranks, localize { type = 'name_text', set = "Blind", key = blind.key }, colours = { blind.boss_colour or G.C.FILTER } },
            key = key
        }
    end,
    calculate = function(self, card, context)
        -- check for boss blind effect/alt blind addition
        if ((context.debuffed_hand or context.joker_main and G.GAME.blind.triggered) or (context.crcr_chunks_alt_blind_changed_score and context.crcr_chunks_score_change_amount > 0)) and not (G.GAME.blind and G.GAME.blind.name == "bl_crcr_chunks_alt_machine") then
            -- get joker position
            local joker_pos = 0
            for i, joker in ipairs(G.jokers.cards) do
                if joker == card then
                    joker_pos = i
                    break
                end
            end
            if joker_pos > 0 then
                -- crank adjacent jokers
                for i = -1, 1, 2 do
                    if joker_pos + i > 0 and joker_pos + i <= #G.jokers.cards then
                        local adjacent_joker = G.jokers.cards[joker_pos + i]
                        if adjacent_joker then
                            CrissCross.Teams.Artrush.crank(adjacent_joker, card, card.ability.extra.cranks)
                        end
                    end
                end
            end
        end
    end,
}
