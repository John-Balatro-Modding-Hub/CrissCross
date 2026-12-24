
SMODS.Attribute{
    key = 'pz_key_roulette'
}

SMODS.Atlas {
    key = "crcr_keychain_Symbols",
    path = "phase2/The-Keychains/Symbols.png",
    px = 30,
    py = 30,
}

CrissCross.Prize{
    key = 'key_red',
    atlas = 'crcr_keychain_Symbols',
    pos = { x = 0, y = 0 },
    config = { extra = { } },
    attributes = {'pz_key_roulette'},
    loc_vars = function(self, info_queue, card)
        return { vars = { }}
    end,
    use = function(self, card, area)
        if #G.hand.highlighted == 1 then
            if G.hand.highlighted[1]:is_suit("Hearts") or G.hand.highlighted[1]:is_suit("Diamonds") then
                SMODS.calculate_effect({message = "Double!"}, card)
                ease_dollars(-G.GAME.dollars + (G.GAME.dollars*2) )
            else
                SMODS.calculate_effect({message = "Zero!"}, card)
                ease_dollars(-G.GAME.dollars)
            end
        elseif #G.hand.highlighted > 1 then
            SMODS.calculate_effect({message = "Too Many Cards!"}, card)
        else
            SMODS.calculate_effect({message = "No Card Selected!"}, card)
        end
    end
}

CrissCross.Prize{
    key = 'key_black',
    atlas = 'crcr_keychain_Symbols',
    pos = { x = 1, y = 0 },
    config = { extra = { } },
    attributes = {'pz_key_roulette'},
    loc_vars = function(self, info_queue, card)
        return { vars = { }}
    end,
    use = function(self, card, area)
        if #G.hand.highlighted == 1 then
            if G.hand.highlighted[1]:is_suit("Clubs") or G.hand.highlighted[1]:is_suit("Spades") then
                SMODS.calculate_effect({message = "Double!"}, card)
                ease_dollars(-G.GAME.dollars + (G.GAME.dollars*2) )
            else
                SMODS.calculate_effect({message = "Zero!"}, card)
                ease_dollars(-G.GAME.dollars)   
            end
        elseif #G.hand.highlighted > 1 then
            SMODS.calculate_effect({message = "Too Many Cards!"}, card)
        else
            SMODS.calculate_effect({message = "No Card Selected!"}, card)
        end
    end
}