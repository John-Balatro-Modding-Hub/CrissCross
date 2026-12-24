SMODS.Atlas {
    key = "Decks",
    path = "phase1/GhostSalt/CrissCrossDecks.png",
    px = 71,
    py = 95,
}

SMODS.Back {
    key = "doubledown",
    atlas = "Decks",
    pos = { x = 0, y = 0 },
    mechanics = { "dice" },
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                SMODS.add_card { key = "die_crcr_standard" }
                G.GAME.crcr_dice_area_limit = 2
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            func = function()
                if G.crcr_dice_area and G.crcr_dice_area.cards and G.crcr_dice_area.cards[1] then
                    G.crcr_dice_area.cards[1]:crcr_roll_die()
                end
                return true
            end
        }))
        
        G.E_MANAGER:add_event(Event({
            func = function()
                CrissCross.crcr_die_deck_tutorial()
                return true
            end
        }))
    end
}
