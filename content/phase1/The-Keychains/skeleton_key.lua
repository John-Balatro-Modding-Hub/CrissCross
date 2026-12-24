-- Appears twice in the collection but doesn't actually exist twice. Weird SMODS bug I think?
-- Beats Window Shopping's effect. Figured Rare Spectral should beat Uncommon Joker
CrissCross.KEYS.Key{
    key = "keys_skeleton_key",
    no_collection = true,
    compatible_gateways = function(self)
        local ret = {}
        for k, v in pairs(CrissCross.KEYS.Gateways) do
            if k ~= "crisscrossgateway_crcr_dice_shop" and k ~= "crisscrossgateway_crcr_brewery" and k ~= "crisscrossgateway_crcr_exit_shop" then
                if not v.mechanics then ret[#ret + 1] = k
                else
                    for i, vv in ipairs(v.mechanics) do
                        if not (G.GAME.crcr_enabled_mechanics or {})[vv] then goto continue end
                    end
                end
                ret[#ret + 1] = k
                ::continue::
            end
        end
        return ret
    end,
    autogen_consumable = {
        crcr_credits = {
            art = "AbelSketch",
            code = "UnusedParadox",
            team = "The Keychains",
        },
        loc_vars = function(self,info_queue,card)
        	return {vars = {}}
        end,
        set = "Spectral",
        hidden = true,
        soul_set = 'crcr_keys_consumables',
    },
    order = -1000000,
    usage_priority = -1000000
}
