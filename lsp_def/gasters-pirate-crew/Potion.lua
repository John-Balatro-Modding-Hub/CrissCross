---@meta

---@class PotionConfig
---@field status string key for the status the potion will apply
---@field max_highlighted integer maximum amount of cards that can be affected at once
---@field level? integer how many levels it should upgrade by

---@class CrissCross.WingGaster.PotionClass: SMODS.Consumable
---@field config? PotionConfig config for the potion
---@field target_consumeables? boolean enables multiselect in the consumable slots
---@field mechanics? string[] what mechanics are required
---@overload fun(self: CrissCross.WingGaster.PotionClass): CrissCross.WingGaster.PotionClass
CrissCross.WingGaster.Potion = setmetatable({}, {
	__call = function(self)
		return self
	end
})
