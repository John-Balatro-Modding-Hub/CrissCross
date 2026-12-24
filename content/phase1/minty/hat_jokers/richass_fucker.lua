SMODS.Joker{
    key = "minty_richass_fucker",
    atlas = "minty_hats_ph1",
    pos = {x=3,y=4},
    mechanics = {"hats"},
    attributes = {"economy"},
    crcr_paired_hat = "c_crcr_minty_banker_hat_card",
    config = {
        extra = {
            dollars = 3,
            scored = false,
            rank = "Ace",
            rank_id = 14,
            suit = "Spades"
        }
    },
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    set_ability = function (self, card, initial, delay_sprites)
        if G.STAGE == G.STAGES.RUN and not G.SETTINGS.paused and (G.playing_cards and next(G.playing_cards)) then
            local valid_cards = {}
            for i,v in ipairs(G.playing_cards) do
                if not SMODS.has_no_rank(v) and not SMODS.has_no_suit(v) then
                    valid_cards[#valid_cards+1] = v
                end
            end
            local chosen_card = pseudorandom_element(valid_cards, "crcr_richass_card_selection")
            card.ability.extra.rank = chosen_card.base.value
            card.ability.extra.rank_id = chosen_card:get_id()
            card.ability.extra.suit = chosen_card.base.suit
        end
    end,
    calculate = function (self, card, context)
        if not card.ability.extra.scored and context.individual and context.other_card:get_id() == card.ability.extra.rank_id and context.other_card:is_suit(card.ability.extra.suit) then
            card.ability.extra.scored = true
            return {
                message = localize("k_crcr_richass_goodjob"),
                message_card = card
            }
        end

        if context.end_of_round and context.main_eval then
            local valid_cards = {}
            for i,v in ipairs(G.playing_cards) do
                if not SMODS.has_no_rank(v) and not SMODS.has_no_suit(v) then
                    valid_cards[#valid_cards+1] = v
                end
            end
            local chosen_card = pseudorandom_element(valid_cards, "crcr_richass_card_selection")
            card.ability.extra.rank = chosen_card.base.value
            card.ability.extra.rank_id = chosen_card:get_id()
            card.ability.extra.suit = chosen_card.base.suit
        end
    end,
    calc_dollar_bonus = function (self, card)
        local hat_kind_count = CrissCross.Developers.minty.count_hats().unique_count
        local target_scored = card.ability.extra.scored
        card.ability.extra.scored = false
        SMODS.calculate_effect{message = localize("k_reset"), card = card}

        return target_scored and hat_kind_count*card.ability.extra.dollars or 0
    end,
    loc_vars = function (self, info_queue, card)
        local hat_kind_count = CrissCross.Developers.minty.count_hats().unique_count

        return {
            vars = {
                card.ability.extra.dollars,
                card.ability.extra.rank, card.ability.extra.suit,
                hat_kind_count*card.ability.extra.dollars, localize(card.ability.extra.scored and "k_active" or "k_inactive")
            }
        }
    end
}