local ts_hooking_me = G.FUNCS.toggle_shop
G.FUNCS.toggle_shop = function(e)
    G.GAME.gateway_areas = G.GAME.gateway_areas or {}
    local vA = {
        ["jokers"] = true,
        ["consumeables"] = true,
        ["play"] = true,
        ["crcr_dice_area"] = true,
        ["crcr_cache"] = true,
        ["vouchers"] = true,
        ["discard"] = true,
        ["deck"] = true
    }
    local notVanillish = function(area)
        return not vA[area]
    end

    G.E_MANAGER:add_event(Event({
        trigger = "immediate",
        blocking = true,
        blockable = false,
        func = function() 
            for k,v in pairs(G) do
                if (type(v) == "table") and (v.is and v:is(CardArea)) and notVanillish(k) then 
                    if CrissCross.KEYS.Debug.prints then print(k) end
                    G.GAME.gateway_areas[k] = v
                end
            end
            return true 
        end
    }))
    
    G.E_MANAGER:add_event(Event({
        trigger = "immediate",
        blocking = false,
        blockable = true, 
        func = function() 
            ts_hooking_me(e)
            return true 
        end
    }))
    
end