CrissCross.Developers.minty.Hat{
    key = "minty_gacha_hat",
    atlas = "crcr_minty_hats_ph1",
    pos = {x=0,y=1},
    mechanics = {"hats"},
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    config = {
        luck = 3,
        odds = 1000,
        cost = 3
    },
    loc_vars = function (self, info_queue, card)
        local luck,odds = SMODS.get_probability_vars(card, self.config.luck, self.config.odds, "crcr_gacha_hat_pull", false)
        local interest = math.floor(card.sell_cost/5)
        return {
            vars = {
                self.config.cost,
                luck/odds,
            }
        }
    end,
    get_attached_use_text = function (self, card)
        return {
            kind = "cost",
            title = localize("k_crcr_minty_pull"),
            --currency = localize("$"), --not passed cause it's the default
            ref_table = self.config,
            ref_value = "cost"
        }
    end,
    attached_can_use = function (self,card)
        return not card.ability.crcr_gacha_hat_pulled
    end,
    attached_use = function (self, card)
        local success = false
        if SMODS.pseudorandom_probability(card, "crcr_gacha_hat_pull", self.config.luck, self.config.odds) then
            success = true
            SMODS.add_card{
                key = "c_soul",
                area = G.consumeables
            }
        end
        card.ability.extra_value = (card.ability.extra_value or 0) - self.config.cost
        card:set_cost()
        SMODS.calculate_effect{message = success and localize("k_crcr_minty_gacha_success_"..math.random(3)) or localize("k_nope_ex"), card = card, sound = success and "explosion_release1" or "crcr_minty_nope", pitch = 1, volume = not success and 0.6 or nil, colour = success and G.C.GREEN or G.C.PURPLE}
        if success then
            self:apply(card, false)
            --card:highlight(false)
        else
            card.ability.crcr_gacha_hat_pulled = true
        end
    end,
    calculate = function (self, card, context)
        if context.end_of_round and context.main_eval then
            card.ability.crcr_gacha_hat_pulled = nil
            if card.sell_cost < 0 then
                local interest = math.floor(card.sell_cost/5)
                card.ability.extra_value = card.ability.extra_value + 1
                card:set_cost()
                return {
                    dollars = interest
                }
            end
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "minty_gacha_hat_card",
    atlas = "crcr_minty_hats_ph1",
    pos = {x=0,y=1},
    mechanics = {"hats"},
    compat_areas = {"jokers"},
    compat_types = {
        Joker = true
    },
    config = {
        luck = 3,
        odds = 1000,
        cost = 3
    },
    loc_vars = function (self, info_queue, card)
        local luck,odds = SMODS.get_probability_vars(card, self.config.luck, self.config.odds, "crcr_gacha_hat_pull", false)
        local interest = math.floor(card.sell_cost/5)
        return {
            vars = {
                card.ability.cost,
                luck/odds,
            }
        }
    end,
}