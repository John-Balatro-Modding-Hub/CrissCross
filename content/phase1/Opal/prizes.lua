SMODS.ObjectType{
    key = 'crcr_Prize',
    default = 'pz_crcr_mult'
}

CrissCross.Prize = SMODS.Center:extend{
    class_prefix = 'pz',
    set = 'crcr_Prize',
    atlas = 'crcr_wheel_prizes',
    mechanics = {'wheel'},
    config = {extra = {}},
    display_size = {w = 50, h = 50},
    required_params = {'key'},
    loc_vars = function(self, info_queue, card)
        return{}
    end,
    set_card_type_badge = function(self, card, badges)
        badges[#badges+1] = create_badge(localize("k_prize"), HEX('347724'), G.C.WHITE)
    end,
    in_pool = function(self, args)
        return true, {allow_duplicates = true}
    end,
}

SMODS.Attribute{
    key = 'pz_prize'
}

CrissCross.Prize{
    key = 'mult',
    pos = {x=0, y=0},
    config = {extra = {mult = 2}},
    attributes = {'pz_prize', 'mult'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.mult}}
    end,
    use = function(self, card, area)
        return{mult = card.ability.extra.mult}
    end
}

CrissCross.Prize{
    key = 'chips',
    pos = {x=1, y=0},
    config = {extra = {chips = 30}},
    attributes = {'pz_prize', 'chips'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.chips}}
    end,
    use = function(self, card, area)
        return{chips = card.ability.extra.chips}
    end
}

CrissCross.Prize{
    key = 'xmult',
    pos = {x=2, y=0},
    config = {extra = {xmult = 1.2}},
    attributes = {'pz_prize', 'xmult'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.xmult}}
    end,
    use = function(self, card, area)
        return{xmult = card.ability.extra.xmult}
    end
}

SMODS.Attribute{
    key = 'pz_slot_machine'
}

CrissCross.Prize{
    atlas = 'wheel_smsymbols',
    key = 'cherry',
    pos = {x=0, y=0},
    attributes = {'pz_slot_machine'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Wheel.slot_machine_bonuses['cherry'].mult + 10, CrissCross.Wheel.slot_machine_bonuses['cherry'].xmult + 1.0}}
    end,
}

CrissCross.Prize{
    atlas = 'wheel_smsymbols',
    key = 'grape',
    pos = {x=1, y=0},
    attributes = {'pz_slot_machine'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Wheel.slot_machine_bonuses['grape'].mult + 10, CrissCross.Wheel.slot_machine_bonuses['grape'].xmult + 1.0}}
    end,
}

CrissCross.Prize{
    atlas = 'wheel_smsymbols',
    key = 'orange',
    pos = {x=1, y=1},
    attributes = {'pz_slot_machine'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Wheel.slot_machine_bonuses['orange'].mult + 10, CrissCross.Wheel.slot_machine_bonuses['orange'].xmult + 1.0}}
    end,
}

CrissCross.Prize{
    atlas = 'wheel_smsymbols',
    key = 'banana',
    pos = {x=0, y=1},
    attributes = {'pz_slot_machine'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Wheel.slot_machine_bonuses['banana'].mult + 10, CrissCross.Wheel.slot_machine_bonuses['banana'].xmult + 1.0}}
    end,
}

CrissCross.Prize{
    atlas = 'wheel_smsymbols',
    key = 'bell',
    pos = {x=2, y=0},
    attributes = {'pz_slot_machine'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Wheel.slot_machine_bonuses['bell'].mult + 10, CrissCross.Wheel.slot_machine_bonuses['bell'].xmult + 1.0}}
    end,
}

CrissCross.Prize{
    atlas = 'wheel_smsymbols',
    key = 'seven',
    pos = {x=2, y=1},
    attributes = {'pz_slot_machine'},
    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Wheel.slot_machine_bonuses['seven'].mult + 10, CrissCross.Wheel.slot_machine_bonuses['seven'].xmult + 1.0}}
    end,
    in_pool = function(self, args)
        return false
    end
}

SMODS.Attribute{
    key = 'pz_yes_no'
}

CrissCross.Prize{
    atlas = 'wheel_smsymbols',
    key = 'yes',
    pos = {x=3,y=1},
    attributes = {'pz_yes_no'},
}

CrissCross.Prize{
    key = 'no',
    pos = {x=2,y=0},
    attributes = {'pz_yes_no'},
}

SMODS.Attribute{
    key = 'pz_colours'
}

CrissCross.Prize{
    atlas = 'wheel_smsymbols',
    key = 'red',
    pos = {x=0,y=2},
    attributes = {'pz_colours'},
}

CrissCross.Prize{
    atlas = 'wheel_smsymbols',
    key = 'black',
    pos = {x=1,y=2},
    attributes = {'pz_colours'},
}

CrissCross.Prize{
    atlas = 'wheel_smsymbols',
    key = 'green',
    pos = {x=2,y=2},
    attributes = {'pz_colours'},
}
