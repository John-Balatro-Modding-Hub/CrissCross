local chunks = CrissCross.chunks

SMODS.Consumable {
    set = "Wrench",
    name = "chunks_combat_wrench",
    key = "chunks_combat_wrench",
    pos = { x = 0, y = 0 },
    soul_pos = { x = 1, y = 0 },
    config = {
        extra = {
            cranks = 2,
            xblindsize = 0.9,
            alt_blind_score = 2.0
        }
    },
    atlas = "chunks_wrenches",
    mechanics = { "contraptions", "chunks_alt_blinds" },
    attributes = { "joker", },
    crcr_credits = {
        art = { "j8bit" },
        code = { "j8bit" },
        team = "chunks",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.cranks, number_format(card.ability.extra.xblindsize), card.ability.extra.alt_blind_score, } }
    end,
    can_use = function(self, card)
        return G.GAME and G.GAME.blind and G.GAME.blind.in_blind and
            (G.GAME.blind.boss or G.GAME.blind.config.blind.chunks_is_skip_blind)
    end,
    use = function(self, card)
        -- crank random contraption
        local contraptions = {}
        for _, other_card in ipairs(G.jokers.cards) do
            if other_card.ability.contraption then
                contraptions[#contraptions + 1] = other_card
            end
        end
        if #contraptions > 0 then
            local other_card = pseudorandom_element(contraptions, "chunks_combat_wrench")
            CrissCross.Teams.Artrush.crank(other_card, card, card.ability.extra.cranks)
        end
        -- reduce/add score
        if G.GAME and G.GAME.blind and G.GAME.blind.in_blind then
            if G.GAME.blind.boss then
                G.E_MANAGER:add_event(Event({
                    trigger = 'immediate',
                    func = (function()
                        G.GAME.blind.chips = math.floor(G.GAME.blind.chips -
                            G.GAME.blind.chips * math.max(1.0 - card.ability.extra.xblindsize, 0.0))
                        G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
                        SMODS.juice_up_blind()
                        play_sound('tarot2', 1, 0.4)
                        return true
                    end)
                }))
            elseif G.GAME.blind.config.blind.chunks_is_skip_blind then
                G.E_MANAGER:add_event(Event({
                    trigger = 'immediate',
                    func = (function()
                        chunks.addScore(card.ability.extra.alt_blind_score)
                        SMODS.juice_up_blind()
                        play_sound('tarot2', 1, 0.4)
                        return true
                    end)
                }))
            end
            SMODS.juice_up_blind()
        end
    end,
    in_pool = function(self, args)
        return true
    end,
}
