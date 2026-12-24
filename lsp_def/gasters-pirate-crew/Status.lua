---@meta


---@class CrissCross.WingGaster.StatusClass: SMODS.Center
---@field max_level? integer maximum level status can reach
---@field calculate? fun(self: SMODS.Center|table, card: Card|table, context: CalcContext|table, level: number): table?, boolean?  Calculates effects based on parameters in `context`. See [SMODS calculation](https://docs.smods.dev/API%20Documentation/Calculate-Functions) docs for details. 
---@field on_overlevel? fun(self: CrissCross.WingGaster.StatusClass|table, card: Card|table, levels: integer) called when status is overlevel
---@field can_overlevel? boolean|fun(self: CrissCross.WingGaster.StatusClass|table, card: Card|table): boolean whether or not a card can overlevel
---@field mechanics? string[] what mechanics are required
---@field sound? string|{key: string, per: number, vol: number} sound to play on apply
---@field loc_vars? fun(self: SMODS.Center|table, info_queue: table, card: Card|table, info_queue_only?: boolean): table? Provides simple control over displaying descriptions and tooltips of the card. See [`loc_vars`](https://docs.smods.dev/API%20Documentation/Localization#loc_vars) documentation for return value details. 
---@field original_loc_vars? fun(self: SMODS.Center|table, info_queue: table, card: Card|table, info_queue_only: boolean): table? loc_vars before having a wrapper funciton applied to it. See [`loc_vars`](https://docs.smods.dev/API%20Documentation/Localization#loc_vars) documentation for return value details. 
---@field can_apply fun(self: CrissCross.WingGaster.StatusClass|table, card: Card|table): boolean  `true` if provided card can be affected by this status 
---@field original_on_apply? fun(self: CrissCross.WingGaster.StatusClass|table, card: Card|table, levels: integer, initial: boolean) on_apply before having a wrapper funciton applied to it
---@field on_apply? fun(self: CrissCross.WingGaster.StatusClass|table, card: Card|table, levels: integer, initial: boolean) called when the status is applied or leveled up
---@field on_remove? fun(self: CrissCross.WingGaster.StatusClass|table, card: Card|table, levels: integer, remove: boolean) called the status is removed or leveled down
---@field collection_key? boolean|string use a seperate key for the collection.<br>`true` to append `_collection` to the key<br>a string will overwrite the key
---@field ui_shader? string key to a shader to apply to the cards effect ui
---@overload fun(self: CrissCross.WingGaster.StatusClass): CrissCross.WingGaster.StatusClass
CrissCross.WingGaster.Status = setmetatable({}, {
	__call = function(self)
		return self
	end
})