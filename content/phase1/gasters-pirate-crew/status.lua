

G.P_CENTER_POOLS.crcr_wdg_Status = G.P_CENTER_POOLS.crcr_wdg_Status or {}

-- this is not finished, it's largely copypasted from SMODS.Edition currently
CrissCross.WingGaster.StatusClass = SMODS.Center:extend {
    set = "crcr_wdg_Status",
    -- atlas only matters for displaying statuses in the collection
    atlas = 'Joker',
    pos = { x = 0, y = 0 },
	prefix_config = {
		key = {
			mod = false
		}
	}, -- mod prefix is already present in class prefix
    class_prefix = "crcr_wdg_s",
    discovered = false,
    unlocked = true,
    apply_to_float = false,
    in_shop = false,
    weight = 0,
    badge_colour = G.C.DARK_EDITION,
    -- default sound is foil sound
    sound = { sound = "foil1", per = 1.2, vol = 0.4 },
    required_params = {
        'key',
        -- 'shader' -- can be set to `false` for shaderless edition
    },
    -- optional fields:
    extra_cost = nil,
    max_level = 1,

    ui_shader = nil,

    -- other methods:
    calculate = nil, -- function (self)
    on_apply = nil,
    on_remove = nil, -- function (self, card) - modify card when edition is removed
    on_load = nil,   -- function (self, card) - modify card when it is loaded from the save file
    on_overlevel = function (self, card) end,
    can_overlevel = false,

    can_apply = nil, -- Can it be applied

    set_card_type_badge = function (self, card, badges)
        badges[#badges+1] = create_badge(localize("crcr_wdg_status", "label"), G.C.DARK_EDITION, nil, 1.2)
    end,

	pre_inject_class = function(self)
		G.P_CENTER_POOLS[self.set] = {}
	end,
    register = function(self)
        self.config = self.config or {}
        -- assert(not (self.no_suit and self.any_suit), "Cannot have both \"no_suit\" and \"any_suit\" defined in a SMODS.Edition object.")
        SMODS.Center.register(self)
    end,
    process_loc_text = function(self)
        SMODS.process_loc_text(G.localization.misc.labels, self.key, self.loc_txt, 'label')
        SMODS.Center.process_loc_text(self)
    end,
    create_fake_card = function(self)
        return { fake_card = true, ability = {crcr_wdg_statuses = {[self.key] = {key = self.key, amt = 1, config = self.config}}}}
    end
}

---@param args CrissCross.WingGaster.StatusClass
---@return CrissCross.WingGaster.StatusClass
function CrissCross.WingGaster.Status(args)
    G.ARGS.LOC_COLOURS["crcr_wdg_" .. args.key] = args.badge_colour or CrissCross.WingGaster.StatusClass.badge_colour
    args.mechanics = args.mechanics or {}
    args.mechanics[#args.mechanics+1] = "wdg_status"
    args.original_on_apply = args.on_apply or function() end
    args.on_apply = function(self, card, levels, initial)
        if self.config and initial then
            card.ability.crcr_wdg_statuses[self.key].config = copy_table(self.config)
        end
        return self.original_on_apply(self, card, levels, initial)
    end
    args.original_loc_vars = args.loc_vars or function() end
    args.loc_vars = function(self, info_queue, card, info_queue_only)
        if not self.discovered and not card.fake_card then return {key = "crcr_wdg_s_undiscovered"} end
        if not CrissCross.WingGaster.get_status_data(card, self) then return {key = "crcr_wdg_s_broken"} end
        local ret = self.original_loc_vars(self, info_queue, card, info_queue_only) or {}
        if ((card.area and card.area.config.collection) or card.fake_card) and self.collection_key then ret.key = ret.key or type(self.collection_key) == "string" and self.collection_key or (self.key .. "_collection") end
        return ret
    end
    return CrissCross.WingGaster.StatusClass(args)
end

--- wrapper method incase we need to do any universal checks
---@param card Card
---@param status CrissCross.WingGaster.StatusClass
---@return boolean|nil
function CrissCross.WingGaster.can_overlevel(card, status)
    if type(status.can_overlevel) == "function" then
        return status:can_overlevel(card)
    else
        return status.can_overlevel
    end
end

--- wrapper method incase we need to do any universal checks
---@param card Card
---@param status CrissCross.WingGaster.StatusClass
---@return boolean|nil
function CrissCross.WingGaster.can_apply(card, status)
    if status:can_apply(card) then
        local data = CrissCross.WingGaster.get_status_data(card, status)
        return not data or (data.amt < status.max_level or CrissCross.WingGaster.can_overlevel(card, status))
    end
end

---@class AddStatusArgs
---@field status string key of status to add
---@field amount? integer what level of status to add
---@field card Card card to apply status too
---@field force? boolean force the status to apply even if it shouldn't
---@field silent? boolean prevent sound from playing
---@field no_juice? boolean disable juice_up

---@param args AddStatusArgs
function CrissCross.WingGaster.add_status(args)
    ---@type CrissCross.WingGaster.StatusClass
    local status = G.P_CENTERS[args.status]
    local amt = args.amount or 1
    local card = args.card
    if status and (args.force or CrissCross.WingGaster.can_apply(card, status)) then
        discover_card(status)
        if not card.ability.crcr_wdg_statuses[args.status] then
            table.insert(card.ability.crcr_wdg_statuses, args.status)
        end
        local initial = not card.ability.crcr_wdg_statuses[args.status]
        card.ability.crcr_wdg_statuses[args.status] = card.ability.crcr_wdg_statuses[args.status] or {key = args.status, amt = 0}
        local status_table = card.ability.crcr_wdg_statuses[args.status]
        local old_amt = status_table.amt or 0
        local new_amt = status_table.amt + amt

        local overlevel = new_amt > status.max_level
        status_table.amt = new_amt

        if not args.silent and status.sound then
            if type(status.sound) == "string" then
                play_sound(status.sound)
            else
                play_sound(status.sound.key, status.sound.per, status.sound.vol)
            end
        end
        if not args.no_juice then card:juice_up() end
        if new_amt - old_amt > 0 then
            status:on_apply(card, math.min(new_amt, status.max_level) - old_amt, initial)
        end
        if overlevel and CrissCross.WingGaster.can_overlevel(card, status) then
            status:on_overlevel(card, new_amt - math.max(old_amt, status.max_level))
        end

        SMODS.calculate_context{
            crcr_add_status = true,
            card = card,
            level = new_amt,
            status = status_table,
            overleveled = overlevel and CrissCross.WingGaster.can_overlevel(card, status)
        }

        if #card.ability.crcr_wdg_statuses >= 5 then
        G.E_MANAGER:add_event(Event{func=function()
                check_for_unlock{type="wdg_wlwccs"}
            return true end})
        end
    end
end


---@class RemoveStatusArgs
---@field status string key of status to remove
---@field amount? integer what level of status to remove
---@field card Card card to apply status too
---@field no_juice? boolean disable juice_up

---@param args AddStatusArgs
function CrissCross.WingGaster.remove_status(args)
    ---@type CrissCross.WingGaster.StatusClass
    local status = G.P_CENTERS[args.status]
    local card = args.card
    local status_table = CrissCross.WingGaster.get_status_data(card, status)
    if status_table then
        local amt = math.min(args.amount or status_table.amt, status_table.amt)
        local remove = args.amount == status_table.amt
        if remove then
            for i, key in ipairs(card.ability.crcr_wdg_statuses) do
                if key == status.key then
                    table.remove(card.ability.crcr_wdg_statuses, i)
                    break
                end
            end
        else
            status_table.amt = status_table.amt - amt
        end

        SMODS.calculate_context{
            crcr_remove_status = true,
            card = card,
            amount = args.amount,
            status = status_table,
            removed = remove
        }

        if status.on_remove then status:on_remove(card, amt, remove) end

        if not args.no_juice then card:juice_up() end

        if remove then
            card.ability.crcr_wdg_statuses[status.key] = nil
        end
    end
end

---@class StatusData
---@field key string
---@field amt integer
---@field config table

---@param card Card
---@param status SMODS.Center|string
---@return StatusData data this will return nil if the status is not found but if I document that there will be 500 need check nil errors
function CrissCross.WingGaster.get_status_data(card, status)
    return card and card.ability and card.ability.crcr_wdg_statuses[type(status) == "table" and status.key or status]
end

function Card:align_status_popup()
    return {
        major = self.children.h_popup or self,
		parent = self,
		xy_bond = "Strong",
		r_bond = "Weak",
		wh_bond = "Weak",
        instance_type = "CRCR_WDG_WHY_WONT_YOU_RENDER_PROPERLY",
		type = self.config.h_popup_config.type,
        align = self.VT.x < G.ROOM.T.w*0.4 and "cr" or "cl",
        offset = {
            y = 0,
            x = self.VT.x < G.ROOM.T.w*0.4 and 0.1 or -0.1
        }
	}
end