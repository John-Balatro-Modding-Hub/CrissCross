SMODS.Atlas {
    key = "delrice_credits",
    path = "phase1/DeliciousRice/credits.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "delrice_cards",
    path = "phase1/DeliciousRice/cards.png",
    px = 71,
    py = 95,
}

CrissCross.Team {
    name = "Delicious Rice"
}

CrissCross.Developer {
    name = "cheekyrotter",
    team = "Delicious Rice",
    atlas = "crcr_delrice_credits",
    pos = {x = 0, y = 0}
}

CrissCross.Developer {
    name = "EDriGO",
    team = "Delicious Rice",
    atlas = "crcr_delrice_credits",
    pos = {x = 1, y = 0}
}

CrissCross.Mechanic {
    key = "delrice_imbue",
    atlas = "delrice_cards",
    colour = G.C.PURPLE,
    pos = { x = 0, y = 0 },
    crcr_credits = {
        art = "EDriGO",
        code = "cheekyrotter",
        team = { "Delicious Rice" }
    },
}



local banned_keys = {
    super = true,
    mod = true,
    original_mod = true
}
delrice_recurse_for = function(obj, text, visited, location) -- debug function for searching a table for a string
    visited = visited or {}
    if visited[obj] then return end
    visited[obj] = true
    for k, v in pairs(obj) do
        local v_type = type(v)
        local k_type = type(k)
        location = location or ""
        if v_type == "table" and not (banned_keys[k] == true) then delrice_recurse_for(v, text, visited, location..">"..(k_type == "string" and k or "[TABLE KEY]"))
        elseif v_type == "string" and ((string.find(v, text, 1, true) ~= nil) or (type(k) == "string" and string.find(k, text, 1, true) ~= nil)) then
            print(location..">"..(k_type and k  == "string" or "[TABLE KEY]"))
            print(obj)
        end
    end
end