SMODS.RunSelectPage{
    key = "haberdasher_starter_choice",
    automatic_preview = true,
    random_select = true,
    page = 3,
    quick_start_text = function ()
        if SMODS.RunSelect.Setup.choices.deck_choice ~= "b_crcr_minty_hat" then return nil end
        local last_key = G.PROFILES[G.SETTINGS.profile].last_choices.crcr_haberdasher_starter_choice
        if last_key and G.P_CENTERS[last_key] then
            return localize{
                type = "name_text",
                set = "Joker",
                key = last_key
            }
        else
            return localize("k_none")
        end
    end,
    optional = function (self)
        return SMODS.RunSelect.Setup.choices.deck_choice == "b_crcr_minty_hat" and #self.pool > 0
    end,
    generate_pool = function (self)
        local starters = {}
        for _,joker in ipairs(G.P_CENTER_POOLS.Joker) do
            if joker.crcr_paired_hat then
                starters[#starters+1] = joker
            end
        end
        return starters
    end,
    create_selection_card = function (self, key, index, area)
        local starter = SMODS.create_card{
            key = key,
            bypass_discovery_center = true,
            area = area,
            no_edition = true
        }
        starter.bypass_discovery_ui = true
        return starter
    end,
    selected_text = function (self, selection)
        if G.P_CENTERS[selection or ""] then
            return localize{
                type = "name_text",
                set = "Joker",
                key = selection
            }
        else
            return localize("k_none")
        end
    end,
    start_run = function (self, choice)
        G.E_MANAGER:add_event(Event{
            func = function ()
                if not (G.jokers and G.consumeables) then return false end

                local starter = SMODS.add_card{
                    key = choice,
                    no_edition = true
                }

                G.GAME.crcr_minty_hat_starter = choice
                G.GAME.crcr_minty_boosted_hat_key = starter.config.center.crcr_paired_hat

                local hat = SMODS.add_card{
                    key = starter.config.center.crcr_paired_hat,
                    area = G.consumeables
                }

                return true
            end, blockable = false, blocking = false
        })
    end
}