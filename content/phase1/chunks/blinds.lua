local chunks = CrissCross.chunks

SMODS.Atlas {
    key = "chunks_alt_blinds",
    path = "phase1/chunks/alt_blinds.png",
    frames = 21,
    atlas_table = 'ANIMATION_ATLAS',
    px = 34,
    py = 34,
}

SMODS.Atlas {
    key = "chunks_alt_stickers",
    path = "phase1/chunks/alt_stickers.png",
    px = 71,
    py = 95,
}

-- The Bat: Play 4 Straight hands
SMODS.Blind {
    key = "chunks_alt_bat",
    atlas = "chunks_alt_blinds",
    mechanics = { "chunks_alt_blinds", },
    crcr_credits = {
        art = { "j8bit" },
        code = { "wilson", "j8bit" },
        team = "chunks",
    },
    pos = { x = 0, y = 0 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('877a7a'),
    chunks_is_skip_blind = true,
    config = {
        hand_num = 4,
        hand_type = "Straight"
    },
    loc_vars = function(self)
        return { vars = { self.config.hand_num, localize(self.config.hand_type, "poker_hands") } }
    end,
    collection_loc_vars = function(self)
        return { vars = { self.config.hand_num, localize(self.config.hand_type, "poker_hands") } }
    end,
    calculate = function(self, blind, context)
        if context.before and context.scoring_name == blind.effect.hand_type then
            return {
                func = function() chunks.addScore(1) end,
                effect = true,
            }
        end
    end,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = 1 },
                { type = "shop",    score = 2 },
                { type = "cashout", dollars = 4, score = 4 },
            },
        }
    end,
    attributes = {
        "hand_type"
    }
}

-- The Mole: Play 4 Flush hands
SMODS.Blind {
    key = "chunks_alt_mole",
    atlas = "chunks_alt_blinds",
    mechanics = { "chunks_alt_blinds", },
    crcr_credits = {
        art = { "j8bit" },
        code = { "wilson", "j8bit" },
        team = "chunks",
    },
    pos = { x = 0, y = 1 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('a28866'),
    chunks_is_skip_blind = true,
    config = {
        hand_num = 4,
        hand_type = "Flush"
    },
    loc_vars = function(self)
        return { vars = { self.config.hand_num, localize(self.config.hand_type, "poker_hands") } }
    end,
    collection_loc_vars = function(self)
        return { vars = { self.config.hand_num, localize(self.config.hand_type, "poker_hands") } }
    end,
    calculate = function(self, blind, context)
        if context.before and context.scoring_name == blind.effect.hand_type then
            return {
                func = function() chunks.addScore(1) end,
                effect = true,
            }
        end
    end,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = 1 },
                { type = "shop",    score = 2 },
                { type = "cashout", dollars = 4, score = 4 },
            },
        }
    end,
    attributes = {
        "hand_type"
    }
}

-- The Justice: Play 12 unique scoring ranks
SMODS.Blind {
    key = "chunks_alt_justice",
    atlas = "chunks_alt_blinds",
    mechanics = { "chunks_alt_blinds", },
    crcr_credits = {
        art = { "j8bit" },
        code = { "wilson", "j8bit" },
        team = "chunks",
    },
    pos = { x = 0, y = 2 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('f2cf60'),
    chunks_is_skip_blind = true,
    config = {
        card_num = 12,
        ranks = {}
    },
    loc_vars = function(self)
        return { vars = { self.config.card_num } }
    end,
    collection_loc_vars = function(self)
        return { vars = { self.config.card_num } }
    end,
    calculate = function(self, blind, context)
        if context.individual and context.cardarea == G.play then
            if not context.other_card.debuff and not blind.effect.ranks[context.other_card:get_id()] then
                blind.effect.ranks[context.other_card:get_id()] = true
                return {
                    func = function() chunks.addScore(1) end,
                    effect = true,
                }
            end
        end
    end,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = 6 },
                { type = "shop",    score = 9 },
                { type = "cashout", dollars = 6, score = 12 },
            },
        }
    end,
    attributes = {
        "rank"
    }
}

-- The Box: Use 3 consumables
SMODS.Blind {
    key = "chunks_alt_box",
    atlas = "chunks_alt_blinds",
    mechanics = { "chunks_alt_blinds", },
    crcr_credits = {
        art = { "j8bit" },
        code = { "wilson", "j8bit" },
        team = "chunks",
    },
    pos = { x = 0, y = 3 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('8c968b'),
    chunks_is_skip_blind = true,
    config = {
        card_num = 3,
    },
    loc_vars = function(self)
        return { vars = { self.config.card_num } }
    end,
    collection_loc_vars = function(self)
        return { vars = { self.config.card_num } }
    end,
    calculate = function(self, blind, context)
        if context.using_consumeable then
            return {
                func = function() chunks.addScore(1) end,
                effect = true,
            }
        end
    end,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = 1 },
                { type = "shop",    score = 2 },
                { type = "cashout", dollars = 6, score = 3 },
            },
        }
    end,
    attributes = {
        "consumable"
    }
}

-- The Light: Play 3 Straight Flush hands
SMODS.Blind {
    key = "chunks_alt_light",
    atlas = "chunks_alt_blinds",
    mechanics = { "chunks_alt_blinds", },
    crcr_credits = {
        art = { "j8bit" },
        code = { "wilson", "j8bit" },
        team = "chunks",
    },
    pos = { x = 0, y = 4 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('feff88'),
    chunks_is_skip_blind = true,
    config = {
        hand_num = 3,
        hand_type = "Straight Flush"
    },
    loc_vars = function(self)
        return { vars = { self.config.hand_num, localize(self.config.hand_type, "poker_hands") } }
    end,
    collection_loc_vars = function(self)
        return { vars = { self.config.hand_num, localize(self.config.hand_type, "poker_hands") } }
    end,
    calculate = function(self, blind, context)
        if context.before and context.scoring_name == blind.effect.hand_type then
            return {
                func = function() chunks.addScore(1) end,
                effect = true,
            }
        end
    end,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = 1 },
                { type = "shop",    score = 2 },
                { type = "cashout", dollars = 6, score = 3 },
            },
        }
    end,
    attributes = {
        "hand_type"
    }
}

-- The Side: Play 15 cards with a Sticker; Stickers added to cards when Blind selected
SMODS.Blind {
    key = "chunks_alt_side",
    atlas = "chunks_alt_blinds",
    mechanics = { "chunks_alt_blinds", },
    crcr_credits = {
        art = { "j8bit" },
        code = { "wilson", "j8bit" },
        team = "chunks",
    },
    pos = { x = 0, y = 5 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('6e6c9a'),
    chunks_is_skip_blind = true,
    config = {
        card_num = 15,
    },
    loc_vars = function(self)
        local sticker = SMODS.Stickers["crcr_chunks_blindsiding"]
        return { vars = { self.config.card_num, localize { type = 'name_text', set = "Other", key = sticker.key }, colours = { sticker.badge_colour } } }
    end,
    collection_loc_vars = function(self)
        local sticker = SMODS.Stickers["crcr_chunks_blindsiding"]
        return { vars = { self.config.card_num, localize { type = 'name_text', set = "Other", key = sticker.key }, colours = { sticker.badge_colour } } }
    end,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = 5 },
                { type = "shop",    score = 10 },
                { type = "cashout", dollars = 6, score = 15 },
            },
        }
    end,
    calculate = function(self, blind, context)
        -- setting cards with stickers
        if context.setting_blind then
            for i = 1, math.min(#G.playing_cards, blind.effect.card_num) do
                local new_card = pseudorandom_element(G.playing_cards, 'crcr_chunks_side')
                while new_card.ability.crcr_chunks_blindsiding do
                    new_card = pseudorandom_element(G.playing_cards, 'crcr_chunks_side_reroll')
                end
                new_card.ability.crcr_chunks_blindsiding = true
            end
        end
        -- removing cards with stickers
        if context.blind_defeated then
            for i, playing_card in ipairs(G.playing_cards) do
                if playing_card.ability.crcr_chunks_blindsiding then
                    playing_card.ability.crcr_chunks_blindsiding = false
                end
            end
        end
        -- actually checking for stuff
        if context.debuff_hand then
            if not context.check then
                local sticker_count = 0
                for i, playing_card in ipairs(context.full_hand) do
                    --print(playing_card)
                    if playing_card.ability.crcr_chunks_blindsiding then
                        sticker_count = sticker_count + 1
                    end
                end
                --print(sticker_count)
                if sticker_count > 0 then
                    return {
                        func = function() chunks.addScore(sticker_count) end,
                        effect = true,
                    }
                end
            end
        end
    end,
}

-- The Jump: Play 4 unique poker hands
SMODS.Blind {
    key = "chunks_alt_jump",
    atlas = "chunks_alt_blinds",
    mechanics = { "chunks_alt_blinds", },
    crcr_credits = {
        art = { "j8bit" },
        code = { "wilson", "j8bit" },
        team = "chunks",
    },
    pos = { x = 0, y = 6 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('6d9fbd'),
    chunks_is_skip_blind = true,
    config = {
        hand_num = 4,
        hands = {}
    },
    calculate = function(self, blind, context)
        if context.before and not blind.effect[context.scoring_name] then
            blind.effect[context.scoring_name] = true
            return {
                func = function() chunks.addScore(1) end,
                effect = true,
            }
        end
    end,
    loc_vars = function(self)
        return { vars = { self.config.hand_num, localize("k_poker_hand") } }
    end,
    collection_loc_vars = function(self)
        return { vars = { self.config.hand_num, localize("k_poker_hand") } }
    end,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = 1 },
                { type = "shop",    score = 2 },
                { type = "cashout", dollars = 4, score = 4 },
            },
        }
    end,
    attributes = {
        "hand_type"
    }
}

-- Side Sticker
SMODS.Sticker {
    key = "chunks_blindsiding",
    atlas = "chunks_alt_stickers",
    mechanics = { "chunks_alt_blinds", },
    crcr_credits = {
        art = { "j8bit" },
        code = { "wilson", "j8bit" },
        team = "chunks",
    },
    badge_colour = HEX("6e6c9a"),
    pos = { x = 0, y = 0 },
    rate = 0,
    loc_vars = function(self, info_queue, card)
        local blind = G.P_BLINDS["bl_crcr_chunks_alt_side"]
        return { vars = { localize { type = 'name_text', set = "Blind", key = blind.key }, colours = { blind.boss_colour or G.C.FILTER } } }
    end,
}
