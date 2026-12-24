SMODS.Atlas { key = 'keys_deck', path = 'phase1/The-Keychains/deck.png', px = 71, py = 95 }
SMODS.Back{
    key = "keys_unlocked",
    atlas = "keys_deck",
    mechanics = { "keys" },
    config = { vouchers = { 'v_crcr_keys_sparekeys', 'v_crcr_keys_dimensionalseam' } },
    crcr_credits = {
        art = "Inkyst",
        code = "UnusedParadox",
        team = "The Keychains",
    },
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({ -- Adding back objects of any type from a deck MUST be done within an event
            func = function()
                G.GAME.crcr_enabled_mechanics.keys = true
                G.GAME.crisscross_keys[1] = pseudorandom_element(CrissCross.KEYS.Keys).key
                G.GAME.crisscross_unique_keys[1] = G.GAME.crisscross_keys[1]
                return true
            end
        }))
    end
}