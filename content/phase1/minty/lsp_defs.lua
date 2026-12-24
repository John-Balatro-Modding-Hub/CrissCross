---@meta
do return end

---@class SMODS.Sticker
---@field crcr_is_hat? boolean Flags this sticker as a hat (CrissCross)
---@field pixy_adjustment? number Adjust the hat's Y position.
---@field hat_capacity_args? {extra_capacity:number|nil} Arguments to be passed to `Card:crcr_get_hat_capacity`. `extra capacity` is used when determining whether applying this hat should remove existing ones.
---@field attached_use? fun(self:SMODS.Sticker|table, card:Card|table) Use function to be added to attached Joker.
---@field attached_can_use? fun(self:SMODS.Sticker|table, card:Card|table):boolean Whether the use function is possible right now.
---@field get_attached_use_text? fun(self:SMODS.Sticker|table, card:Card|table):{title:string|nil, button_colour:table|nil, button_colour_inactive:table|nil, text_colour:table|nil, suppress:boolean|nil, kind:"cost"|nil, currency:string|nil, ref_table:table|nil, ref_value:string|nil} Define the text on the button.

---@class SMODS.Consumable
---@field compat_types? table<string, boolean> Sets of cards that can wear this hat. Default jokers and playing cards ("Default" and "Enhanced")
---@field compat_areas? table<string, boolean> Keys of CardAreas where cards that can wear this hat live. Default G.jokers and G.hand.
---@field get_count? fun(self:SMODS.Consumable|table, card:Card|table):number Determine how many hat stickers this hat consumable creates. Default 1.
---@field hat_sticker_key? string Key of the hat sticker this hat consumeable creates. Default is consumable's key minus the `c_` prefix and `_card` suffix.

---@class SMODS.Joker
---@field crcr_paired_hat? string Key of a consumeable this Joker is associated with (intended to be a hat consumeable, but technically can be any kind). If defined, that consumable will be created on run start, and will be 3x more common throughout the game as long as this Joker is held.