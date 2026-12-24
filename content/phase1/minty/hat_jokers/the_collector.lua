SMODS.Joker{
    key = "minty_collector",
    atlas = "minty_hats_ph1",
    pos = {x=4,y=3},
    mechanics = {"hats"},
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    crcr_paired_hat = "c_crcr_minty_baseball_hat_card",
    rarity = 3,
    cost = 6,
    set_card_type_badge = function (self, card, badges)
        badges[#badges+1] = create_badge(localize("k_crcr_minty_mythic_rare"), mix_colours(G.C.RED, G.C.PURPLE, 0.5), G.C.WHITE, 1)
    end,
    get_weight = function (self, weight, args)
        return weight*0.5
    end,
    config = {
        extra = {
            chips = 0,
            mult = 0,
            xmult = 1,
            chipgain = 1,
            multgain = 0.5,
            xmultgain = 0.1,
            legend_multiplier = 1.25
        }
    },
    loc_vars = function (self, info_queue, card)
        local key = self.key

        if G.jokers and G.jokers.cards then
            for i, v in ipairs(G.jokers.cards) do
                if v ~= card and v:is_rarity("Legendary") then
                    key = key.."_alt"
                    break
                end
            end
        end

        return {
            vars = {
                card.ability.extra.chipgain,
                card.ability.extra.chips,
                card.ability.extra.multgain,
                card.ability.extra.mult,
                card.ability.extra.xmultgain,
                card.ability.extra.xmult,
                card.ability.extra.legend_multiplier,
            },
            key = key
        }
    end,
    calculate = function (self, card, context)
        if context.before and (G.jokers and G.jokers.cards) then
            local scaled = false --probably unnecessary but someone could invent a "this joker gives x5 mult but loses all other traits" hat or st
            for i,v in ipairs(G.jokers.cards) do
                if v ~= card then
                    if v:is_rarity("Common") then
                        local _,amt = SMODS.scale_card(card, {
                            ref_table = card.ability.extra,
                            ref_value = "chips",
                            scalar_value = "chipgain",
                            no_message = true
                        })
                        if amt and amt ~= 0 then scaled = true end
                    end
                    if v:is_rarity("Uncommon") then
                        local _,amt = SMODS.scale_card(card, {
                            ref_table = card.ability.extra,
                            ref_value = "mult",
                            scalar_value = "multgain",
                            no_message = true
                        })
                        if amt and amt ~= 0 then scaled = true end
                    end
                    if v:is_rarity("Rare") then
                        local _,amt = SMODS.scale_card(card, {
                            ref_table = card.ability.extra,
                            ref_value = "xmult",
                            scalar_value = "xmultgain",
                            no_message = true
                        })
                        if amt and amt ~= 0 then scaled = true end
                    end
                end
            end

            if scaled then
                return {
                    message = localize("k_upgrade_ex")
                }
            end
        end

        if context.joker_main then
            return {
                chips = card.ability.extra.chips,
                mult = card.ability.extra.mult,
                xmult = card.ability.extra.xmult
            }
        end

        if context.end_of_round and context.main_eval then
            local scaled = false --this time we *do* need it :V
            for i,v in ipairs(G.jokers.cards) do
                if v ~= card then
                    if v:is_rarity("Legendary") then
                        local _,amt1 = SMODS.scale_card(card, {
                            ref_table = card.ability.extra,
                            ref_value = "chips",
                            operator = "X",
                            scalar_value = "legend_multiplier",
                            no_message = true
                        })
                        if amt1 and amt1 ~= 0 then scaled = true end
                        local _,amt2 = SMODS.scale_card(card, {
                            ref_table = card.ability.extra,
                            ref_value = "mult",
                            operator = "X",
                            scalar_value = "legend_multiplier",
                            no_message = true
                        })
                        if amt2 and amt2 ~= 0 then scaled = true end
                        local _,amt3 = SMODS.scale_card(card, {
                            ref_table = card.ability.extra,
                            ref_value = "xmult",
                            operator = "X",
                            scalar_value = "legend_multiplier",
                            no_message = true
                        })
                        if amt3 and amt3 ~= 0 then scaled = true end
                    end
                end
            end

            if scaled then
                return {
                    message = localize("k_upgrade_ex")
                }
            end
        end
    end
}
