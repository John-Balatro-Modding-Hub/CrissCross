SMODS.Atlas {
    key = "AltJokers",
    path = "phase2/GhostSalt/chunks/CrissCrossJokersAltBlinds.png",
    px = 71,
    py = 95,
}

SMODS.Joker {
    key = "safetynet",
    rarity = 2,
    atlas = "AltJokers",
    pos = { x = 0, y = 0 },
    cost = 5,
    mechanics = { "dice", "chunks_alt_blinds" },
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    calculate = function(self, card, context)
        if context.selling_card and context.card.ability.set == "crcr_Die"
            and G.GAME.blind and G.GAME.blind.config and G.GAME.blind.config.blind.chunks_is_skip_blind
            and context.card.ability.crcr_die_current_roll then
            local face = CrissCross.Dice.AllFaces[context.card.ability.crcr_die_current_roll.key]
            local num = face and face.crcr_number
            if num then
                local _card = context.card
                CrissCross.chunks.addScore(num)
                card_eval_status_text(_card, "extra", nil, nil, nil,
                    {
                        message = localize { type = "variable", key = "a_score", vars = { SMODS.signed(num) } },
                        volume = 0.5,
                        sound_override = "gong",
                        colour = G.C.PURPLE
                    })
            end
        end
    end,
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}
