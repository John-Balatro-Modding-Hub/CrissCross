SMODS.Atlas {
    key = "SlotMachineGun",
    path = "phase2/GhostSalt/artrush/CrissCrossSlotMachineGun.png",
    px = 112,
    py = 176,
}

SMODS.Sound {
    key = "ghostsalt_slotmachinegun_intro",
    path = "phase2/GhostSalt/artrush/crcr_ghostsalt_slotmachinegun_intro.ogg"
}

for i = 1, 5 do
    SMODS.Sound {
        key = "ghostsalt_slotmachinegun_crank_" .. i,
        path = "phase2/GhostSalt/artrush/crcr_ghostsalt_slotmachinegun_crank_" .. i .. ".ogg"
    }
end

SMODS.Sound {
    key = "ghostsalt_slotmachinegun_sell",
    path = "phase2/GhostSalt/artrush/crcr_ghostsalt_slotmachinegun_sell.ogg"
}

SMODS.Joker {
    key = "slotmachinegun",
    rarity = 1,
    atlas = "SlotMachineGun",
    pos = { x = 0, y = 0 },
    cost = 5,
    gear_pos = { 0.65, 0.55 },
    display_size = { w = 95 * (112 / 176), h = 95 },
    config = { contraption = true },
    loc_vars = function(self, info_queue, card)
        local heads = CrissCross.Dice.AllFaces.die_face_crcr_heads
        local tails = CrissCross.Dice.AllFaces.die_face_crcr_tails

        local heads_vars = heads.loc_vars and heads:loc_vars({}, heads, heads.config)
        local tails_vars = tails.loc_vars and tails:loc_vars({}, tails, tails.config)

        info_queue[#info_queue + 1] = { set = "Other", key = "die_face_crcr_heads", vars = heads_vars and heads_vars.vars }
        info_queue[#info_queue + 1] = { set = "Other", key = "die_face_crcr_tails", vars = tails_vars and tails_vars.vars }
        return {}
    end,
    mechanics = { "dice", "contraptions" },
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    add_to_deck = function(self, card, from_debuff)
        if not from_debuff then
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("crcr_ghostsalt_slotmachinegun_intro", 1, 0.4)
                    return true
                end
            }))
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if not from_debuff then
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("crcr_ghostsalt_slotmachinegun_sell", 1, 0.4)
                    return true
                end
            }))
        end
    end,
    crank = function(self, card, source)
        local coin
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound("crcr_ghostsalt_slotmachinegun_crank_" .. math.random(1, 5), 1, 0.4)
                coin = SMODS.add_card { key = "die_crcr_coin" }
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            func = function()
                coin:crcr_roll_die()
                card:juice_up()
                return true
            end
        }))
        G.E_MANAGER:add_event(Event({
            func = function()
                G.E_MANAGER:add_event(Event({
                    func = function()
                        coin:start_dissolve()
                        return true
                    end
                }))
                return true
            end
        }))
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
    crcr_credits = {
        art = "Level-5",
        code = "GhostSalt",
    }
}
