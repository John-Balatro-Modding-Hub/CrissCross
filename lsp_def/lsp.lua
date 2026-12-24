---@meta

---@class CrissCross.Team: Object
---@field name? string The name of the team.
---@field colour? table The team's colour.
---@field text_effect? string Key for a DynatextEffect
---@field calculate? fun(self: CrissCross.Team|table, context: CalcContext|table): table?, boolean?  Calculates effects based on parameters in `context`.
---@overload fun(self: CrissCross.Team): CrissCross.Team
CrissCross.Team = setmetatable({}, {
    __call = function (self)
        return self
    end
})

---@type table<string, CrissCross.Team|table>
CrissCross.Teams = {}

---@class CrissCross.Developer: Object
---@field name? string The name of the team.
---@field atlas? string Key for the developer's credits card
---@field pos? table|{x: integer, y: integer} Position of the credits card's sprite.
---@field soul_pos? table|{x: integer, y: integer} Position of the credits card's soul sprite.
---@field colour? table The team's colour.
---@field text_effect? string Key for a DynatextEffect
---@field calculate? fun(self: CrissCross.Team|table, context: CalcContext|table): table?, boolean?  Calculates effects based on parameters in `context`.
---@overload fun(self: CrissCross.Developer): CrissCross.Developer
CrissCross.Developer = setmetatable({}, {
    __call = function (self)
        return self
    end
})

---@type table<string, CrissCross.Developer|table>
CrissCross.Developers = {}

---@class CrissCross.Mechanic: SMODS.Consumable
---@field super? SMODS.Consumable|table Parent class.
---@field enable? fun(run_start: boolean): nil Function called when the Mechanic is enabled for the first time. Called at the start of the run on Madness / Mysterious and when the corresponding consumeable is used on Modest.
---@field run_start? fun(continue: boolean): nil Function called when the game is (re)loaded while the Mechanic is enabled.
