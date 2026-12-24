SMODS.Atlas {
    key = "Wheel10ButBetter",
    path = "phase2/artrush/CrissCrossWheel10.png",
    px = 100,
    py = 100,
}

SMODS.Sound {
    key = "trainwheel",
    path = "artrush/train.ogg"
}

SMODS.Joker {
    key = "artrush_trainwheel",

    atlas = "crcr_artrush_phase2jokers",
    pos = { x = 1, y = 1 },
    rarity = 3,
    cost = 8,

    gear_pos = { 0.5, 0. },

    eternal_compat = true,
    blueprint_compat = false,
    perishable_compat = false,

    mechanics = { "contraptions", "wheel" },
    attributes = { "modify_card", "economy" },
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    },
    
    config = { contraption = true },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = "crcr_Prize", key = "pz_crcr_artrush_twheel_nothing" }
        info_queue[#info_queue + 1] = { set = "crcr_Prize", key = "pz_crcr_artrush_twheel_money" }
        info_queue[#info_queue + 1] = { set = "crcr_Prize", key = "pz_crcr_artrush_twheel_edition" }
        return { vars = {} }
    end,
    crank = function(self, card, source)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.E_MANAGER:add_event(Event({
                    func = function()
                        play_sound("crcr_trainwheel", 1, 0.7)
                        local _fks = {
                            "pz_crcr_artrush_twheel_nothing",
                            "pz_crcr_artrush_twheel_nothing",
                            "pz_crcr_artrush_twheel_nothing",
                            "pz_crcr_artrush_twheel_nothing",
                            "pz_crcr_artrush_twheel_nothing",
                            "pz_crcr_artrush_twheel_nothing",
                            "pz_crcr_artrush_twheel_money",
                            "pz_crcr_artrush_twheel_money",
                            "pz_crcr_artrush_twheel_money",
                            "pz_crcr_artrush_twheel_edition"
                        }
                        CrissCross.Wheel.spin_wheel({
                            card = card,
                            ref_table = card.ability,
                            ref_value = "crcr_wheel",
                            ret_value = "name",
                            duration = 6,
                            offset = { x = 0.25, y = 2 },
                            atlas = "crcr_Wheel10ButBetter",
                            pos = { x = 0, y = 0 },
                            count = 10,
                            forced_keys = _fks
                        })

                        G.E_MANAGER:add_event(Event({
                            func = function()
                                if card.ability.crcr_wheel == "pz_crcr_artrush_twheel_money" then
                                    ease_dollars(2, true)
                                elseif card.ability.crcr_wheel == "pz_crcr_artrush_twheel_edition" then
                                    local editions = { "e_foil", "e_holo", "e_polychrome", "e_negative" }
                                    local candidates = {}
                                    local ed_ixs = {}
                                    for _, v in ipairs(G.jokers.cards) do
                                        if v then
                                            local ed_ix = 0
                                            if v.edition then
                                                for i, e in ipairs(editions) do
                                                    if v.edition.key == e then ed_ix = i end
                                                end
                                            end
                                            if editions[ed_ix] ~= "e_negative" and not (v.edition and ed_ix == 0) then
                                                candidates[#candidates + 1] = { a = v, b = ed_ix }
                                            end
                                        end
                                    end
                                    if next(candidates) then
                                        local eligible_card = pseudorandom_element(candidates, "j_crcr_artrush_trainwheel_card")
                                        local edition = editions[math.min(eligible_card.b + 1, #editions)]
                                        eligible_card.a:set_edition(edition, true)
                                    end
                                end
                                return true
                            end
                        }))
                        return true
                    end
                }))
                return true
            end
        }))
    end,
    update = CrissCross.Teams.Artrush.contraption_update
}
