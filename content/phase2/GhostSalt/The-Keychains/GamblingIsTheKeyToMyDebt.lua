SMODS.Atlas {
    key = "DiceKeys",
    path = "phase2/GhostSalt/The-Keychains/CrissCrossDiceKeys.png",
    px = 31,
    py = 31,
}

SMODS.Sound {
    key = "ghostsalt_constellation_1",
    path = "phase2/GhostSalt/The-Keychains/crcr_ghostsalt_constellation_1.ogg"
}

SMODS.Sound {
    key = "ghostsalt_constellation_2",
    path = "phase2/GhostSalt/The-Keychains/crcr_ghostsalt_constellation_2.ogg"
}

G.FUNCS.crcr_constellation_die_face_get_pos = function(pip, die)
    local pos = pip and copy_table(pip.pos) or { x = 0, y = 0 }
    if pip and die and die.ability and die.ability.crcr_face_configs then
        local config = die.ability.crcr_face_configs[pip.key]
        if config and config.extra and config.extra.crcr_constellation_charged then
            pos.y = pos.y + 1
        end
    end
    return pos
end

CrissCross.Dice.Die {
    key = "constellation",
    pos = { x = 0, y = 0 },
    atlas = "DiceKeys",
    crcr_die_pips = {
        { key = "die_face_crcr_key_1", pos = { x = 0, y = 0 }, pos_func = "crcr_constellation_die_face_get_pos" },
        { key = "die_face_crcr_key_2", pos = { x = 1, y = 0 }, pos_func = "crcr_constellation_die_face_get_pos" },
        { key = "die_face_crcr_key_3", pos = { x = 2, y = 0 }, pos_func = "crcr_constellation_die_face_get_pos" },
        { key = "die_face_crcr_key_4", pos = { x = 3, y = 0 }, pos_func = "crcr_constellation_die_face_get_pos" },
        { key = "die_face_crcr_key_5", pos = { x = 4, y = 0 }, pos_func = "crcr_constellation_die_face_get_pos" },
        { key = "die_face_crcr_4",     pos = { x = 5, y = 0 } }
    },
    mechanics = { "dice", "keys" },
    crcr_credits = {
        art = "GhostSalt",
        code = "GhostSalt",
    }
}

local keys = {
    "c_crcr_astral_plane",
    "c_crcr_booster_depot",
    "c_crcr_hyperspace",
    "c_crcr_tarot_reading",
    "c_crcr_voucher_trade_in"
}
local key_ret_keys = {
    "crisscrosskey_crcr_astral_plane",
    "crisscrosskey_crcr_booster_depot",
    "crisscrosskey_crcr_hyperspace",
    "crisscrosskey_crcr_tarot_reading",
    "crisscrosskey_crcr_voucher_trade_in"
}

for i = 1, 5 do
    CrissCross.Dice.Face {
        key = "key_" .. i,
        loc_vars = function(self, info_queue, face, config)
            info_queue[#info_queue + 1] = G.P_CENTERS[keys[i]]
            return { vars = {} }
        end,
        apply = function(self, die, config)
            config.extra = config.extra or {}
            config.extra.crcr_constellation_charged = not config.extra.crcr_constellation_charged
            if not config.extra.crcr_constellation_charged then
                if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                    SMODS.add_card { key = keys[i] }
                    die:juice_up()
                    G.GAME.consumeable_buffer = 0
                    play_sound("crcr_ghostsalt_constellation_2", 1, 0.5)
                    card_eval_status_text(die, "extra", nil, nil, nil,
                        {
                            message = "+" ..
                                localize { key = key_ret_keys[i], type = "name_text", set = "CrissCross_Keys" },
                            colour = G.C.FILTER
                        })
                else
                    card_eval_status_text(die, "extra", nil, nil, nil,
                        { message = localize("k_no_room_ex"), colour = G.C.RED })
                end
            else
                die:juice_up()
                play_sound("crcr_ghostsalt_constellation_1", 1, 0.6)
                card_eval_status_text(die, "extra", nil, nil, nil,
                    { message = "1/2", colour = G.C.FILTER })
            end
        end
    }
end
