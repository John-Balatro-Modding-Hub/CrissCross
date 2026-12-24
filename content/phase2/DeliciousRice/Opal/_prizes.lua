CrissCross.Developers.cheekyrotter.prizes_generate_ui = function(self, info_queue, card, desc_nodes, specific_vars, full_UI_table, attribute_name)
    -- yes this is just taken from Opal's code
    SMODS.Center.generate_ui(self, info_queue, card, desc_nodes, specific_vars, full_UI_table)
    local pool = SMODS.get_attribute_pool(attribute_name)
    local cards = {}
    for k, v in ipairs(pool) do
        cards[#cards+1] = G.P_CENTERS[v]
    end
    
    for i = 1, #pool - 1, 2 do
        local _dn = {}
        cards[i]:generate_ui(nil, nil, _dn, nil, full_UI_table)
        local _nodes = {{n=G.UIT.O, config = {object = Sprite(0,0,0.4,0.4,G.ASSET_ATLAS[cards[i].atlas],cards[i].pos)}}}
        for k, v in ipairs(_dn[#_dn]) do
            if v.config.colour == G.C.MULT then v.config.scale = 0.3 else v.config.scale = 0.22 end
            if v.nodes then for k2, v2 in ipairs(v.nodes) do v2.config.scale = 0.3 end end
            _nodes[#_nodes+1] = v
        end
        local _dn2 = {}
        cards[i+1]:generate_ui(nil, nil, _dn2, nil, full_UI_table)
        _nodes[#_nodes+1] = {n=G.UIT.B, config = {w = 0.2, h = 0.1}}
        _nodes[#_nodes+1] = {n=G.UIT.O, config = {object = Sprite(0,0,0.4,0.4,G.ASSET_ATLAS[cards[i+1].atlas],cards[i+1].pos)}}
        for k, v in ipairs(_dn2[#_dn2]) do
            if v.config.colour == G.C.MULT then v.config.scale = 0.3 else v.config.scale = 0.22 end
            if v.nodes then for k2, v2 in ipairs(v.nodes) do v2.config.scale = 0.3 end end
            _nodes[#_nodes+1] = v
        end
        local bleh = {n=G.UIT.R, config = {align = 'cm', padding = 0.02, no_fill = true}, nodes = {{n=G.UIT.R, config = {align = 'cm', padding = 0.02, no_fill = true}, nodes = _nodes}}}
        desc_nodes[#desc_nodes+1] = {bleh}
    end
end

CrissCross.Developers.cheekyrotter.basic_prizes = {
    nothing =   {chips = 0,     mult = 0,   xmult = 0,  dollars = 0,    repetitions = 0,    destroy_denom = 0},
    mult =      {chips = 0,     mult = 5,   xmult = 0,  dollars = 0,    repetitions = 0,    destroy_denom = 0},
    mult2 =     {chips = 0,     mult = 8,   xmult = 0,  dollars = 0,    repetitions = 0,    destroy_denom = 0},
    chips =     {chips = 8,     mult = 0,   xmult = 0,  dollars = 0,    repetitions = 0,    destroy_denom = 0},
    chips2 =    {chips = 15,    mult = 0,   xmult = 0,  dollars = 0,    repetitions = 0,    destroy_denom = 0},
    xmult =     {chips = 0,     mult = 0,   xmult = 1.5,dollars = 0,    repetitions = 0,    destroy_denom = 0},
    xmult2 =    {chips = 0,     mult = 0,   xmult = 2,  dollars = 0,    repetitions = 0,    destroy_denom = 0},
    dollars =   {chips = 0,     mult = 0,   xmult = 0,  dollars = 2,    repetitions = 0,    destroy_denom = 0},
    dollars2 =  {chips = 0,     mult = 0,   xmult = 0,  dollars = 3,    repetitions = 0,    destroy_denom = 0},
    repetition ={chips = 0,     mult = 0,   xmult = 2,  dollars = 0,    repetitions = 1,    destroy_denom = 0},
    oneshot =   {chips = 0,     mult = 0,   xmult = 4,  dollars = 0,    repetitions = 0,    destroy_denom = 1},
    evil =      {chips = 0,     mult = 15,  xmult = 0.8,dollars = 0,    repetitions = 0,    destroy_denom = 0},
    greedy =    {chips = 0,     mult = 0,   xmult = 0.5,dollars = 8,    repetitions = 0,    destroy_denom = 0},
    risky =     {chips = 0,     mult = 0,   xmult = 1.5,dollars = 0,    repetitions = 0,    destroy_denom = 3},
    costly =    {chips = 0,     mult = 0,   xmult = 2,  dollars = -2,   repetitions = 0,    destroy_denom = 0},
}
CrissCross.Developers.cheekyrotter.prizes_key_exclude = {destroy_denom = true}

CrissCross.Developers.cheekyrotter.wheel_prizes = function(card, pool, wheel_card, container)
    local _keys = {}
    local _pool = SMODS.get_attribute_pool(pool)
    for i, v in pairs(_pool) do -- TODO: consider weighting
        table.insert(_keys, v)
    end
    CrissCross.Wheel.spin_wheel({card = wheel_card or card, container = container or card.ability.extra.wheel,                               
        ref_table = card.ability.extra, ref_value = 'effect_name', ret_value = 'name',                           
        duration = 1.5, offset = nil, count = #_pool, attributes = nil, forced_keys = _keys
    })
    local _key = string.sub(card.ability.extra.effect_name, 17, -1)
    card.ability.extra.effect = CrissCross.Developers.cheekyrotter.basic_prizes[_key]
    card.ability.extra.ret = {}
    for k, v in pairs(card.ability.extra.effect) do
        if (not CrissCross.Developers.cheekyrotter.prizes_key_exclude[k] == true) and v ~= 0 then
            card.ability.extra.ret[k] = v
        end
    end
end

SMODS.Attribute {
    key = "pz_delrice_idea2"
}
SMODS.Attribute {
    key = "pz_delrice_idea3"
}

SMODS.Attribute {
    key = "pz_delrice"
}

CrissCross.Prize {
    atlas = 'wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 0, y = 0},
    key = "delrice_mult",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['mult'].mult}}
    end
}

CrissCross.Prize {
    atlas = 'delrice_wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 0, y = 2},
    key = "delrice_mult2",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['mult2'].mult}}
    end
}

CrissCross.Prize {
    atlas = 'wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 1, y = 0},
    key = "delrice_chips",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['chips'].chips}}
    end
}

CrissCross.Prize {
    atlas = 'delrice_wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 1, y = 2},
    key = "delrice_chips2",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['chips2'].chips}}
    end
}

CrissCross.Prize {
    atlas = 'wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 2, y = 0},
    key = "delrice_xmult",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['xmult'].xmult}}
    end
}

CrissCross.Prize {
    atlas = 'delrice_wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 2, y = 2},
    key = "delrice_xmult2",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['xmult2'].xmult}}
    end
}

CrissCross.Prize {
    atlas = 'delrice_wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 1, y = 1},
    key = "delrice_dollars",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['dollars'].dollars}}
    end
}

CrissCross.Prize {
    atlas = 'delrice_wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 2, y = 1},
    key = "delrice_dollars2",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['dollars2'].dollars}}
    end
}

CrissCross.Prize {
    atlas = 'delrice_wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 3, y = 1 },
    key = "delrice_repetition",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['repetition'].repetitions}}
    end
}

CrissCross.Prize {
    atlas = 'wheel_smsymbols',
    attributes = {"pz_delrice"},

    pos = {x = 3, y = 0},
    key = "delrice_nothing",

    loc_vars = function(self, info_queue, card)
    end
}

CrissCross.Prize {
    atlas = 'delrice_wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 0, y = 0},
    key = "delrice_oneshot",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['oneshot'].xmult}}
    end
}

CrissCross.Prize {
    atlas = 'delrice_wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 1, y = 0},
    key = "delrice_evil",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['evil'].mult, 
        CrissCross.Developers.cheekyrotter.basic_prizes['evil'].xmult}}
    end
}

CrissCross.Prize {
    atlas = 'delrice_wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 2, y = 0},
    key = "delrice_greedy",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['greedy'].dollars, 
        CrissCross.Developers.cheekyrotter.basic_prizes['greedy'].xmult}}
    end
}

CrissCross.Prize {
    atlas = 'delrice_wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 3, y = 0},
    key = "delrice_risky",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['risky'].xmult, 
        CrissCross.Developers.cheekyrotter.basic_prizes['risky'].destroy_denom}}
    end
}

CrissCross.Prize {
    atlas = 'delrice_wheel_prizes',
    attributes = {"pz_delrice"},

    pos = {x = 0, y = 1},
    key = "delrice_costly",

    loc_vars = function(self, info_queue, card)
        return{ vars = {CrissCross.Developers.cheekyrotter.basic_prizes['costly'].xmult, 
        math.abs(CrissCross.Developers.cheekyrotter.basic_prizes['costly'].dollars)}}
    end
}