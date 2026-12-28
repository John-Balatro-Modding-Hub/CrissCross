local booster_loc_vars = function(self, info_queue, card)   -- Taken from VRemade
    local cfg = (card and card.ability) or self.config
    return {
        vars = {
            math.min(cfg.choose + (G.GAME.modifiers.booster_choice_mod or 0),
                math.max(1, cfg.extra + (G.GAME.modifiers.booster_size_mod or 0))),
            math.max(1, cfg.extra + (G.GAME.modifiers.booster_size_mod or 0)) },
        key = "p_crcr_delrice_imbuing",
    }
end

local _boosters = {
    normal =    {weight = 4, cost = 4, x = 0, extra = 2, choose = 1},
    jumbo =     {weight = 2, cost = 6, x = 1, extra = 4, choose = 1},
    mega =      {weight = 2, cost = 8, x = 2, extra = 4, choose = 2}
}

for k, v in pairs(_boosters) do
    SMODS.Booster {
        key = "delrice_imbuing_"..k,
        weight = v.weight,
        kind = "crcr_delrice_imbuing",
        cost = v.cost,
        pos = { x = v.x, y = 2 },
        config = { extra = v.extra, choose = v.choose },
        group_key = "k_delrice_imbuing_pack",
        draw_hand = true,
        loc_vars = booster_loc_vars,
        mechanics = {"delrice_imbue"},
        atlas = "crcr_delrice_cards",
        crcr_credits = {
            art = "EDriGO",
            code = "cheekyrotter",
            team = { "Delicious Rice" }
        },

        ease_background_colour = function(self)
            ease_background_colour({
                new_colour = G.C.PURPLE, 
                special_colour = darken(G.C.PURPLE, 0.2), 
                contrast = 1.5
            })
        end,
        create_card = function(self, card, i)
            return  {
                set = "Joker",
                area = G.pack_cards,
                skip_materialize = true,
                key_append = "delrice_booster",
                attributes = {"crcr_delrice_imbuing"}
            }
        end,
        in_pool = function (self, args)
            local pool = SMODS.create_poll_pool({"crcr_delrice_imbuing"}, {types={"Joker"}, type="Joker", attributes={"crcr_delrice_imbuing"}, allow_duplicates=true})
            local unavailable = 0
            for ii,vv in ipairs(pool) do
                if vv.key == "UNAVAILABLE" then
                    unavailable = unavailable + 1
                end
            end
            local size = self.config.extra + (G.GAME.modifiers.booster_size_mod or 0)

            return (#pool - unavailable) >= size
        end
    }
end




SMODS.Consumable {
    key = 'delrice_boundless',
    set = 'Spectral',
    pos = { x = 2, y = 0 },
    atlas = "crcr_delrice_cards",
    crcr_credits = {
        art = "EDriGO",
        code = "cheekyrotter",
        team = { "Delicious Rice" }
    },
    use = function(self, card, area, copier)
        local _card = SMODS.add_card{
            set = "Joker",
            key_append = "delrice_spectral",
            attributes = {"crcr_delrice_imbuing"}
        }

        CrissCross.Developers.cheekyrotter.imbue(self, _card, area, copier, G.hand.cards, false)

        delay(0.3)
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.cards > 1 and G.jokers and #G.jokers.cards < G.jokers.config.card_limit
    end,
}


SMODS.Back {
    key = "delrice_overflow",
    pos = { x = 2, y = 1 },
    atlas = "crcr_delrice_cards",
    crcr_credits = {
        art = "EDriGO",
        code = "cheekyrotter",
        team = { "Delicious Rice" }
    },
    mechanics = { "delrice_imbue" },
    calculate = function(self, back, context)
        if context.discard and context.other_card.crcr_delrice_imbues then
            return {remove = true}
        end
        if context.individual and context.cardarea == G.play
        and not context.other_card.repetition_trigger and context.other_card.crcr_delrice_imbues 
        then
            -- print(context.other_card.repetition_trigger)
            -- print(context.other_card.crcr_delrice_imbues)
            -- Adapted from VRemade DNA
            local card_copied = SMODS.copy_card(context.other_card, { area = G.hand })
            card_copied.states.visible = nil

            G.E_MANAGER:add_event(Event({
                func = function()
                    card_copied:start_materialize()
                    return true
                end
            }))
            return {
                message = localize('k_copied_ex'),
                colour = G.C.CHIPS,
                func = function() -- This is for timing purposes, it runs after the message
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.calculate_context({ playing_card_added = true, cards = { card_copied } })
                            return true
                        end
                    }))
                end
            }
        end
    end

}