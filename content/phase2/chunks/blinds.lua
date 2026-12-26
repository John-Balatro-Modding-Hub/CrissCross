local chunks = CrissCross.chunks

-- The Machine: Crank 9 times
SMODS.Blind {
    key = "chunks_alt_machine",
    atlas = "chunks_alt_blinds_2",
    mechanics = { "chunks_alt_blinds", "contraptions" },
    crcr_credits = {
        art = { "j8bit" },
        code = { "j8bit" },
        team = "chunks",
    },
    pos = { x = 0, y = 0 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('908dc5'),
    chunks_is_skip_blind = true,
    config = {
        crank_count = 8,
    },
    loc_vars = function(self)
        return { vars = { self.config.crank_count } }
    end,
    collection_loc_vars = function(self)
        return { vars = { self.config.crank_count } }
    end,
    calculate = function(self, blind, context)
        if context.contraption_cranked then
            chunks.addScore(context.amount)
        end
    end,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = 3 },
                { type = "shop",    score = 6 },
                { type = "cashout", dollars = 6, score = 9 },
            },
        }
    end,
    attributes = {

    }
}

-- The Reaction: Change the level of a Status 6 times
SMODS.Blind {
    key = "chunks_alt_reaction",
    atlas = "chunks_alt_blinds_2",
    mechanics = { "chunks_alt_blinds", "wdg_status" },
    crcr_credits = {
        art = { "j8bit" },
        code = { "j8bit" },
        team = "chunks",
    },
    pos = { x = 0, y = 1 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('ed6243'),
    chunks_is_skip_blind = true,
    config = {
        status_count = 6,
    },
    loc_vars = function(self)
        return { vars = { self.config.status_count } }
    end,
    collection_loc_vars = function(self)
        return { vars = { self.config.status_count } }
    end,
    calculate = function(self, blind, context)
        if context.crcr_add_status then
            chunks.addScore(1)
        end
        if context.crcr_remove_status then
            chunks.addScore(1)
        end
    end,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = 2 },
                { type = "shop",    score = 4 },
                { type = "cashout", dollars = 6, score = 6 },
            },
        }
    end,
    attributes = {

    }
}

-- The Vaccine: Trigger an Imbued Joker 6 times
SMODS.Blind {
    key = "chunks_alt_vaccine",
    atlas = "chunks_alt_blinds_2",
    mechanics = { "chunks_alt_blinds", "delrice_imbue" },
    crcr_credits = {
        art = { "j8bit" },
        code = { "j8bit" },
        team = "chunks",
    },
    pos = { x = 0, y = 2 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('7cbfa9'),
    chunks_is_skip_blind = true,
    config = {
        trigger_count = 6,
    },
    loc_vars = function(self)
        return { vars = { self.config.trigger_count } }
    end,
    collection_loc_vars = function(self)
        local sticker = SMODS.Stickers["crcr_delrice_imbued_sticker"]
        return { vars = { self.config.trigger_count, localize { type = 'name_text', set = "Other", key = sticker.key } or "Imbued", colours = { sticker.badge_colour } } }
    end,
    calculate = function(self, blind, context)
        if context.post_trigger and (context.other_card.has_attribute and context.other_card:has_attribute("crcr_delrice_imbuing")) then
            chunks.addScore(1)
        end
    end,
    chunks_alt_score = function(self, blind)
        return {
            rewards = {
                { type = "tag",     score = 2 },
                { type = "shop",    score = 4 },
                { type = "cashout", dollars = 6, score = 6 },
            },
        }
    end,
    attributes = {
        "crcr_delrice_imbuing"
    }
}

-- The Superstition: Play scoring Imbued cards from 3 different Jokers
SMODS.Blind {
    key = "chunks_alt_superstition",
    atlas = "chunks_alt_blinds_2",
    mechanics = { "chunks_alt_blinds", "delrice_imbue" },
    crcr_credits = {
        art = { "j8bit" },
        code = { "j8bit" },
        team = "chunks",
    },
    pos = { x = 0, y = 3 },
    dollars = 0,
    mult = 0,
    boss_colour = HEX('5b235e'),
    chunks_is_skip_blind = true,
    config = {
        card_num = 3,
        used_jokers = {}
    },
    loc_vars = function(self)
        local sticker = SMODS.Stickers["crcr_delrice_imbued_sticker"]
        return { vars = { self.config.card_num, localize { type = 'name_text', set = "Other", key = sticker.key }, colours = { sticker.badge_colour } } }
    end,
    collection_loc_vars = function(self)
        local sticker = SMODS.Stickers["crcr_delrice_imbued_sticker"]
        return { vars = { self.config.card_num, localize { type = 'name_text', set = "Other", key = sticker.key }, colours = { sticker.badge_colour } } }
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
    calculate = function(self, blind, context)
        -- actually checking for stuff
        if context.debuff_hand then
            if not context.check then
                for i, playing_card in ipairs(context.scoring_hand) do
                    if playing_card.crcr_delrice_imbues then
                        for i, v in pairs(playing_card.crcr_delrice_imbues) do
                            local c = CrissCross.Developers.cheekyrotter.get_joker_by_imbue_id(i)
                            if not blind.effect.used_jokers[c] then
                                chunks.addScore(1)
                                blind.effect.used_jokers[c] = true
                            end
                        end
                    end
                end
            end
        end
    end,
    attributes = {
        "crcr_delrice_imbuing"
    }
}
