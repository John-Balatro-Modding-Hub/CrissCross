-- Note to alexi/foo: please add `context.crcr_wdg_brew_potion` thanks

CrissCross.WingGaster.ingredient_areas = {
	'jokers',
	'consumeables',
    'crcr_dice_area'
}

-- #region Potion Generation

--- Gets the registered combo for 2 card types, if any
--- @param card_type_1 {set: string, rarity: any?}
--- @param card_type_2 {set: string, rarity: any?}?
--- @param no_recurse boolean? internal parameter, don't provide
--- @return string?
function CrissCross.WingGaster.get_potion_combo(card_type_1, card_type_2, no_recurse)
    if not card_type_2 then return "c_crcr_wdg_potion_mundane" end
    if not no_recurse then
        local result = CrissCross.WingGaster.get_potion_combo(card_type_2, card_type_1, true)
        if result then return result end
    end
    local table = G.GAME.crcr_wdg_potions or {}
    table = table[card_type_1.set]
    if table then
        if card_type_1.rarity then
            table = table[card_type_1.rarity]
        end
        if table then
            table = table[card_type_2.set]
            if table then
                if card_type_2.rarity then
                    table = table[card_type_2.rarity]
                end
                return table
            end
        end
    end
end

--- sets the registered combo for 2 card types
--- @param card_type_1 {set: string, rarity: any?}
--- @param card_type_2 {set: string, rarity: any?}
--- @param key string
function CrissCross.WingGaster.set_potion_combo(card_type_1, card_type_2, key)
    G.GAME.crcr_wdg_found_potions[key] = true
    G.GAME.crcr_wdg_potions = G.GAME.crcr_wdg_potions or {}
    local table = G.GAME.crcr_wdg_potions
    table[card_type_1.set] = table[card_type_1.set] or {}
    table = table[card_type_1.set]
    if card_type_1.rarity then
        table[card_type_1.rarity] = table[card_type_1.rarity] or {}
        table = table[card_type_1.rarity]
    end
    if card_type_2.rarity then
        table[card_type_2.set] = table[card_type_2.set] or {}
        table = table[card_type_2.set]
        table[card_type_2.rarity] = key
    else
        table[card_type_2.set] = key
    end
end

CrissCross.WingGaster.potency_values = {
    [{set = "Joker", rarity = 1}] = 10,
    [{set = "Joker", rarity = 2}] = 20,
    [{set = "Joker", rarity = 3}] = 50,
    [{set = "Joker", rarity = 4}] = 100,
    [{set = "Base"}] = 5,
    [{set = "Default"}] = 5,
    [{set = "Enhanced"}] = 10,
    [{set = "Tarot"}] = 5,
    [{set = "Planet"}] = 5,
    [{set = "Spectral"}] = 20,
    [{set = "crcr_wdg_Potion"}] = 30,

    -- I asked the teams abt this -elle
    [{set = "Wrench"}] = 5,
    [{set = "crcr_Die"}] = 40,
    [{set = "crcr_minty_hat_card"}] = 5,
    [{set = "crcr_keys_consumables"}] = 20
}

function CrissCross.WingGaster.filter_potions(v, args)
    if G.GAME.crcr_wdg_found_potions[v.key] then return false end
    for _, key in ipairs(G.P_CENTERS[v.key].mechanics) do
        if not (G.GAME.crcr_enabled_mechanics or {})[key] then return false end
    end
    return true
end

--- Determines what potion you'll get from the selected cards
--- @param cards Card[] list of cards used to create the potion
--- @return {key: string, plus_level: integer?}
function CrissCross.WingGaster.determine_output(cards)
    local out = {}
    local c1 = cards[1]
    local c2 = cards[2]
    if c1 then
        c1 = c1.config.center
        c1 = {set = c1.set, rarity = c1.rarity}
    end
    if c2 then
        c2 = c2.config.center
        c2 = {set = c2.set, rarity = c2.rarity}
    end
    local potion = CrissCross.WingGaster.get_potion_combo(c1, c2)
    if not potion then
        local key_append = ""
        local data = {c1.set, tostring(c1.rarity or ""), c2.set, tostring(c2.rarity or "")}
        table.sort(data)
        for _, val in ipairs(data) do
            key_append = key_append .. "\\" .. val
        end
        potion = pseudorandom_element(G.P_CENTER_POOLS.crcr_wdg_Potion, "crcr_wdg_new_potion" .. key_append, {in_pool = CrissCross.WingGaster.filter_potions})
        if not potion then
            G.GAME.crcr_wdg_found_potions = {
                c_crcr_wdg_potion_mundane = true
            }
            potion = pseudorandom_element(G.P_CENTER_POOLS.crcr_wdg_Potion, "crcr_wdg_new_potion" .. key_append, {in_pool = CrissCross.WingGaster.filter_potions})
        end
        potion = potion.key
        CrissCross.WingGaster.set_potion_combo(c1, c2, potion)
    end

    local potency = 0
    for i, card in ipairs(cards) do
        potency = potency + (5 * #card.ability.crcr_wdg_statuses)
        if i >= 3 then
            local center = card.config.center
            local data = {set = center.set, rarity = center.rarity}
            for t, val in pairs(CrissCross.WingGaster.potency_values) do
                if t.set == data.set and t.rarity == data.rarity then
                    potency = potency + val
                    break
                end
            end
        end
    end

    out.key = potion
    while potency > 25 do
        potency = potency - 25
        out.plus_level = (out.plus_level or 0) + 1
    end

    return out
end

-- #endregion

-- #region Minigame

-- figure this out when elle's on
--[[SMODS.SpriteStep {
	key = "john_eggbert",
	func = function(self, image, quad, sprite)
		local burn_shader = CrissCross.WingGaster.Shaders.burn.shader
		love.graphics.setShader(burn_shader)

		local card = sprite.parent or sprite.role.major
		local status = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_burnt")--card.ability.elle_burn_effect or card.ability.elle_burns
		
		local w,h = quad:getTextureDimensions()
		local sw,sh = quad:getViewport()

		burn_shader:send("offset", {w,h,sw,sh})
		burn_shader:send("seed", card.unique_val)
		burn_shader:send("amp", status.amt)
		burn_shader:send("size", {sprite.scale.x,sprite.scale.y})

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		if card and card.facing == "front" and card.ability then
			return CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_burnt")
		end
		return false
	end,
	order = 1
}]]

-- Borrowed from https://github.com/real-niacat/Aquillarri/blob/70b99dc8dec14a0e4e8c4ca5e56c259fa8bb32fd/items/p_utils.lua#L236-L241
local function get_movable_pixel_pos(mov)
    return {
        x = (G.ROOM.T.x + mov.VT.x + mov.VT.w * 0.5) * (G.TILESIZE * G.TILESCALE),
        y = (G.ROOM.T.y + mov.VT.y + mov.VT.h * 0.5) * (G.TILESIZE * G.TILESCALE),
    }
end

local function pythagorean(x, y)
    if type(x) == "table" then
        y = x.y
        x = x.x
    end

    return math.sqrt(x^2 + y^2)
end

local function dot(a, b)
    local dot = 0
    for i, v in pairs(a) do
        dot = dot + v*b[i]
    end

    return dot
end

local function pythagorean(vector)
    return math.sqrt(vector.x ^ 2 + vector.y ^2)
end

local function vector_angle(pos, center, delta)
    local delta_angle = math.atan2(delta.y, delta.x)
    local center_angle = math.atan2(pos.y - center.y, pos.x - center.x)
    local mod = math.pi * 2
    return (delta_angle - center_angle + mod + math.pi / 2) % mod
    --return math.acos(dot(a, b) / (pythagorean(a) * pythagorean(b)))
end

CrissCross.WingGaster.brew_game = CrissCross.WingGaster.brew_game or {
    active = false,
    cauldron_radius = 256,
    progress = 0,
    pointer = 0.5
}

if not CrissCross.HOOKED then
    CrissCross.HOOKED = true
    if not love.mousemoved then function love.mousemoved(x, y, dx, dy, is_touch) end end
    local mousemoved_hook = love.mousemoved
    function love.mousemoved(x, y, dx, dy, is_touch)
        mousemoved_hook(x, y, dx, dy, is_touch)
    
        CrissCross.WingGaster.brew_game:move_mouse(x, y, dx, dy, is_touch)
    end
end

function G.FUNCS.crcr_wdg_dynamic_slider(e)
    local c = e.children[1]
    e.states.drag.can = false
    c.states.drag.can = false
    local rt = c.config.ref_table
    --rt.ref_table[rt.ref_value] = math.min(rt.max,math.max(rt.min, rt.min + (rt.max - rt.min)*(G.CURSOR.T.x - e.parent.T.x - G.ROOM.T.x)/e.T.w))
    local modifier = 10^(rt.decimal_places or 0)
    --rt.ref_table[rt.ref_value] = math.floor(rt.ref_table[rt.ref_value] * modifier + 0.5)/modifier
    rt.text = string.format("%."..tostring(rt.decimal_places).."f", rt.ref_table[rt.ref_value])
    c.T.w = (rt.ref_table[rt.ref_value] - rt.min)/(rt.max - rt.min)*rt.w
    c.config.w = c.T.w
    if rt.callback then G.FUNCS[rt.callback](rt) end
end

function CrissCross.WingGaster.brew_game:move_mouse(x, y, dx, dy, is_touch)
    if CrissCross.WingGaster.brew_game.active then
        local cauldron_pos = get_movable_pixel_pos(G.crcr_wdg_game_cauldron)

        -- determine vector from prev mouse pos to cauldron pos, then rotate it 90 degrees clockwise
        -- this is the ideal direction to stir in (going clockwise)
        -- local stir_direction = {
        --     y = (y - dy) - cauldron_pos.y,
        --     x = (x - dx) - cauldron_pos.x,
        -- }

        -- local stir_mag = pythagorean(stir_direction)
        -- stir_direction.x = stir_direction.x / stir_mag
        -- stir_direction.y = stir_direction.y / stir_mag

        -- local delta = {x = dx, y = dy}
        -- local delta_mag = pythagorean(delta)
        -- delta.x = delta.x / delta_mag
        -- delta.y = delta.y / delta_mag
        -- determine angle between best stir vector and the mouse's movement vector
        -- this will determine stir velocity
        --CrissCross.WingGaster.brew_game.p_angle = CrissCross.WingGaster.brew_game.angle
        CrissCross.WingGaster.brew_game.angle = vector_angle(
            {x = x, y = y}, -- x, y
            cauldron_pos, -- cx, cy
            {x = dx, y = dy} -- dx, dy
        )
        local stir_strength = pythagorean({x = dx, y = dy}) / 40
        --if CrissCross.WingGaster.brew_game.p_angle then
            local stir_dir = CrissCross.WingGaster.brew_game.angle < math.pi / 2 or CrissCross.WingGaster.brew_game.angle > math.pi * 3 / 2
            if G.crcr_wdg_spoon and not G.crcr_wdg_spoon.REMOVED then
                if G.crcr_wdg_spoon.states.drag.is then
                    local speed = -0.01 * (stir_dir and 1 or -1) * stir_strength
                    CrissCross.WingGaster.brew_game.pointer = math.max(math.min(CrissCross.WingGaster.brew_game.pointer + speed, 1), 0)
                end
            end
        --end
    end
end

function CrissCross.WingGaster.brew_game:align_spoon(spoon)
    local major_cx, major_cy = spoon.config.major.T.x + spoon.config.major.T.w / 2, spoon.config.major.T.y + spoon.config.major.T.h / 2
    local spoon_cx, spoon_cy = spoon.T.x + spoon.T.w / 2, spoon.T.y + spoon.T.h / 2
    local angle = math.atan2(spoon_cy - major_cy, spoon_cx - major_cx)
    local dist = spoon.config.radius
    spoon.T.x = major_cx + dist * math.cos(angle) - spoon.T.w / 2
    spoon.T.y = major_cy + dist * math.sin(angle) - spoon.T.h / 2
    spoon.T.r = angle+math.pi/2
    spoon.VT.r = spoon.T.r
end

function G.FUNCS.crcr_wdg_update_brewery(e)
    e.children[1].T.w = e.T.w * (0.5 + CrissCross.WingGaster.brew_game.green_size / 2)
    e.children[1].config.w = e.children[1].T.w
    e.children[2].T.w = e.T.w * (0.5 - CrissCross.WingGaster.brew_game.green_size / 2)
    e.children[2].config.w = e.children[2].T.w
end

function CrissCross.WingGaster.draw_pointer_triangle(x, y, w, h, vert)
  local scale = 2
  if vert then 
    x = x + math.min(0.6*math.sin(G.TIMERS.REAL*9)*scale+0.2, 0)
    -- didn't bother coding this, copied from initial function
    return {
      x-3.5*scale, y+h/2 - 1.5*scale,
      x-0.5*scale, y+h/2 + 0, 
      x-3.5*scale,y+h/2 + 1.5*scale
    }
  else
    --y = y + math.min(0.6*math.sin(G.TIMERS.REAL*9)*scale+0.2, 0)
    local offset = w * CrissCross.WingGaster.brew_game.pointer
    return {
      x+offset - 1.5*scale, y-4*scale, 
      x+offset + 0, y-1.1*scale, 
      x+offset + 1.5*scale, y-4*scale
    }
  end
end
-- #endregion

-- #region Game State Updating
function Game:update_crcr_wdg_brew_station(_dt)
    if self.buttons then self.buttons:remove(); self.buttons = nil end
    if self.shop then self.shop.alignment.offset.y = G.ROOM.T.y + 5 end

    if not G.STATE_COMPLETE then
        stop_use()
        if G.crcr_wdg_brewery_game then
            G.crcr_wdg_brewery_game:remove()
            G.crcr_wdg_brewery_game = nil
        end
        -- ease_background_colour_blind(G.STATES.LEM_QUEST_SELECT)
        G.STATE_COMPLETE = true
        G.CONTROLLER.interrupt.focus = true
        G.E_MANAGER:add_event(Event{ func = function()
        G.E_MANAGER:add_event(Event{
            trigger = 'immediate',
            func = function()
                play_sound('cancel')
                G.crcr_wdg_brewery = UIBox{
                    definition = G.UIDEF.crcr_wdg_brewery(),
                    config = {align="bmi", offset = {x=0,y=G.ROOM.T.y + 29}, major = G.hand, bond = 'Weak'}
                }
                G.crcr_wdg_brewery.alignment.offset.y = 0.8-(G.hand.T.y - G.jokers.T.y) + G.crcr_wdg_brewery.T.h
                G.ROOM.jiggle = G.ROOM.jiggle + 3
                G.crcr_wdg_brewery.alignment.offset.x = 0
                G.CONTROLLER.lock_input = false
                CrissCross.WingGaster.tutorial()
                return true
            end
        }); return true end})
    end
end

function Game:update_crcr_wdg_brew_game(dt)
    if self.buttons then self.buttons:remove(); self.buttons = nil end

    if not G.STATE_COMPLETE then
        stop_use()
        -- ease_background_colour_blind(G.STATES.LEM_QUEST_SELECT)
        G.STATE_COMPLETE = true
        G.CONTROLLER.interrupt.focus = true
        G.E_MANAGER:add_event(Event{ func = function()
        G.E_MANAGER:add_event(Event{
            trigger = 'immediate',
            func = function()
                G.crcr_wdg_brewery_game = UIBox{
                    definition = G.UIDEF.crcr_wdg_brewery_game(),
                    config = {align="bmi", offset = {x=0,y=G.ROOM.T.y + 29}, major = G.hand, bond = 'Weak'}
                }
                G.crcr_wdg_spoon = SMODS.create_sprite(
                    G.crcr_wdg_game_cauldron.T.x + G.crcr_wdg_game_cauldron.T.w / 2,
                    G.crcr_wdg_game_cauldron.T.y + G.crcr_wdg_game_cauldron.T.y / 2,
                    1, 71/30,
                "crcr_wdg_spoon")
                local remove_ref = G.crcr_wdg_brewery_game.remove
                function G.crcr_wdg_brewery_game:remove(...)
                    if G.crcr_wdg_spoon then
                        G.crcr_wdg_spoon:remove()
                        G.crcr_wdg_spoon = nil
                    end
                    return remove_ref(self, ...)
                end
                G.crcr_wdg_spoon:set_role({major = G.crcr_wdg_game_cauldron})
                G.crcr_wdg_spoon.config.major = G.crcr_wdg_game_cauldron
                G.crcr_wdg_spoon.config.radius = 2.25
                G.crcr_wdg_spoon.states.collide.can = true
                G.crcr_wdg_spoon.states.click.can = true
                G.crcr_wdg_spoon.states.drag.can = true
                CrissCross.WingGaster.brew_game.start = G.TIMERS.REAL

                CrissCross.WingGaster.brew_game.pointer = 0.5
                CrissCross.WingGaster.brew_game.progress = 0
                CrissCross.WingGaster.brew_game.green_size = 0.5

                G.crcr_wdg_brewery_game.alignment.offset.y = 0.8-(G.hand.T.y - G.jokers.T.y) + G.crcr_wdg_brewery_game.T.h
                G.crcr_wdg_spoon.T.y = G.crcr_wdg_spoon.T.y - G.crcr_wdg_spoon.T.h / 2 + ((0.8-(G.hand.T.y - G.jokers.T.y) + G.crcr_wdg_brewery_game.T.h) - (G.ROOM.T.y + 29)) - 5
                G.crcr_wdg_spoon.T.x = G.crcr_wdg_spoon.T.x - G.crcr_wdg_spoon.T.w / 2 + G.crcr_wdg_spoon.config.radius
                G.crcr_wdg_spoon.T.r = math.pi/2
                G.ROOM.jiggle = G.ROOM.jiggle + 3
                G.crcr_wdg_brewery_game.alignment.offset.x = 0
                G.CONTROLLER.lock_input = false
                CrissCross.WingGaster.brew_game.active = true

                CrissCross.WingGaster.brew_game.dir = (math.random() * 0.15 + 0.15) * (math.random() < 0.5 and -1 or 1)
                return true
            end
        }); return true end})
    else
        if CrissCross.WingGaster.brew_game.active then
            if G.OVERLAY_TUTORIAL and not CrissCross.WingGaster.brew_game.ignore_tutorial then
                CrissCross.WingGaster.brew_game.start = G.TIMERS.REAL
            end
            if G.TIMERS.REAL - CrissCross.WingGaster.brew_game.start > 2 then -- buffer delay
                if math.random() < 0.004 then
                    CrissCross.WingGaster.brew_game.dir = (math.random() * 0.15 + 0.15) * (CrissCross.WingGaster.brew_game.dir > 0 and -1 or 1)
                end
                CrissCross.WingGaster.brew_game.pointer = CrissCross.WingGaster.brew_game.pointer + CrissCross.WingGaster.brew_game.dir * G.real_dt
                if CrissCross.WingGaster.brew_game.pointer >= 0 and CrissCross.WingGaster.brew_game.pointer <= 1 then
                    CrissCross.WingGaster.brew_game.progress = CrissCross.WingGaster.brew_game.progress + 0.1 * G.real_dt
                    if math.abs(CrissCross.WingGaster.brew_game.pointer - 0.5) <= CrissCross.WingGaster.brew_game.green_size / 2 then
                        CrissCross.WingGaster.brew_game.progress = CrissCross.WingGaster.brew_game.progress + 0.05 * G.real_dt
                    end
                    CrissCross.WingGaster.brew_game.green_size = 0.5 * (1 - CrissCross.WingGaster.brew_game.progress)
                    if CrissCross.WingGaster.brew_game.progress >= 1 then
                        CrissCross.WingGaster.brew_game.progress = 0
                        CrissCross.WingGaster.brew_game.pointer = 0.5
                        CrissCross.WingGaster.brew_game.active = false
                        CrissCross.WingGaster.brew_game.success = true
                        CrissCross.WingGaster.end_brewing()
                        --print("END - WIN")
                    end
                else
                    CrissCross.WingGaster.brew_game.progress = 0
                    CrissCross.WingGaster.brew_game.pointer = 0.5
                    CrissCross.WingGaster.brew_game.active = false
                    CrissCross.WingGaster.brew_game.success = false
                    G.GAME.crcr_wdg_output = {key = "c_crcr_wdg_potion_mundane", plus_level = 0}
                    CrissCross.WingGaster.end_brewing()
                    --print("END - LOSE")
                end
                CrissCross.WingGaster.brew_game.pointer = math.max(math.min(CrissCross.WingGaster.brew_game.pointer, 1), 0)
            end
        end
        -- gamestate stuff!
    end
end
-- #endregion

function CrissCross.WingGaster.end_brewing()
    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
    SMODS.calculate_context{
        crcr_wdg_brew_potion = true,
        success = CrissCross.WingGaster.brew_game.success,
        potion_key = G.GAME.crcr_wdg_output
    }
    G.crcr_wdg_brewery_game.alignment.offset.y = G.ROOM.T.y + 29
    G.crcr_wdg_spoon.T.y = G.crcr_wdg_spoon.T.y - G.crcr_wdg_spoon.T.h / 2 - ((0.8-(G.hand.T.y - G.jokers.T.y) + G.crcr_wdg_brewery_game.T.h) - (G.ROOM.T.y + 29)) - 5
    local card = SMODS.add_card{key = G.GAME.crcr_wdg_output.key, no_edition = true, area = G.play, bypass_discovery_center = true, bypass_discovery_ui = true}
    local target_status = G.P_CENTERS[G.P_CENTERS[G.GAME.crcr_wdg_output.key].config.status]
    local min = math.min
    if type(target_status.can_overlevel) == "boolean" and target_status.can_overlevel then min = function(a) return a end end
    --print(target_status.max_level)
    card.ability.level = min((card.ability.level or 1) + (G.GAME.crcr_wdg_output.plus_level or 0), target_status.max_level or 1)
    delay(2)
    G.E_MANAGER:add_event(Event{
        func = function()
            G.play:remove_card(card)
            G.consumeables:emplace(card)
            G.STATE = G.STATES.CRCR_WDG_BREW_STATION
            G.STATE_COMPLETE = false
            return true
        end
    })
end

CrissCross.WingGaster.SpriteStepShader{
	key = "cauldron",
	path = "gasters-pirate-crew/cauldron.fs"
}

-- spritesteps aren't working on animated sprites rn, this will be visible once they are
SMODS.SpriteStep {
	key = "cauldron",
	func = function(self, image, quad, sprite)
		local shader = CrissCross.WingGaster.Shaders.cauldron.shader
		love.graphics.setShader(shader)

		local output = G.GAME.crcr_wdg_output.key
		local fac = CrissCross.WingGaster.brew_game.progress

        local colours = G.P_CENTERS[output].cauldron_colours

		shader:send("fac", fac)
		shader:send("colours",
            colours[1],
            colours[2],
            colours[3]
        )
		love.graphics.draw(image,quad,0,0)

        
	end,
	should_apply = function(self, sprite)
		return sprite == G.crcr_wdg_game_cauldron or sprite == G.crcr_wdg_spoon
	end,
	order = 0
}