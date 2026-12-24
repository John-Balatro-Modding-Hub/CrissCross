CrissCross.WingGaster = {
}

SMODS.Sound {
	key = "wdg_burnt",
	path = "gasters-pirate-crew/burnt.ogg"
}

SMODS.Atlas {
	key = "wdg_potions",
	path = "phase1/gasters-pirate-crew/potions.png",
	px = 71,
	py = 95,
}

SMODS.Atlas {
	key = "wdg_credits",
	path = "phase1/gasters-pirate-crew/credits.png",
	px = 71,
	py = 95,
}

SMODS.Atlas {
	key = "wdg_miasma_vial",
	path = "phase1/gasters-pirate-crew/miasma_vial.png",
	px = 71,
	py = 95,
}

SMODS.Atlas {
	key = "wdg_mundane_potion",
	path = "phase1/gasters-pirate-crew/mundane_potion.png",
	px = 71,
	py = 95,
}

SMODS.Atlas {
	key = "wdg_jokers",
	path = "phase1/gasters-pirate-crew/jokers.png",
	px = 71,
	py = 95,
}

SMODS.Atlas {
	key = "wdg_cauldron",
	path = "phase1/gasters-pirate-crew/cauldron.png",
	px = 128,
	py = 128,
	atlas_table = 'ANIMATION_ATLAS',
	frames = 4,
	fps = 4
}

SMODS.Atlas {
	key = "wdg_cauldron_small",
	path = "phase1/gasters-pirate-crew/cauldron_small.png",
	px = 71,
	py = 95,
	atlas_table = 'ANIMATION_ATLAS',
	frames = 4,
	fps = 4
}

SMODS.Atlas {
	key = "wdg_spoon",
	path = "phase1/gasters-pirate-crew/spoon.png",
	px = 30,
	py = 71,
	atlas_table = 'ANIMATION_ATLAS',
	frames = 4,
	fps = 4
}

SMODS.Atlas {
	key = "wdg_minigame_bar",
	path = "phase1/gasters-pirate-crew/minigame_prog_bar.png",
	px = 452,
	py = 39,
}

SMODS.Atlas {
	key = "wdg_minigame_indicator",
	path = "phase1/gasters-pirate-crew/minigame_indicator.png",
	px = 8,
	py = 39,
}

CrissCross.optional_features.post_trigger = true

--- remove a value from list table :3
CrissCross.WingGaster.remove_from_table = function (tbl, ele)
    for i = #tbl, 1, -1 do
        if tbl[i] == ele then
            table.remove(tbl, i)
        end
    end
end

---a function to return a filtered table based on `predicate`'s condition'
---@param tbl table a table to filter through
---@param predicate fun(item:any, index:integer) a function that, when returned true, will keep the element in the return table
---@param ordered_in? boolean indicate if the input table is a list (i.e. ipairs)
---@param ordered_out? boolean indicate if the output table should be a list
---@return table
function CrissCross.WingGaster.filter_table(tbl, predicate, ordered_in, ordered_out)
    if not tbl or not predicate then return {} end
    if #tbl == 0 and ordered_in then return {} end
    local table_out = {}
    if ordered_in then
        for k,v in ipairs(tbl) do
            if predicate(v, k) then
                if ordered_out then
                    table.insert(table_out,v)
                else
                    table_out[k] = v
                end
            end
        end
    else
        for k,v in pairs(tbl)  do
            if predicate(v, k) then
                if ordered_out then
                    table.insert(table_out,v)
                else
                    table_out[k] = v
                end
            end
        end
    end
    return table_out
end

---A function to randomly pick a number of elements from a table, note that this should be a list
---@param _table table table to pick elements from
---@param count integer how many things do you want to pick
---@param seed? any seed for randomisation
---@param args? any pseudorandom_element args
---@return table
function CrissCross.WingGaster.pseudorandom_elements(_table, count, seed, args)
    if not count then count = 1 end
    local outp = {}
    local tb = {}
    for i,j in ipairs(_table) do
        table.insert(tb,j)
    end

    if count >= #tb then
        return tb
    end
    for i = 1,count do
        local elem = pseudorandom_element(tb,seed,args)
        table.insert(outp,elem)
        CrissCross.WingGaster.remove_from_table(tb,elem)
    end
    return outp
end

function CrissCross.WingGaster.table_contains(tbl, element)
    if not tbl then return false end
    for k, v in pairs(tbl) do
        if v == element then return true end
    end
    return false
end
function CrissCross.WingGaster.find_index_in_table(tbl, value)
    for index, v in ipairs(tbl) do
        if v == value then
            return index
        end
    end
    return nil
end

-- had to move this here instead of status.lua bc of the minigame spritestep :p
--      - elle
CrissCross.WingGaster.Shaders = {}

---@class SpriteStepShaderArgs
---@field key string
---@field path string

---@param args SpriteStepShaderArgs
---@returns love.Shader
function CrissCross.WingGaster.SpriteStepShader(args)
    local shader = love.graphics.newShader(SMODS.NFS.newFileData(SMODS.current_mod.path .. "assets/shaders/" .. args.path):getString())
    CrissCross.WingGaster.Shaders[args.key] = {shader = shader, path = args.path}
    return shader
end

function CrissCross.WingGaster.reload_shaders()
    for key, data in pairs(CrissCross.WingGaster.Shaders) do
        CrissCross.WingGaster.Shaders[key].shader = love.graphics.newShader(SMODS.NFS.newFileData(CrissCross.path .. "assets/shaders/" .. data.path):getString())
    end
end