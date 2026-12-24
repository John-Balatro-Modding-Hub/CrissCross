SMODS.Atlas {
    key = "gamesets",
    path = "core/gamesets.png",
    px = 49,
    py = 49,
}

-- probably not the best way to do this? but whatever :shrug:
SMODS.ConsumableType {
	key = "Gameset",
	primary_colour = HEX("ac3232"),
	secondary_colour = HEX("ac3232"),
	collection_rows = { 1, 67, 1 },
	shop_rate = 0.0,
	loc_txt = {},
	default = "c_crcr_gameset_modest",
	no_collection = true,
}

SMODS.Consumable {
    key = "gameset_modest",
    set = "Gameset",
    atlas = "gamesets",
    pos = { x = 0, y = 0, },
    unlocked = true,
    discovered = true,
    no_collection = true,
    in_pool = function(...) return false end,

	display_size = { w = 49, h = 49 },
	no_mod_badges = true,
}

SMODS.Consumable {
    key = "gameset_madness",
    set = "Gameset",
    atlas = "gamesets",
    pos = { x = 1, y = 0, },
    unlocked = true,
    discovered = true,
    no_collection = true,
    in_pool = function(...) return false end,

    display_size = { w = 49, h = 49 },
	no_mod_badges = true,
}

SMODS.Consumable {
    key = "gameset_mysterious",
    set = "Gameset",
    atlas = "gamesets",
    pos = { x = 2, y = 0, },
    unlocked = true,
    discovered = true,
    no_collection = true,
    in_pool = function(...) return false end,

    display_size = { w = 49, h = 49 },
	no_mod_badges = true,
}

SMODS.RunSelectPage {
    key = 'gameset_choice',
    grid_size = {1, 3}, -- Custom grid size
    automatic_preview = true,
    type = 'Gameset',
    generate_pool = function(self)
        return {
            G.P_CENTERS["c_crcr_gameset_modest"],
            G.P_CENTERS["c_crcr_gameset_madness"],
            G.P_CENTERS["c_crcr_gameset_mysterious"],
        }
    end,
    handle_choice = function (self, choice, remove) -- We do this so we can't remove it. Surely there's a better way...
        SMODS.RunSelect.Setup.choices[self.key] = SMODS.RunSelect.Setup.choices[self.key] or {}
        if not remove then
            SMODS.RunSelect.Setup.choices[self.key] = choice.config.center.key
            if SMODS.RunSelect.Internals.preview_area then SMODS.RunSelect.Functions.populate_preview_ui(self.key, choice.config.center.key, self.silent) end
        end
    end,
    quick_start_text = function()
        if not G.PROFILES[G.SETTINGS.profile].last_choices['crcr_gameset_choice'] then return end
        return localize({type = 'name_text', set = 'Gameset', key = G.PROFILES[G.SETTINGS.profile].last_choices['crcr_gameset_choice']})
    end,
    set_default = function(self, choice)
        return G.P_CENTERS[choice] and choice or 'c_crcr_gameset_modest'
    end,
    start_run = function(self, choice)
        G.GAME.crcr_gameset = choice
        if choice == "c_crcr_gameset_modest" then
            if G.P_CENTERS[SMODS.RunSelect.Setup.choices["deck_choice"]].mechanics then
                for _, key in ipairs(G.P_CENTERS[SMODS.RunSelect.Setup.choices["deck_choice"]].mechanics) do
                    local mechanic = CrissCross.Mechanics[key]
                    G.GAME.crcr_enabled_mechanics = G.GAME.crcr_enabled_mechanics or {}
                    G.GAME.crcr_enabled_mechanics[key] = true

                    if mechanic.enable then
                        mechanic.enable(true)
                    end
                    if mechanic.run_start then
                        mechanic.run_start(false)
                    end
                end
            else
                G.GAME.crcr_open_mechanic_pack = true
            end
        elseif choice == "c_crcr_gameset_madness" then
            G.GAME.crcr_enabled_mechanics = G.GAME.crcr_enabled_mechanics or {}
            for key, mechanic in pairs(CrissCross.Mechanics) do
                G.GAME.crcr_enabled_mechanics[key] = true

                if mechanic.enable then
                    mechanic.enable(true)
                end
                if mechanic.run_start then
                    mechanic.run_start(false)
                end
            end
        end
    end,
}

SMODS.RunSelectPage {
    key = 'mechanics_choice',
    grid_size = {2, 6},
    automatic_preview = true,
    type = 'Mechanic',
    selection_limit = 100,
    optional = function(self)
        return SMODS.RunSelect.Setup.choices["crcr_gameset_choice"] == "c_crcr_gameset_mysterious"
    end,
    selected_text = function(self, selection)
        local count = 0
        for _, mechanic in pairs(selection or {}) do
            count = count + 1
        end
        return count
    end,
    generate_pool = function(self)
        local pool = {}
        local mechanics_from_back = {}

        if SMODS.RunSelect.Setup.choices["deck_choice"] and G.P_CENTERS[SMODS.RunSelect.Setup.choices["deck_choice"]].mechanics then
            for _, mechanic in ipairs(G.P_CENTERS[SMODS.RunSelect.Setup.choices["deck_choice"]].mechanics) do
                mechanics_from_back[mechanic] = true
            end
        end

        for _, mechanic in pairs(G.P_CENTER_POOLS.Mechanic) do
            if not mechanics_from_back[mechanic.original_key] then
                pool[#pool + 1] = mechanic
            end
        end

        return pool
    end,
    start_run = function(self, choice)
        -- is this check required? i dont want to find out
        if SMODS.RunSelect.Setup.choices["crcr_gameset_choice"] == "c_crcr_gameset_mysterious" then
            G.GAME.crcr_enabled_mechanics = G.GAME.crcr_enabled_mechanics or {}

            -- override. do this cleaner maybe?
            if G.P_CENTERS[SMODS.RunSelect.Setup.choices["deck_choice"]].mechanics then
                for _, key in ipairs(G.P_CENTERS[SMODS.RunSelect.Setup.choices["deck_choice"]].mechanics) do
                    local mechanic = CrissCross.Mechanics[key]
                    G.GAME.crcr_enabled_mechanics[key] = true

                    if mechanic.enable then
                        mechanic.enable(true)
                    end
                    if mechanic.run_start then
                        mechanic.run_start(false)
                    end
                end
            end

            for mechanic, enabled in pairs(choice) do
                local obj = G.P_CENTERS[mechanic]
                local original_key = obj.original_key

                if not G.GAME.crcr_enabled_mechanics[original_key] then
                    if obj.enable then
                        obj.enable(true)
                    end
                    if obj.run_start then
                        obj.run_start(false)
                    end
                end

                G.GAME.crcr_enabled_mechanics[original_key] = enabled
            end
        end
    end,
}

local ease_ante_ref = ease_ante
function ease_ante(mod, ...)
    if mod > 0 then G.GAME.crcr_antes_passed = (G.GAME.crcr_antes_passed or 0) + mod end
    return ease_ante_ref(mod, ...)
end

-- more superrogue rips ....
local update_shopref = Game.update_shop
function Game.update_shop(self, dt)
    update_shopref(self, dt)
    if G.GAME.crcr_gameset == "c_crcr_gameset_modest" and (G.GAME.crcr_antes_passed or 0) >= 1 then
        G.GAME.crcr_antes_passed = 0

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            func = function()
                if G.STATE_COMPLETE then
                    local card = Card(G.play.T.x + G.play.T.w / 2 - G.CARD_W * 1.27 / 2,
                        G.play.T.y + G.play.T.h / 2 - G.CARD_H * 1.27 / 2, G.CARD_W * 1.27, G.CARD_H * 1.27,
                        G.P_CARDS.empty,
                        G.P_CENTERS["p_crcr_mechanic_pack"],
                        { bypass_discovery_center = true, bypass_discovery_ui = true })
                    card.cost = 0
                    card.states.drag.can = false
                    card.no_ui = true
                    G.FUNCS.use_card({ config = { ref_table = card } })
                    card:start_materialize()
                    return true
                end
            end
        }))
    end
end

local crcr_dont_open_mechanic_pack = false

local atr = Back.apply_to_run
Back.apply_to_run = function(self, ...)
    atr(self, ...)
    crcr_dont_open_mechanic_pack = false
end

local lu = love.update
function love.update(...)
    lu(...)
    if G.STAGE == G.STAGES.MAIN_MENU then
        crcr_dont_open_mechanic_pack = false
    end
end

local update_blindselectref = Game.update_blind_select
function Game.update_blind_select(self, dt)
    update_blindselectref(self, dt)

    if G.GAME.crcr_open_mechanic_pack and not crcr_dont_open_mechanic_pack then
        crcr_dont_open_mechanic_pack = true
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            func = function()
                if G.STATE_COMPLETE then
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            if G.blind_select and not G.blind_select.alignment.offset.py then
                                G.blind_select.alignment.offset.py = G.blind_select.alignment.offset.y
                                G.blind_select.alignment.offset.y = G.ROOM.T.y + 39
                            end
                            return true;
                        end
                    }))
                    local card = Card(G.play.T.x + G.play.T.w / 2 - G.CARD_W * 1.27 / 2,
                        G.play.T.y + G.play.T.h / 2 - G.CARD_H * 1.27 / 2, G.CARD_W * 1.27,
                        G.CARD_H * 1.27,
                        G.P_CARDS.empty,
                        G.P_CENTERS["p_crcr_mechanic_pack"],
                        { bypass_discovery_center = true, bypass_discovery_ui = true })
                    card.cost = 0
                    card.states.hover.can = false
                    card.no_ui = true
                    G.FUNCS.use_card({ config = { ref_table = card } })
                    card:start_materialize()
                    G.CONTROLLER.locks.use = nil
                    return true
                end
                return true;
            end
        }))
    end
end

-- clear add mechanic
local g_funcs_use_card = G.FUNCS.use_card
G.FUNCS.use_card = function(...)
    g_funcs_use_card(...)
    G.GAME.crcr_open_mechanic_pack = nil
end

-- Removes skip button from mechanic pack
-- From stocking stuffer
local skip_booster = G.FUNCS.can_skip_booster
G.FUNCS.can_skip_booster = function(e)
    if booster_obj and booster_obj.key == 'p_crcr_mechanic_pack' then
        e.config.button = nil
        e.config.colour = G.C.CLEAR
        e.children[1] = nil
        return
    end
    return skip_booster(e)
end
