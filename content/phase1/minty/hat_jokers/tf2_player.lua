-- all jokers can wear 1 more hat, +something? per hat on owned jokers?
SMODS.Joker{
    key = "minty_tf2",
    atlas = "minty_hats_ph1",
    pos = {x=2,y=3},
    mechanics = {"hats"},
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    rarity = 2,
    cost = 5, --it would be funny to make this free cause tf2 is f2p now but i don't think it would be remotely balanced. so. also showing my age with "f2p now" like it hasn't been f2p for FAR longer than it was ever a paid game
    config = {
        extra = {
            extra_hats = 1,
            hat_mult = 2,
            unusual = nil
        }
    },
    set_card_type_badge = function (self, card, badges)
        if card.ability.extra.unusual == nil then
            card.ability.extra.unusual = SMODS.pseudorandom_probability(card, "crcr_minty_unusual_hat"..(card.area and card.area.config.collection and "_fake" or ""), 1, 150)
            --if card.cheevocheck then card.ability.extra.unusual = true end
            if card.ability.extra.unusual and not (card.area and card.area.config.collection) then
                check_for_unlock{type="unusual_hat"}
            end
        end

        local unusual = card.ability.extra.unusual

        badges[#badges+1] = create_badge(localize(unusual and "k_crcr_minty_unusual" or "k_crcr_minty_not_unusual"), unusual and HEX("8650AC") or G.C.RARITY[2], G.C.WHITE, 1)
    end,
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                card.ability.extra.extra_hats,
                card.ability.extra.extra_hats == 1 and "" or "s",
                card.ability.extra.hat_mult
            }
        }
    end,
    add_to_deck = function (self, card, from_debuff)
        G.GAME.crcr_joker_hat_capacity_mod = (G.GAME.crcr_joker_hat_capacity_mod or 0) + card.ability.extra.extra_hats
    end,
    remove_from_deck = function (self, card, from_debuff)
        G.GAME.crcr_joker_hat_capacity_mod = (G.GAME.crcr_joker_hat_capacity_mod or 0) - card.ability.extra.extra_hats
    end,
    calculate = function (self, card, context)
        if context.joker_main then
            local hatcount = 0
            for i,v in ipairs(G.jokers.cards) do
                if v.ability.crcr_hats then hatcount = hatcount + #v.ability.crcr_hats end
            end

            return {
                mult = card.ability.extra.hat_mult * hatcount
            }
        end
    end
}
