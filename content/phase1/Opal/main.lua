SMODS.Atlas {
    key = "wheel_cards",
    path = "phase1/Opal/credits.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "wheel",
    path = "phase1/Opal/wheel.png",
    px = 100,
    py = 100,
}

SMODS.Atlas {
    key = "wheel_prizes",
    path = "phase1/Opal/prizes.png",
    px = 30,
    py = 30,
}

SMODS.Atlas {
    key = "wheel_blinds",
    path = "phase1/Opal/blinds.png",
    px = 34,
    py = 34,
    atlas_table = 'ANIMATION_ATLAS',
    frames = 21
}

SMODS.Atlas {
    key = "wheel_smsymbols",
    path = "phase1/Opal/symbols.png",
    px = 30,
    py = 30,
}

CrissCross.Developer {
    name = "Opal",
    colour = HEX "E096DF",
    atlas = "crcr_wheel_cards",
    pos = { x = 0, y = 0 },
}

CrissCross.Mechanic {
    key = "wheel",
    atlas = "wheel_cards",
    colour = G.C.GOLD,
    pos = { x = 1, y = 0 },
    crcr_credits = {
        art = "Opal",
        code = "Opal"
    }
}

SMODS.Joker{
    key = 'gambler',
    atlas = 'wheel_cards',
    pos = {x=0, y=1},
    rarity = 1,
    cost = 4,
    config = {extra = {}},
    mechanics = {'wheel'},
    attributes = {'mult', 'chips', 'xmult'},
    crcr_credits = {
        art = "Opal",
        code = "Opal"
    },
    calculate = function(self, card, context)
        if context.joker_main then
            if not context.blueprint then
                CrissCross.Wheel.spin_wheel({card = card, ref_table = card.ability, ref_value = 'extra', duration = 3, count = 12, context = context, attributes = {'pz_prize'}})
                return card.ability.extra
            else
                context.blueprint_copier.ability.crcr_wheel_container = {}
                CrissCross.Wheel.spin_wheel({card = context.blueprint_copier, ref_table = context.blueprint_copier.ability, ref_value = 'crcr_wheel_res', duration = 3, count = 12,
                                            container = context.blueprint_copier.ability.crcr_wheel_container, attributes = {'pz_prize'}})
                return context.blueprint_copier.ability.crcr_wheel_res
            end
        end
    end,
}

CrissCross.Wheel.slot_machine_bonuses = {
    cherry = {mult = 0, xmult = 0.5},
    grape = {mult = 2, xmult = 0.75},
    bell = {mult = 10, xmult = 1.2},
    banana = {mult = 5, xmult = 1.0},
    orange = {mult = 2, xmult = 0.75},
    seven = {mult = 17, xmult = 1.7},
}

SMODS.Joker{
    key = 'slot_machine',
    atlas = 'wheel_cards',
    pos = {x=1, y=1},
    mechanics = {'wheel'},
    attributes = {'mult', 'xmult'},
    crcr_credits = {
        art = "Opal",
        code = "Opal"
    },
    config = {extra = {symbols = {}, mult = 10, xmult = 1.0}},
    rarity = 2,
    cost = 6,
    blueprint_compat = false,
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.mult, card.ability.extra.xmult}}
    end,
    calculate = function(self, card, context)
        if context.joker_main and not context.blueprint then
            card.ability.extra.wheels = {{},{},{}}
            card.ability.extra.symbols = {}
            local _weights = {pz_crcr_cherry = 7, pz_crcr_grape = 3, pz_crcr_bell = 2, pz_crcr_banana = 3, pz_crcr_orange = 4}
            local _keys = {'pz_crcr_seven'}
            for k, v in pairs(_weights) do
                for i = 1, v do
                    _keys[#_keys+1] = k
                end
            end
            pseudoshuffle(_keys)
            for i = 1, 3 do
                    CrissCross.Wheel.spin_wheel({card = card, container = card.ability.extra.wheels[i], 
                    ref_table = card.ability.extra, ref_value = 'symbols', ret = 'add', ret_value = 'name', 
                    duration = 1.5, offset = {x = (i-2)*3, y = 0}, count = 20, attributes = {'pz_slot_machine'}, forced_keys = _keys})
            end
            local tot = {}
            for k, v in ipairs(card.ability.extra.symbols) do
                v = string.gsub(v,'pz_crcr_', '')
                tot[v] = tot[v] and tot[v]+1 or 1
            end
            for k, v in pairs(tot) do
                if v == 2 then
                    return{mult = card.ability.extra.mult + CrissCross.Wheel.slot_machine_bonuses[k].mult}
                elseif v == 3 then
                    if k == 'seven' then check_for_unlock({type = 'crcr_hit_jackpot'}) end
                    return{xmult = card.ability.extra.xmult + CrissCross.Wheel.slot_machine_bonuses[k].xmult}
                end
            end
        end
    end,
    generate_ui = function(self, info_queue, card, desc_nodes, specific_vars, full_UI_table)
        SMODS.Center.generate_ui(self, info_queue, card, desc_nodes, specific_vars, full_UI_table)
        local pool = SMODS.get_attribute_pool('pz_slot_machine')
            local cards = {}
            for k, v in ipairs(pool) do
                cards[#cards+1] = G.P_CENTERS[v]
            end
            
            for i = 1, 5, 2 do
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
                _nodes[#_nodes+1] = {n=G.UIT.B, config = {w = i == 1 and 0.7 or 0.2, h = 0.1}}
                _nodes[#_nodes+1] = {n=G.UIT.O, config = {object = Sprite(0,0,0.4,0.4,G.ASSET_ATLAS[cards[i+1].atlas],cards[i+1].pos)}}
                for k, v in ipairs(_dn2[#_dn2]) do
                    if v.config.colour == G.C.MULT then v.config.scale = 0.3 else v.config.scale = 0.22 end
                    if v.nodes then for k2, v2 in ipairs(v.nodes) do v2.config.scale = 0.3 end end
                    _nodes[#_nodes+1] = v
                end
                local bleh = {n=G.UIT.R, config = {align = 'cm', padding = 0.02, no_fill = true}, nodes = {{n=G.UIT.R, config = {align = 'cm', padding = 0.02, no_fill = true}, nodes = _nodes}}}
                desc_nodes[#desc_nodes+1] = {bleh}
            end
    end,
}

SMODS.Joker{
    key = 'saving_throw',
    atlas = 'wheel_cards',
    pos = {x=2, y=1},
    mechanics = {'wheel'},
    crcr_credits = {
        art = "Opal",
        code = "Opal"
    },
    attributes = {'prevents_death'},
    rarity = 2,
    cost = 5,
    blueprint_compat = false,
    config = {extra = {nos = 1, wheel = {}, result = nil}},
    loc_vars = function(self, info_queue, card)
        return{ vars = {card.ability.extra.nos, card.ability.extra.nos > 1 and "Nos" or "No"}}
    end,
    calculate = function(self, card, context)
        if context.crcr_wheel_after and not context.blueprint then
            if (G.GAME.current_round.hands_left == 0) and (G.GAME.chips < G.GAME.blind.chips) then
                local _fks = {'pz_crcr_yes'}
                for i = 1, card.ability.extra.nos do
                    _fks[#_fks+1] = 'pz_crcr_no'
                end
                CrissCross.Wheel.spin_wheel({card = card,
                ref_table = card.ability.extra, ref_value = 'result', ret_value = 'name',
                duration = 12, count = card.ability.extra.nos+1, attributes = {'pz_yes_no'}, forced_keys = _fks})
            end
        end
        if context.game_over and not context.blueprint then
            if card.ability.extra.result == 'pz_crcr_yes' then
                card.ability.extra.nos = card.ability.extra.nos + 1
                return{saved = "b_winning_ex"}
            end
        end
    end,
}

SMODS.Blind{
    key = 'gambler',
    boss = {min = 3},
    config = {extra = {}},
    atlas = 'wheel_blinds',
    boss_colour = HEX('d1b53e'),
    mechanics = {'wheel'},
    attributes = {'economy', 'lose_economy'},
    press_play = function(self)
        G.GAME.blind.crcr_wheel = {}
        local _fks = {'pz_crcr_green'}
        local bet = math.ceil(G.GAME.dollars/4)
        for i = 1, 18 do
            _fks[#_fks+1] = 'pz_crcr_red'
            _fks[#_fks+1] = 'pz_crcr_black'
        end
        CrissCross.Wheel.spin_wheel({container = G.GAME.blind.crcr_wheel, ref_table = G.GAME.blind, ref_value = 'extra', ret_value = 'name',
        duration = 8, count = 37, offset = {x=0, y=1}, scale = 8.0, forced_keys = _fks})
        if G.GAME.blind.extra == 'pz_crcr_red' then
            ease_dollars(bet)
        else
            ease_dollars(-bet)
        end
    end,
}

SMODS.Achievement{
    key = "crcr_jackpot",
    hidden_name = true,
    hidden_text = true,
    unlock_condition = function(self, args)
        if args and args.type == "crcr_hit_jackpot" then
            return true
        end
    end,
}