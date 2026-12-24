SMODS.Atlas {
    key = "wheel_buff_container",
    path = "phase2/Opal/DeliciousRice/jokers.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "wheel_buff_container_prizes",
    path = "phase2/Opal/DeliciousRice/prizes.png",
    px = 30,
    py = 30,
}

SMODS.Joker{
    key = 'buff_container',
    atlas = 'wheel_buff_container',
    rarity = 2,
    cost = 6,
    config = {delrice_can_imbue = true, max_highlighted = 5, extra = {} },
    mechanics = {'wheel', 'delrice_imbue'},
    attributes = {'mult', 'chips', 'xmult', 'xchips', 'economy', 'xscore', 'crcr_delrice_imbuing'},
    crcr_credits = {
        art = "Opal",
        code = "Opal"
    },
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = false,
    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.max_highlighted}}
    end,
    calculate = function(self, card, context)
        if context.joker_main or context.crcr_card_imbued then
            if #CrissCross.Developers.cheekyrotter.get_imbued_cards(card) == card.ability.max_highlighted then
                local _fks = {}
                for k, v in ipairs(SMODS.get_attribute_pool('pz_buff_container')) do
                    _fks[#_fks+1] = v
                end
                if not context.blueprint then
                    G.E_MANAGER:add_event(Event({func = function() SMODS.destroy_cards(card) return true end}), nil, true)
                    CrissCross.Wheel.spin_wheel({card = card, ref_table = card.ability, ref_value = 'extra', duration = 3, count = 10, context = context, forced_keys = _fks, attributes = {'pz_buff_container'}})
                else
                    context.blueprint_copier.ability.crcr_wheel_container = {}
                    CrissCross.Wheel.spin_wheel({card = context.blueprint_copier, ref_table = context.blueprint_copier.ability, ref_value = 'crcr_wheel_res', 
                    duration = 3, count = 10, container = context.blueprint_copier.ability.crcr_wheel_container, forced_keys = _fks, attributes = {'pz_buff_container'}})
                end
                local _ret = context.blueprint and context.blueprint_copier.ability.crcr_wheel_res or card.ability.extra
                for k, v in ipairs(CrissCross.Developers.cheekyrotter.get_imbued_cards(card)) do
                    for k2, v2 in pairs(_ret) do
                        v.ability[k2] = v2
                    end
                end
            end
        end
    end,
}

SMODS.Attribute{
    key = 'pz_buff_container'
}

CrissCross.Prize{
    key = 'fire_rate',
    pos = {x=0, y=0},
    atlas = 'wheel_buff_container_prizes', config = {extra = {perma_mult = 3}},
    attributes = {'pz_buff_container', 'mult', 'perma_bonus', 'modify_card'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.perma_mult}}
    end,
    use = function(self, card, area)
        return{perma_mult = card.ability.extra.perma_mult}
    end
}

CrissCross.Prize{
    key = 'max_ammo',
    pos = {x=1, y=0},
    atlas = 'wheel_buff_container_prizes', config = {extra = {perma_mult = 10}},
    attributes = {'pz_buff_container', 'mult', 'perma_bonus', 'modify_card'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.perma_mult}}
    end,
    use = function(self, card, area)
        return{perma_h_mult = card.ability.extra.perma_mult}
    end
}

CrissCross.Prize{
    key = 'ability_regen',
    pos = {x=2, y=0},
    atlas = 'wheel_buff_container_prizes', config = {extra = {perma_mult = 0.2}},
    attributes = {'pz_buff_container', 'xchips', 'perma_bonus', 'modify_card'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.perma_mult}}
    end,
    use = function(self, card, area)
        return{perma_x_chips = card.ability.extra.perma_mult}
    end
}

CrissCross.Prize{
    key = 'ability_damage',
    pos = {x=3, y=0},
    atlas = 'wheel_buff_container_prizes', config = {extra = {perma_mult = 0.5}},
    attributes = {'pz_buff_container', 'xmult', 'perma_bonus', 'modify_card'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.perma_mult}}
    end,
    use = function(self, card, area)
        return{perma_h_x_mult = card.ability.extra.perma_mult}
    end
}

CrissCross.Prize{
    key = 'max_health',
    pos = {x=4, y=0},
    atlas = 'wheel_buff_container_prizes', config = {extra = {perma_mult = 3}},
    attributes = {'pz_buff_container', 'economy', 'perma_bonus', 'modify_card'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.perma_mult}}
    end,
    use = function(self, card, area)
        return{perma_p_dollars = card.ability.extra.perma_mult}
    end
}

CrissCross.Prize{
    key = 'spirit_power',
    pos = {x=0, y=1},
    atlas = 'wheel_buff_container_prizes', config = {extra = {perma_mult = 0.5}},
    attributes = {'pz_buff_container', 'mult', 'perma_bonus', 'modify_card'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.perma_mult}}
    end,
    use = function(self, card, area)
        return{perma_h_x_score = card.ability.extra.perma_mult}
    end
}

CrissCross.Prize{
    key = 'physical_resistance',
    pos = {x=1, y=1},
    atlas = 'wheel_buff_container_prizes', config = {extra = {perma_mult = 30}},
    attributes = {'pz_buff_container', 'mult', 'perma_bonus', 'modify_card'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.perma_mult}}
    end,
    use = function(self, card, area)
        return{perma_h_chips = card.ability.extra.perma_mult}
    end
}

CrissCross.Prize{
    key = 'spirit_resistance',
    pos = {x=2, y=1},
    atlas = 'wheel_buff_container_prizes', config = {extra = {perma_mult = 0.5}},
    attributes = {'pz_buff_container', 'xchips', 'perma_bonus', 'modify_card'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.perma_mult}}
    end,
    use = function(self, card, area)
        return{perma_h_x_chips = card.ability.extra.perma_mult}
    end
}

CrissCross.Prize{
    key = 'movement_speed',
    pos = {x=3, y=1},
    atlas = 'wheel_buff_container_prizes', config = {extra = {perma_mult = 50}},
    attributes = {'pz_buff_container', 'xmult', 'perma_bonus', 'modify_card'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.perma_mult}}
    end,
    use = function(self, card, area)
        return{perma_bonus = card.ability.extra.perma_mult}
    end
}

CrissCross.Prize{
    key = 'ability_power',
    pos = {x=4, y=1},
    atlas = 'wheel_buff_container_prizes', config = {extra = {perma_mult = 0.2}},
    attributes = {'pz_buff_container', 'economy', 'perma_bonus', 'modify_card'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.perma_mult}}
    end,
    use = function(self, card, area)
        return{perma_x_mult = card.ability.extra.perma_mult}
    end
}