local keys = {
    "nothing",
    "risky",
    "costly",
    "oneshot",
    "evil",
    "greedy",
}

local c_keys = {}
for i, v in ipairs(keys) do 
    table.insert(c_keys, "pz_crcr_delrice_"..v)
end
SMODS.add_attribute("pz_delrice_idea3", c_keys)

SMODS.Joker{
    key = 'delrice_idea3',
    atlas = 'delrice_cards_phase2',
    pos = { x = 2, y = 0 },
      crcr_credits = {
        art = "EDriGO",
        code = "cheekyrotter",
        team = { "Delicious Rice" }
    },

    mechanics = {'wheel', 'delrice_imbue'},
    attributes = {"crcr_delrice_imbuing", "mult", "xmult", "chance", "economy", "lose_economy"},
    config = {max_highlighted = 4, extra = {effect_name = "pz_crcr_delrice_nothing", effect = CrissCross.Developers.cheekyrotter.basic_prizes["nothing"], wheels = {}}},
    rarity = 2,
    cost = 5,
    blueprint_compat = false,
    loc_vars = function(self, info_queue, card)
        -- info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.extra.effect_name]
        -- return { vars = {localize({set = "crcr_Prize", type = "name_text", key = card.ability.extra.effect_name})}}
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play 
        and CrissCross.Developers.cheekyrotter.is_imbued_by(card, context.other_card) and not context.blueprint 
        then
            card.ability.extra.wheels[#card.ability.extra.wheels + 1] = {}  
            CrissCross.Developers.cheekyrotter.wheel_prizes(card, "pz_delrice_idea3", context.other_card, card.ability.extra.wheels[#card.ability.extra.wheels])
            local ret = copy_table(card.ability.extra.ret)
            local d_nom = card.ability.extra.effect.destroy_denom
            if d_nom and d_nom ~= 0 then
                if d_nom == 1 or SMODS.pseudorandom_probability(card, "dr_idea2_destroy", 1, d_nom, nil, true) then
                    context.other_card.noooooyouinstaKILLEDmewhatthefuckiswrongwithyou = true
                end
            end
            return ret
        end
        if context.destroying_card then
            if context.destroying_card.noooooyouinstaKILLEDmewhatthefuckiswrongwithyou == true then
                return {remove = true}
            end
        end
        if context.after then
            card.ability.extra.wheels = {}
        end
    end,
    generate_ui = function(self, info_queue, card, desc_nodes, specific_vars, full_UI_table) 
        CrissCross.Developers.cheekyrotter.prizes_generate_ui(self, info_queue, card, desc_nodes, specific_vars, full_UI_table, "pz_delrice_idea3")
    end
}
