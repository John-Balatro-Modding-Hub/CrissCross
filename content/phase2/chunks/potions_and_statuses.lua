local chunks = CrissCross.chunks

CrissCross.WingGaster.SpriteStepShader {
    key = "chunks_obfuscatory",
    path = "chunks/obfuscatory.fs"
}

SMODS.SpriteStep {
    key = "chunks_obfuscatory",
    order = -1,
    func = function(self, image, quad, sprite)
        local shader = CrissCross.WingGaster.Shaders.chunks_obfuscatory.shader
        love.graphics.setShader(shader)

        local card = sprite.parent or sprite.role.major

        shader:send("time", G.TIMERS.REAL)
        shader:send("seed", card.unique_val)

        love.graphics.draw(image, quad, 0, 0)
    end,
    should_apply = function(self, sprite)
        local card = sprite.parent or sprite.role.major
        return card and card.facing == "front" and card.config.center_key == "c_crcr_wdg_potion_chunks_obfuscatory"
    end
}

CrissCross.WingGaster.Potion { -- Obfuscated | Obfuscatory Potion
    key = "chunks_obfuscatory",
    atlas = "chunks_potions",
    pos = { x = 0, y = 0 },
    config = { status = "crcr_wdg_s_chunks_obfuscated", max_highlighted = 2 },
    pixel_size = { w = 43, h = 57 },
    display_size = { w = 43, h = 57 },
    crcr_credits = {
        art = "j8bit",
        code = "j8bit",
        team = "chunks"
    },
    cauldron_colours = { HEX("d4e0eb"), HEX("7a898c"), HEX("4f6367") },
    mechanics = { "chunks_alt_blinds" },
    can_use = function(self, card)
        if not G.hand or not G.hand.cards or #G.hand.cards == 0 then return false end
        local target_status = G.P_CENTERS[card.ability.status]
        local candidates = CrissCross.WingGaster.filter_table(G.hand.cards, function(item, index)
            return CrissCross.WingGaster.can_apply(item, target_status)
        end, true, true)
        return #candidates > 0
    end,
    use = function(self, card, area)
        if card.ability.status and card.ability.max_highlighted then
            ---@type CrissCross.WingGaster.StatusClass
            local target_status = G.P_CENTERS[card.ability.status]
            local candidates = CrissCross.WingGaster.filter_table(G.hand.cards, function(item, index)
                return CrissCross.WingGaster.can_apply(item, target_status)
            end, true, true)
            local targets = CrissCross.WingGaster.pseudorandom_elements(candidates, card.ability.max_highlighted,
                "crcr_wdg_s_chunks_obfuscated_select")
            if #targets > 0 then
                for _, _card in ipairs(targets) do
                    CrissCross.WingGaster.add_status {
                        card = _card,
                        status = card.ability.status,
                        amount = card.ability.level or 1
                    }
                end
            end
        end
    end,
}

CrissCross.WingGaster.Status {
    key = "chunks_obfuscated",
    atlas = "centers",
    pos = { x = 2, y = 1 },
    prefix_config = { atlas = false },
    can_apply = function(self, card)
        return card.config.center.set == "Default" or card.config.center.set == "Enhanced"
    end,
    config = {
        xscore = 1.1,
        alt_score = 1,
    },
    badge_colour = HEX("758588"),
    loc_vars = function(self, info_queue, card, info_queue_only)
        if info_queue_only then return end
        local dat = CrissCross.WingGaster.get_status_data(card, self)
        return {
            vars = {
                dat.config.xscore,
                dat.config.alt_score,
                self.max_level - 2,
                self.max_level - 1,
                self.max_level,
                localize { set = "crcr_wdg_Status", key = self.key, type = 'name_text' }
            },
        }
    end,
    calculate = function(self, card, context, level)
        -- always score
        if context.modify_scoring_hand and card == context.other_card and level >= 2 then
            return {
                add_to_hand = true
            }
        end
        -- score stuff
        if context.status_effect_main and context.cardarea == G.play and level >= 3 then
            if G.GAME and G.GAME.blind and G.GAME.blind.in_blind then
                local data = CrissCross.WingGaster.get_status_data(card, self)
                if G.GAME.blind.boss then
                    return {
                        xscore = data.config.xscore,
                        func = function()
                            CrissCross.WingGaster.remove_status { card = card, status = self.key, amount = level }
                            return true
                        end
                    }
                elseif G.GAME.blind.config.blind.chunks_is_skip_blind then
                    return {
                        message = localize { type = 'variable', key = 'a_score', vars = { data.config.alt_score } },
                        colour = G.C.PURPLE,
                        func = function()
                            chunks.addScore(data.config.alt_score)
                            CrissCross.WingGaster.remove_status { card = card, status = self.key, amount = level }
                            return true
                        end
                    }
                end
            end
        end
    end,
    max_level = 3,
    crcr_credits = {
        art = "j8bit",
        code = { "j8bit" },
        team = "chunks"
    },
    mechanics = { "chunks_alt_blinds" }
}

local no_rank_hook = SMODS.has_no_rank
SMODS.has_no_rank = function(card)
    local sdata = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_chunks_obfuscated") or nil
    if sdata then
        return true
    end
    return no_rank_hook(card)
end

local no_suit_hook = SMODS.has_no_suit
SMODS.has_no_suit = function(card)
    local sdata = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_chunks_obfuscated") or nil
    if sdata and sdata.amt > 1 then
        return true
    end
    return no_suit_hook(card)
end

CrissCross.WingGaster.SpriteStepShader {
    key = "chunks_obfuscated",
    path = "chunks/obfuscated.fs"
}

SMODS.SpriteStep {
    key = "chunks_obfuscated",
    order = 20,
    func = function(self, image, quad, sprite)
        local shader = CrissCross.WingGaster.Shaders.chunks_obfuscated.shader
        love.graphics.setShader(shader)

        local card = sprite.parent or sprite.role.major
        local status = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_chunks_obfuscated")

        shader:send("time", G.TIMERS.REAL)
        shader:send("level", status.amt)
        shader:send("seed", card.unique_val)
        shader:send("size", { sprite.scale.x, sprite.scale.y })

        love.graphics.draw(image, quad, 0, 0)
    end,
    should_apply = function(self, sprite)
        local card = sprite.parent or sprite.role.major
        return card and card.facing == "front" and
            (CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_chunks_obfuscated"))
    end
}
