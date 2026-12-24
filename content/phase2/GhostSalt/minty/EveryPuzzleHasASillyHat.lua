SMODS.Atlas {
    key = "MyCuteLilHatsAww",
    path = "phase2/GhostSalt/minty/CrissCrossHats.png",
    px = 71,
    py = 95
}

SMODS.Sound {
    key = "ghostsalt_gentlemanly_hat",
    path = "phase2/GhostSalt/minty/crcr_ghostsalt_gentlemanly_hat.ogg"
}

local crcr_hat_apply_ref = CrissCross.Developers.minty.Hat.apply
function CrissCross.Developers.minty.Hat.apply(self, card, val)
    local ret = crcr_hat_apply_ref(self, card, val)
    if self.key == "crcr_ghostsalt_gentlemanly_hat" and G.GAME and not G.GAME.crcr_ghostsalt_gentlemanly_hat_sounded then
        G.GAME.crcr_ghostsalt_gentlemanly_hat_sounded = true
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound("crcr_ghostsalt_gentlemanly_hat", 1, 0.7)
                return true
            end
        }))
    end
    return ret
end

CrissCross.Developers.minty.Hat {
    key = "ghostsalt_gentlemanly_hat",
    atlas = "MyCuteLilHatsAww",
    pos = { x = 0, y = 0 },
    mechanics = { "dice", "hats" },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    },
    calculate = function(self, card, context)
        if context.after then
            for _, v in ipairs(context.scoring_hand) do
                if v:get_id() == 12 then
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            card:juice_up()
                            return true
                        end
                    }))
                    for _, die in ipairs(G.crcr_dice_area.cards) do
                        die:crcr_roll_die()
                    end
                    return nil, true
                end
            end
        end
    end
}

CrissCross.Developers.minty.HatCard {
    key = "ghostsalt_gentlemanly_hat_card",
    atlas = "MyCuteLilHatsAww",
    pos = { x = 0, y = 0 },
    mechanics = { "dice", "hats" },
    compat_areas = { "jokers" },
    compat_types = {
        Joker = true
    }
}
