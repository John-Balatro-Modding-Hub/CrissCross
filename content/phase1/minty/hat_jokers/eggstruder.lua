SMODS.Joker{
    key = "minty_eggmaster",
    atlas = "minty_hats_ph1",
    pos = {x=0,y=4},
    mechanics = {"hats"},
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    crcr_paired_hat = "c_crcr_minty_egg_hat_card",
    config = {
        extra = {
            xblindsize = 1.15,
            disgusting = false
        }
    },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.c_crcr_minty_egg_hat_card
        return {
            vars = {
                card.ability.extra.xblindsize
            }
        }
    end,
    calculate = function (self, card, context)
        if context.setting_blind and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            local egg = SMODS.add_card{
                key = self.crcr_paired_hat,
                area = G.consumeables
            }
            G.E_MANAGER:add_event(Event{
                func = function ()
                    if G.GAME.blind.disabled then return true end
                    card.ability.extra.disgusting = true
                    SMODS.calculate_effect{message = localize("k_crcr_minty_gross_el"), card = G.GAME.blind}
                    return true
                end
            })
            return {
                message = localize("k_crcr_minty_extruded_el"),
                message_card = egg
            }
        end

        if context.after and card.ability.extra.disgusting and not G.GAME.blind.disabled then --TODO this can stop a win, add a condition to prevent that
            return {
                xblindsize = card.ability.extra.xblindsize
            }
        end

        if context.end_of_round and context.main_eval then
            card.ability.extra.disgusting = false
        end
    end
}