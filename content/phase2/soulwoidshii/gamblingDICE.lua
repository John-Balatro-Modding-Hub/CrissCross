SMODS.Atlas {
    key = "atypialdice",
    path = "phase2/soulwoidshii/diesakadice.png",
    px = 31,
    py = 31,
}
-- operators faces
CrissCross.Dice.Face {
    key = "operator_add",
    config = { extra = { operator_enum = 0 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.operator_enum } }
    end
}
CrissCross.Dice.Face {
    key = "operator_subtract",
    config = { extra = { operator_enum = 1 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.operator_enum } }
    end
}
CrissCross.Dice.Face {
    key = "operator_multiply",
    config = { extra = { operator_enum = 2 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.operator_enum } }
    end
}
CrissCross.Dice.Face {
    key = "operator_divide",
    config = { extra = { operator_enum = 3 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.operator_enum } }
    end
}

-- EVIL PROGRAMMER USES DEVIL MAGIC TO REGISTER FACES
for i = 1, 9 do
    CrissCross.Dice.Face {
        key = "operand_"..i,
        crcr_number = i,
        config = { extra = { number = i } },
        loc_vars = function(self, info_queue, face, config)
            return { vars = { config.extra.number } }
        end
    }
end
-- okay this one is #specil
CrissCross.Dice.Face {
    key = "operand_star",
    crcr_number = 20,
    config = { extra = { number = 20 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.number, -config.extra.number, config.extra.number/2, 1/(config.extra.number/2) } }
    end
}
-- score params
CrissCross.Dice.Face {
    key = "chips",
    config = { extra = { param_enum = 0 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.param_enum } }
    end
}

CrissCross.Dice.Face {
    key = "mult",
    config = { extra = { param_enum = 1 } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { config.extra.param_enum } }
    end
}
-- packaging
CrissCross.Dice.Face {
    key = "package",
    config = { extra = { } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { } }
    end
}

CrissCross.Dice.Die {
    key = "operator",
    pos = { x = 2, y = 1 },
    atlas = "crcr_atypialdice",
    config = { extra = { sync = 0 }, extra_slots_used = -2/3 },
    mechanics = { "atypical_operation" },
    in_pool = function() return false end,
    crcr_die_pips = {
        { key = "die_face_crcr_operator_add", pos = { x = 2, y = 1 } },
        { key = "die_face_crcr_operator_subtract", pos = { x = 3, y = 1 } },
        { key = "die_face_crcr_operator_multiply", pos = { x = 4, y = 1 } },
        { key = "die_face_crcr_operator_divide", pos = { x = 5, y = 1 } },
    },
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    calculate = function(self, die, context)
        if context.after then
            die:crcr_roll_die()
        end
    end,
    crcr_die_remove_from_deck = function(self, die, from_debuff)
        if not from_debuff then
            local otherDiceToDestroy = {}
            for i, v in ipairs(G.crcr_dice_area.cards) do
                if v.config.center.key == "die_crcr_operand" and v.ability.extra.sync == die.ability.extra.sync then
                    otherDiceToDestroy[#otherDiceToDestroy+1] = v
                end
                if v.config.center.key == "die_crcr_parameter" and v.ability.extra.sync == die.ability.extra.sync then
                    otherDiceToDestroy[#otherDiceToDestroy+1] = v
                end
            end
            SMODS.destroy_cards(otherDiceToDestroy)
        end
    end
}
CrissCross.Dice.Die {
    key = "operand",
    pos = { x = 3, y = 0 },
    atlas = "crcr_atypialdice",
    config = { extra = { sync = 0 }, extra_slots_used = -2/3 },
    mechanics = { "atypical_operation" },
    in_pool = function() return false end,
    crcr_die_pips = {
        { key = "die_face_crcr_operand_1", pos = { x = 1, y = 0 } },
        { key = "die_face_crcr_operand_2", pos = { x = 2, y = 0 } },
        { key = "die_face_crcr_operand_3", pos = { x = 3, y = 0 } },
        { key = "die_face_crcr_operand_4", pos = { x = 4, y = 0 } },
        { key = "die_face_crcr_operand_5", pos = { x = 5, y = 0 } },
        { key = "die_face_crcr_operand_6", pos = { x = 6, y = 0 } },
        { key = "die_face_crcr_operand_7", pos = { x = 7, y = 0 } },
        { key = "die_face_crcr_operand_8", pos = { x = 8, y = 0 } },
        { key = "die_face_crcr_operand_9", pos = { x = 9, y = 0 } },
        { key = "die_face_crcr_operand_star", pos = { x = 10, y = 0 } },
    },
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    calculate = function(self, die, context)
        if context.after then
            die:crcr_roll_die()
        end
    end,
    crcr_die_remove_from_deck = function(self, die, from_debuff)
        if not from_debuff then
            local otherDiceToDestroy = {}
            for i, v in ipairs(G.crcr_dice_area.cards) do
                if v.config.center.key == "die_crcr_operator" and v.ability.extra.sync == die.ability.extra.sync then
                    otherDiceToDestroy[#otherDiceToDestroy+1] = v
                end
                if v.config.center.key == "die_crcr_parameter" and v.ability.extra.sync == die.ability.extra.sync then
                    otherDiceToDestroy[#otherDiceToDestroy+1] = v
                end
            end
            SMODS.destroy_cards(otherDiceToDestroy)
        end
    end
}
local scoreop_table = {
    [0] = {
        [0] = "chips",
        [1] = "subtract_chips",
        [2] = "xchips",
        [3] = "divide_chips"
    },
    [1] = {
        [0] = "mult",
        [1] = "subtract_mult",
        [2] = "xmult",
        [3] = "divide_mult"
    },
}

CrissCross.Dice.Die {
    key = "parameter",
    pos = { x = 0, y = 1 },
    atlas = "crcr_atypialdice",
    config = { extra = { sync = 0 }, extra_slots_used = -2/3 },
    mechanics = { "atypical_operation" },
    in_pool = function() return false end,
    crcr_die_pips = {
        { key = "die_face_crcr_chips", pos = { x = 0, y = 1 } },
        { key = "die_face_crcr_mult", pos = { x = 1, y = 1 } },
    },
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    calculate = function(self, die, context)
        -- TODO: make this like main_scoring but that doesn't run on dice for some reason
        if context.final_scoring_step then
            local operator
            local operand
            local parameter = die.ability.crcr_face_configs[die.ability.crcr_die_current_roll.key].extra.param_enum
            inspect(die.ability.crcr_face_configs[die.ability.crcr_die_current_roll.key].extra)
            for i, v in ipairs(G.crcr_dice_area.cards) do
                print(die.ability.extra.sync)
                print(v.ability.extra.sync)
                print(inspect(v))
                if v.config.center.key == "die_crcr_operator" and v.ability.extra.sync == die.ability.extra.sync then
                    operator = v.ability.crcr_face_configs[v.ability.crcr_die_current_roll.key].extra.operator_enum
                end
                if v.config.center.key == "die_crcr_operand" and v.ability.extra.sync == die.ability.extra.sync then
                    operand = v.ability.crcr_face_configs[v.ability.crcr_die_current_roll.key].extra.number
                end
            end
            local scoreop = scoreop_table[parameter][operator]
            if operand == 20 then
                if scoreop == "subtract_mult" or scoreop == "subtract_chips" then
                    operand = -operand
                end
                if scoreop == "xmult" or scoreop == "xchips" then
                    operand = operand/2
                end
                if scoreop == "divide_mult" or scoreop == "divide_chips" then
                    operand = 1/(operand/2)
                end
            end
            local returnal = {}
            returnal[scoreop] = operand
            return returnal
        end
        if context.after then
            die:crcr_roll_die()
        end
    end,
    crcr_die_remove_from_deck = function(self, die, from_debuff)
        if not from_debuff then
            local otherDiceToDestroy = {}
            for i, v in ipairs(G.crcr_dice_area.cards) do
                if v.config.center.key == "die_crcr_operator" and v.ability.extra.sync == die.ability.extra.sync then
                    otherDiceToDestroy[#otherDiceToDestroy+1] = v
                end
                if v.config.center.key == "die_crcr_operand" and v.ability.extra.sync == die.ability.extra.sync then
                    otherDiceToDestroy[#otherDiceToDestroy+1] = v
                end
            end
            SMODS.destroy_cards(otherDiceToDestroy)
        end
    end
}
local packaging_keys = {
    "die_crcr_operator",
    "die_crcr_operand",
    "die_crcr_parameter"
}
CrissCross.Dice.Face {
    key = "operator_info",
    config = { extra = { } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { } }
    end
}
CrissCross.Dice.Face {
    key = "operand_info",
    config = { extra = { } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { } }
    end
}
CrissCross.Dice.Face {
    key = "operand_parameter",
    config = { extra = { } },
    loc_vars = function(self, info_queue, face, config)
        return { vars = { } }
    end
}
CrissCross.Dice.Die {
    key = "packaging",
    pos = { x = 0, y = 0 },
    atlas = "crcr_atypical2",
    config = { extra = { sync = math.random(-99999999999999, 99999999999999) } },
    mechanics = { "atypical_operation" },
    no_collection = true,
    -- yes it's intended that the children dice aren't priced at 5.99
    cost = 5.99,
    crcr_die_pips = {
        { key = "die_face_crcr_package", pos = { x = 0, y = 0 } },
    },
    in_pool = function()
        for i, v in ipairs(G.crcr_dice_area.cards) do
            if packaging_keys[v.config.center.key] then
                return false
            end
        end
        return true
    end,
    pixel_size = { w = 71, h = 95 },
    display_size = { w = 71, h = 95 },
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    add_to_deck = function(self, die, from_debuff)
        die.ability.extra_slots_used = -1
        local dice = { 
            SMODS.add_card { key = "die_crcr_operator" },
            SMODS.add_card { key = "die_crcr_operand" },
            SMODS.add_card { key = "die_crcr_parameter" }
        }
        for i, v in ipairs(dice) do
            v.ability.extra.sync = die.ability.extra.sync
        end
        die.ability.extra.sync = -1
        SMODS.destroy_cards { die }
    end
}