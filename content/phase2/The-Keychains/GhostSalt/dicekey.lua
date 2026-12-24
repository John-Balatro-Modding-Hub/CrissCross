CrissCross.KEYS.Key{
    key = "keys_dice_key",
    config = { loc_desc_key = "c_crcr_keys_dice_key" },
    compatible_gateways = function(self)
        return {}
    end,
    mechanics = {"dice"},
    pos = {x = 3, y = 1},
    autogen_consumable = {
        crcr_credits = {
            art = "Incognito",
            code = "UnusedParadox",
            team = "The Keychains",
        }
    },
    order = 123456
}