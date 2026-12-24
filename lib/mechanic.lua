SMODS.ConsumableType {
	key = "Mechanic",
	primary_colour = HEX("ac3232"),
	secondary_colour = HEX("ac3232"),
	collection_rows = { 5, 5 },
	shop_rate = 0.0,
	loc_txt = {},
	-- default = "",
	no_collection = true,
}

CrissCross.Mechanics = {}
CrissCross.Mechanic = SMODS.Consumable:extend({
	object_type = "Consumable",
	set = "Mechanic",
	class_prefix = 'mech',
	unlocked = true,
	discovered = true,
	no_mod_badges = true,

	-- pixel_size = { w = 71, h = 71 },

	can_use = function(self, card)
	    return true
	end,
	inject = function(self, ...)
        SMODS.Attribute {
            key = self.original_key,
            keys = {}
        }
        SMODS.Consumable.inject(self)
        CrissCross.Mechanics[self.original_key] = self
    end,
	use = function(self, card, area)
	    G.GAME.crcr_enabled_mechanics = G.GAME.crcr_enabled_mechanics or {}
		-- print(card)
	    if card.config.center.enable and not G.GAME.crcr_enabled_mechanics[self.original_key] then
            card.config.center.enable(false)
        end
	    G.GAME.crcr_enabled_mechanics[self.original_key] = true
	end,
	in_pool = function(self, args, ...)
	    return G.GAME.crcr_polling_mechanics and not (G.GAME.crcr_enabled_mechanics or {})[self.original_key]
	end,
})

-- Evil Evil Evil Evil Hook
-- I'm unsure if the way F&C does it would work here though...
-- that method only works if participants can only add one Object Type
local smods_inject_objects = SMODS.injectObjects
function SMODS.injectObjects(class, ...)
    smods_inject_objects(class, ...)
    if class == SMODS.GameObject then
        CrissCross.mechanic_attributes()
    end
end

-- Add attributes to objects based on mechanics
function CrissCross.mechanic_attributes()
    for _, pool_key in pairs(SMODS.game_table_from_type) do
        local pool = G[pool_key]
        for _, center in pairs(pool) do
            if center.mechanics then
                center.attributes = center.attributes or {}
                for _, mechanic in ipairs(center.mechanics) do
         			center.attributes[#center.attributes + 1] = mechanic
                    center.attributes[mechanic] = true
         			SMODS.Attributes[mechanic].keys = SMODS.merge_lists({ SMODS.Attributes[mechanic].keys or {}, { center.key } })
                end
            end
        end
    end
end

-- Is there a better way ?
local smods_poll_object_type = SMODS.poll_object_type
function SMODS.poll_object_type(args, ...)
    for _, type in ipairs(SMODS.ConsumableType.obj_buffer) do
        local obj = SMODS.ConsumableTypes[type]
        if obj.mechanics then
            obj.old_rate = G.GAME[type:lower()..'_rate']
            for _, mechanic in ipairs(obj.mechanics) do
                if not (G.GAME.crcr_enabled_mechanics or {})[mechanic] then
                    G.GAME[type:lower()..'_rate'] = 0
                    break
                end
            end
        end
    end

    local ret_val = smods_poll_object_type(args, ...)

    for _, type in ipairs(SMODS.ConsumableType.obj_buffer) do
        local obj = SMODS.ConsumableTypes[type]
        if obj.mechanics then
            G.GAME[type:lower()..'_rate'] = obj.old_rate
            obj.old_rate = nil
        end
    end

    return ret_val
end

local smods_add_to_pool = SMODS.add_to_pool
function SMODS.add_to_pool(prototype_obj, args, ...)
    if prototype_obj and prototype_obj.mechanics then
        for _, mechanic in ipairs(prototype_obj.mechanics) do
            if G.GAME and not (G.GAME.crcr_enabled_mechanics or {})[mechanic] then
                return false
            end
        end
    end
    return smods_add_to_pool(prototype_obj, args, ...)
end

local get_type_colour_hook = get_type_colour
function get_type_colour(_c, card, ...)
    if _c.set == "Mechanic" then
        return _c.colour or G.C.WHITE
    end
    return get_type_colour_hook(_c, card, ...)
end

SMODS.Atlas {
    key = "mechanic_pack",
    path = "core/mechanic_pack.png",
    px = 71,
    py = 95,
}

local gfuc = G.FUNCS.use_card
function G.FUNCS.use_card(e, mute, nosave)
    local obj = e.config.ref_table
    if obj.ability.set == 'Booster' and obj.config.center_key == "p_crcr_mechanic_pack" then
        -- See how many mechanics we have left

        local unseen_mechanics = 0
        for key, _ in pairs(CrissCross.Mechanics) do
            if not (G.GAME.crcr_enabled_mechanics or {})[key] then
                unseen_mechanics = unseen_mechanics + 1
            end
        end

        if unseen_mechanics == 0 then
            SMODS.calculate_effect(
                {
                    message = localize('k_nope_ex'),
                    colour = G.C.RED,
                    sound = 'tarot2'
                }, obj
            )
            G.E_MANAGER:add_event(Event({
                func = function()
                    obj:start_dissolve()
                    return true;
                end
            }))
            return nil
        end

        obj.ability.extra = math.min(unseen_mechanics, obj.ability.extra)
    end
    gfuc(e, mute, nosave)
end

SMODS.Booster {
    key = "mechanic_pack",
	kind = "Mechanic",
	atlas = "mechanic_pack",
	pos = { x = 0, y = 0 },
	config = { choose = 1, extra = 4 },
	cost = 0,
	weight = 0,
	unlocked = true,
	discovered = true,
	create_card = function(self, card, i)
    	G.GAME.crcr_polling_mechanics = true
    	local ret = SMODS.create_card {set = "Mechanic", area = G.pack_cards, skip_materialize = true, key_append = "pl1"}
    	G.GAME.crcr_polling_mechanics = nil
    	return ret
	end,
	loc_vars = function(self, info_queue, card)
		local cfg = (card and card.ability) or self.config
		return { vars = { cfg.choose, cfg.extra } }
	end,
	in_pool = function(...)
	    return false
	end,
	group_key = "k_mechanic_pack",
	no_collection = true,
}

local game_start_run = Game.start_run
function Game:start_run(args, ...)
    game_start_run(self, args, ...)

    local saveTable = (args or {}).savetext or nil
    if saveTable then
        for mechanic, enabled in pairs(G.GAME.crcr_enabled_mechanics or {}) do
            if enabled then
                local mechanic_obj = CrissCross.Mechanics[mechanic]
                if mechanic_obj.run_start then
                    mechanic_obj.run_start(true)
                end
            end
        end
    end
end


function CrissCross.create_UIBox_current_mechanics()
    local silent = false
    local mechanics = {}
    local voucher_area
    for key, _ in pairs(CrissCross.Mechanics) do
        if (G.GAME.crcr_enabled_mechanics or {})[key] then
            silent = true
            mechanics[#mechanics + 1] = key
        end
    end

    if silent then
        crcr_ui_mechanic_area = CardArea(
              G.ROOM.T.x + 0.2*G.ROOM.T.w/2,G.ROOM.T.h,
              G.CARD_W * math.min(#mechanics, 6) * 1.1,
              1.07 * G.CARD_H,
              {card_limit = 99999, type = 'joker', highlight_limit = 0, negative_info = true, no_card_count = true})

        for _, key in ipairs(mechanics) do
            local real_key = CrissCross.Mechanics[key].key
            local mechanic_card = SMODS.create_card {
                key = real_key,
                silent = true,
                no_edition = true,
                -- skip_materialize = true,
                area = crcr_ui_mechanic_area,
            }
            mechanic_card.states.click.can = false
            crcr_ui_mechanic_area:emplace(mechanic_card)
        end
    end

    local t = silent and {n=G.UIT.ROOT, config={align = "cm", colour = G.C.CLEAR}, nodes={
        {n=G.UIT.R, config={align = "cm"}, nodes={
            {n=G.UIT.O, config={object = DynaText({string = {localize('ph_crcr_mechanics_enabled')}, colours = {G.C.UI.TEXT_LIGHT}, bump = true, scale = 0.6})}}
        }},
        {n=G.UIT.R, config={align = "cm", minh = 0.5}, nodes={
        }},
        {n=G.UIT.R, config={align = "cm"}, nodes={{n=G.UIT.O, config={object = crcr_ui_mechanic_area}}}},
    }} or
    {n=G.UIT.ROOT, config={align = "cm", colour = G.C.CLEAR}, nodes={
        {n=G.UIT.O, config={object = DynaText({string = {localize('ph_crcr_no_mechanics')}, colours = {G.C.UI.TEXT_LIGHT}, bump = true, scale = 0.6})}}
    }}
    return t
end
