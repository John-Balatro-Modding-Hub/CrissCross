-- Contraptions

SMODS.draw_ignore_keys.keys_key_copier = true
SMODS.DrawStep({
    key = "keys_key_copier",
    order = 25,
    func = function(card, layer)
        if card.ability and card.config.center_key == "j_crcr_keys_key_copier" and type(G.GAME) == "table" and type (G.GAME.crisscross_unique_keys) == "table" and next(G.GAME.crisscross_unique_keys) and not (card.area and card.area.config.collection) then
            local key = G.GAME.crisscross_unique_keys[(math.floor(G.TIMERS.REAL) % #G.GAME.crisscross_unique_keys) + 1]

            local atlasandpos = G.P_CENTERS[string.gsub(key, "crisscrosskey", "c")]
            scale_mod = 0.07 + 0.02 * math.sin(1.8 * G.TIMERS.REAL) + 0.00 * math.sin((G.TIMERS.REAL - math.floor(G.TIMERS.REAL)) * math.pi * 14) * (1 - (G.TIMERS.REAL - math.floor(G.TIMERS.REAL))) ^ 3
            rotate_mod = 0.2 * math.sin(1.219 * G.TIMERS.REAL) + 0.00 * math.sin((G.TIMERS.REAL) * math.pi * 5) * (1 - (G.TIMERS.REAL - math.floor(G.TIMERS.REAL))) ^ 2

            G["shared_" .. atlasandpos.key] = G["shared_" .. atlasandpos.key] or SMODS.create_sprite(0, 0, G.CARD_W, G.CARD_H, atlasandpos.atlas, atlasandpos.pos)

            card.children.keys_key_copier = G["shared_" .. atlasandpos.key]
            card.children.keys_key_copier.role.draw_major = card
            card.children.keys_key_copier:draw_shader("dissolve", 0, nil, nil, card.children.center, scale_mod, rotate_mod, nil, 0.1)
            card.children.keys_key_copier:draw_shader("dissolve", nil, nil, nil, card.children.center, scale_mod, rotate_mod)
        end
    end,
	conditions = { vortex = false, facing = "front" },
})

SMODS.Atlas {
    key = "crcr_keychain_Machines",
    path = "phase2/The-Keychains/Machines.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "crcr_keychain_Roulette_Wheel",
    path = "phase2/The-Keychains/Roulette_Wheel.png",
    px = 64,
    py = 64,
}

-- Key Copier
SMODS.Joker {
    key = "keys_key_copier",

    atlas = "crcr_keychain_Machines",
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 5,

    sprite_args = {
        states = {
            up = {
                start_pos = { x = 0, y = 0 },
                frames = 1
            },
            down = {
                start_pos = { x = 1, y = 0 },
                frames = 1,
            },
        },
        default_state = 'up'
    },

    config = {
        contraption = true,
        extra = {
            is_up = true,
        }
    },

    eternal_compat = true,
    blueprint_compat = false,
    perishable_compat = false,

    mechanics = { "contraptions", "keys" },
    attributes = { "generation" },
    crcr_credits = {
        code = "Axyraandas",
        art = "Incognito",
        team = "The Keychains",
    },
    crank = function(self, card, source)
        G.E_MANAGER:add_event(Event({
            func = function()
                card.ability.extra.is_up = not card.ability.extra.is_up
                card:set_sprite_state(card.ability.extra.is_up and 'up' or 'down')
                return true
            end
        }))
        G.GAME.crisscross_keys = G.GAME.crisscross_keys or {}
        
        local random_owned_key = pseudorandom_element(G.GAME.crisscross_unique_keys, self.key)
        table.insert(G.GAME.crisscross_keys, random_owned_key)
        table.sort(G.GAME.crisscross_keys, function(a, b)
            return CrissCross.KEYS.Keys[a].order < CrissCross.KEYS.Keys[b].order
        end)
        SMODS.calculate_effect({
            message = "Copied " .. (random_owned_key and localize({set = "CrissCross_Keys", key = random_owned_key, type = "name_text"}) or "Nothing"),
            colour = G.C.SECONDARY_SET.crcr_keys_consumables
        }, card)
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

SMODS.Joker {
    key = "keys_key_roulette",

    atlas = "crcr_keychain_Machines",
    pos = { x = 1, y = 0 },
    rarity = 2,
    cost = 4,

    gear_atlas = "crcr_keychain_Roulette_Wheel",
    gear_pos = { 0.5, 0.85 },

    config = {
        contraption = true,
        extra = {
            active = false
        }
    },

    eternal_compat = true,
    blueprint_compat = true,
    perishable_compat = true,

    mechanics = { "contraptions", "wheel" },
    attributes = {},
    crcr_credits = {
        code = "Incognito",
        art = "Incognito",
        team = "The Keychains",
    },

    loc_vars = function(self, info_queue, card)
        return { vars = {} }
    end,
    calculate = function(self, card, context)
    end,
    crank = function(self, card, source) -- Located in The-Keychains/Opal/Compat
        local wheel = {}
        for i = 1, 8 do -- Thank you Opal goat
            wheel[#wheel + 1] = 'pz_crcr_key_red'
            wheel[#wheel + 1] = 'pz_crcr_key_black'
        end
        CrissCross.Wheel.spin_wheel({card = card, ref_table = card.ability, ref_value = 'extra', duration = 8, 
        count = 16, context = context, attributes = {'pz_key_roulette'}, forced_keys = wheel})
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
    generate_ui = function(self, info_queue, card, desc_nodes, specific_vars, full_UI_table)
        SMODS.Center.generate_ui(self, info_queue, card, desc_nodes, specific_vars, full_UI_table)
        local pool = SMODS.get_attribute_pool('pz_key_roulette')
        local cards = {}
        for k, v in ipairs(pool) do
            cards[#cards+1] = G.P_CENTERS[v]
        end
        
        for i = 1, 1, 2 do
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