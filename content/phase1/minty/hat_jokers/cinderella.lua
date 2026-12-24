SMODS.Joker{
    key = "minty_cinderella",
    atlas = "minty_hats_ph1",
    pos = {x=1,y=4},
    mechanics = {"hats"},
    crcr_credits = {
        art = "minty",
        code = "minty",
    },
    crcr_paired_hat = "c_crcr_minty_glass_hat_card",
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.m_glass
        info_queue[#info_queue+1] = G.P_CENTERS.c_crcr_minty_glass_hat_card
    end,
    calculate = function (self, card, context)
        if context.setting_blind and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            local glasses = {}
            for i,v in ipairs(G.playing_cards) do
                if SMODS.has_enhancement(v, "m_glass") and not v.ability.crcr_minty_glass_hat then
                    glasses[#glasses+1] = v
                end
            end
            if #glasses > 0 then
                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                local target = pseudorandom_element(glasses, "crcr_cinderella_glassblowing")
                local newcard
                draw_card(target.area, G.play, nil, "up", nil, target)
                delay(2)
                G.E_MANAGER:add_event(Event{
                    func = function ()
                        SMODS.destroy_cards(target, {immediate = true, pinch_anim = true})
                        return true
                    end
                })
                G.E_MANAGER:add_event(Event{
                    func = function ()
                        newcard = SMODS.create_card{
                            key = "c_crcr_minty_glass_hat_card",
                            area = G.play
                        }
                        return true
                    end
                })
                delay(2)
                G.E_MANAGER:add_event(Event{
                    func = function ()
                        draw_card(G.play, G.consumeables, nil, "up", nil, newcard)
                        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - 1
                        return true
                    end
                })
            end
        end
    end
}