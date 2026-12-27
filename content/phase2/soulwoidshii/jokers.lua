SMODS.Atlas {
    key = "atypical2",
    path = "phase2/soulwoidshii/jokerorjokersizedthings.png",
    px = 71,
    py = 95,
}
-- Injection/Dejection based
SMODS.Joker {
    key = "fefeta",
    pos = { x = 1, y = 0 },
    atlas = "crcr_atypical2",
    pronouns = 'she_her',
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 6,
    config = { extra = { deject = 0.333 }, },
    mechanics = { "atypical_operation", "inject" },
    attributes = { "m_to_c" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.deject*100, } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            local id = context.other_card:get_id()
            if (id%3 == 0) then
                return {
                    chips = card.ability.extra.chips,
                    crcr_soulwoidshii_deject = card.ability.extra.deject,
                    from = {"mult", mult},
                    to = {"hand_chips", hand_chips}
                }
            end
        end
    end
}
is_big = is_big or function(x)
    return type(x) == "number"
end
is_number = is_number or function(x)
    return type(x) == "number" or is_big(x)
end
function gather_values(card)
    local total = {}
    for ability_key, value in pairs(card.ability) do
        if (
            is_number(value)
            and ability_key ~= "order"
        ) then
            total[#total+1] = value
        elseif type(value) == "table" then
            for i, v in ipairs(gather_values({ability = value})) do
                total[#total+1] = v
            end
        end
    end
    return total
end
SMODS.Joker {
    key = "sassacre",
    pos = { x = 0, y = 1 },
    atlas = "crcr_atypical2",
    pronouns = 'he_him',
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 4,
    -- no value manip in the halls
    config = { extra = { }, },
    mechanics = { "atypical_operation", "inject" },
    attributes = { "c_to_m" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        local abilities_tabs = {}
        local abilities_numbers = {}
        if G.jokers and G.jokers.cards then
            for _, maul in ipairs(G.jokers.cards) do
                abilities_tabs[#abilities_tabs+1] = gather_values(maul)
            end
            for _, t in ipairs(abilities_tabs) do
                for _, v in ipairs(t) do
                    if v < 100 then
                        abilities_numbers[#abilities_numbers+1] = v
                    end
                end
            end
        end
        if abilities_numbers[1] == nil then
            abilities_numbers[1] = 0
        end
        local inject_amount = abilities_numbers[1]
        for _, v in ipairs(abilities_numbers) do
            if v > inject_amount then
                inject_amount = v
            end
        end
        return { vars = { 100, inject_amount } }
    end,
    calculate = function(self, card, context)
            if context.joker_main then
            local abilities_tabs = {}
            local abilities_numbers = {}
            if G.jokers and G.jokers.cards then
                for _, maul in ipairs(G.jokers.cards) do
                    abilities_tabs[#abilities_tabs+1] = gather_values(maul)
                end
                for _, t in ipairs(abilities_tabs) do
                    for _, v in ipairs(t) do
                        if v < 100 then
                            abilities_numbers[#abilities_numbers+1] = v
                        end
                    end
                end
            end
            if abilities_numbers[1] == nil then
                abilities_numbers[1] = 0
            end
            local inject_amount = abilities_numbers[1]
            for _, v in ipairs(abilities_numbers) do
                if v > inject_amount then
                    inject_amount = v
                end
            end
            inject_amount = inject_amount/100
            return {
                chips = card.ability.extra.chips,
                crcr_sqx_inject = inject_amount,
                from = {"hand_chips", hand_chips},
                to = {"mult", mult}
            }
        end
    end
}
-- this has a Operation that does something Atypical from it's kind,, so it's kinda Atypical Operation
SMODS.Joker {
    key = "scratch",
    pos = { x = 1, y = 1 },
    atlas = "crcr_atypical2",
    pronouns = 'he_him',
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 6,
    config = { extra = { inject = 0.413 }, },
    mechanics = { "atypical_operation", "inject" },
    attributes = { "m_to_c" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.inject*100, } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local oldmult = mult
            SMODS.calculate_effect(
            {
                card = card,
                chips = card.ability.extra.chips,
                crcr_sqx_inject = card.ability.extra.inject,
                from = {"mult", mult},
                to = {"hand_chips", hand_chips}
            })
            mult = mod_mult(oldmult)
        end
    end
}
-- Hat Based
-- Chainsaw - Start Cut and Idle.wav by Stefan021 -- https://freesound.org/s/431741/ -- License: Creative Commons 0
SMODS.Sound({
    key = "hatchipped",
    path = "/phase2/soulwoidshii/hatchipped.ogg",
})
SMODS.Joker {
    key = "hatchipper",
    pos = { x = 2, y = 0 },
    atlas = "crcr_atypical2",
    pronouns = 'he_him',
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 6,
    config = { extra = { one = 1, log = 5, hats_chipped = 0 }, },
    mechanics = { "atypical_operation", "hats" },
    attributes = { }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        local xmult = card.ability.extra.one+card.ability.extra.hats_chipped > 0 and card.ability.extra.one+math.log(card.ability.extra.one+card.ability.extra.hats_chipped, card.ability.extra.log) or card.ability.extra.one
        return { vars = { card.ability.extra.one, card.ability.extra.log, xmult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            if card.ability.crcr_hats then
                for i, v in ipairs(card.ability.crcr_hats) do
                    card.ability.extra.hats_chipped = card.ability.extra.hats_chipped+1
                    SMODS.Stickers[v]:apply(card, false)
                    play_sound("crcr_hatchipped")
                end
            end
            return {
                xmult = card.ability.extra.one+card.ability.extra.hats_chipped > 0 and card.ability.extra.one+math.log(card.ability.extra.one+card.ability.extra.hats_chipped, card.ability.extra.log) or card.ability.extra.one
            }
        end
        -- bodge for checking if a hat was given to it
        if context.using_consumeable then
            if card.ability.crcr_hats then
                for i, v in ipairs(card.ability.crcr_hats) do
                    card.ability.extra.hats_chipped = card.ability.extra.hats_chipped+1
                    SMODS.Stickers[v]:apply(card, false)
                    play_sound("crcr_hatchipped")
                end
            end
        end
    end
}
-- key based (real!)
SMODS.Joker {
    key = "lockeddoors",
    pos = { x = 3, y = 0 },
    atlas = "crcr_atypical2",
    pronouns = 'it_its',
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 6,
    config = { extra = { one = 1, log = 2 }, },
    mechanics = { "atypical_operation", "keys" },
    attributes = { }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        local logged = G.GAME.crisscross_keys and #G.GAME.crisscross_keys or 0
        local xchips = card.ability.extra.one+logged > 0 and card.ability.extra.one+math.log(card.ability.extra.one+logged, card.ability.extra.log) or card.ability.extra.one
        return { vars = { card.ability.extra.one, card.ability.extra.log, xchips } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local logged = G.GAME.crisscross_keys and #G.GAME.crisscross_keys or 0
            return {
                xchips = card.ability.extra.one+logged > 0 and card.ability.extra.one+math.log(card.ability.extra.one+logged, card.ability.extra.log) or card.ability.extra.one
            }
        end
    end
}
-- crack that souja boy yoo
SMODS.Joker {
    key = "baseconverger",
    pos = { x = 4, y = 0 },
    atlas = "crcr_atypical2",
    pronouns = 'it_its',
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 8,
    gear_pos = { 0.5, 0 },
    config = { extra = { basebase = 10, baselower = 0.08, minbase = 4 }, contraption = true },
    mechanics = { "atypical_operation", "contraptions" },
    attributes = { }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.basebase, card.ability.extra.baselower } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                base_chips = card.ability.extra.basebase,
                base_mult = card.ability.extra.basebase
            }
        end
    end,
    crank = function(self, card, source)
        SMODS.scale_card(card, {
            ref_table = card.ability.extra, -- the table that has the value you are changing in
            ref_value = "basebase", -- the key to the value in the ref_table
            scalar_value = "baselower", -- the key to the value to scale by, in the ref_table by default
            operation = "-",
        })
        card.ability.extra.basebase = math.max(card.ability.extra.basebase, card.ability.extra.minbase)
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}