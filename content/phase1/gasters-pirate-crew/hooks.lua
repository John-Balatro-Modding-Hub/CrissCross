---@diagnostic disable: duplicate-set-field

local g_uidef_shop_ref = G.UIDEF.shop
function G.UIDEF.shop (...)
	local ret = g_uidef_shop_ref(...)
	if (G.GAME.crcr_enabled_mechanics or {}).wdg_status then
		G.shop_vouchers.T.w = G.shop_vouchers.T.w - 1
		local search = SMODS.deepfind(ret, G.shop_booster, nil, true)[1]
		if search and search.objtree then
			table.insert(search.objtree[#search.objtree - 5], G.UIDEF.crcr_wdg_brewery_button())
		end
	end
	return ret
end

local card_set_ability = Card.set_ability
function Card:set_ability(center, initial, delay_sprites, ...)
    local ret = card_set_ability(self, center, initial, delay_sprites, ...)
    if initial and self.ability then
        self.ability.crcr_wdg_statuses = {}
    end
    return ret
end

local uielement_draw_children_ref = UIElement.draw_children
function UIElement:draw_children(layer, ...)
    if self.config.crcr_wdg_backwards then
        if self.states.visible then
            for i = #self.children, 1, -1 do
                local v = self.children[i]
                if not v.config.draw_layer then
                    if v.draw_self and not v.config.draw_after then v:draw_self() else v:draw() end
                    if v.draw_children then v:draw_children() end
                    if v.draw_self and v.config.draw_after then v:draw_self() else v:draw() end
                end
            end
        end
    else
        return uielement_draw_children_ref(self, layer, ...)
    end
end

local node_hover_ref = Node.hover
function Node:hover(...)
	if self.crcr_wdg_status_popup then
		self.crcr_wdg_status_popup:remove()
		self.crcr_wdg_status_popup = nil
	end
	local ret = node_hover_ref(self, ...)
	if self.config and self.config.crcr_wdg_status_popup then
		self.config.crcr_wdg_status_popup_config.major = self.children.h_popup
		self.crcr_wdg_status_popup = UIBox{
			definition = self.config.crcr_wdg_status_popup,
			config = self.config.crcr_wdg_status_popup_config,
		}
		self.crcr_wdg_status_popup.states.collide.can = false
		self.crcr_wdg_status_popup.states.drag.can = true
		-- G.E_MANAGER:add_event(Event{
		-- 	func = function()
		-- 		local index1, index2
		-- 		for i, obj in ipairs(G.I.POPUP) do
		-- 			if obj == self.children.h_popup then
		-- 				index1 = i
		-- 			end
		-- 			if obj == self.children.crcr_wdg_status_popup then
		-- 				index2 = i
		-- 			end
		-- 		end
		-- 		table.insert(G.I.POPUP, index1 + 2, table.remove(G.I.POPUP, index2))
		-- 		return true
		-- 	end
		-- })
	end
	return ret
end

local node_stop_hover_ref = Node.stop_hover
function Node:stop_hover(...)
	if self.crcr_wdg_status_popup then
		self.crcr_wdg_status_popup:remove()
		self.crcr_wdg_status_popup = nil
		self.config.crcr_wdg_status_popup = nil
	end
	return node_stop_hover_ref(self, ...)
end


local card_remove_ref = Card.remove
function Card:remove(...)
	if self.crcr_wdg_status_popup then
		self.crcr_wdg_status_popup:remove()
		self.crcr_wdg_status_popup = nil
	end
	return card_remove_ref(self, ...)
end


-- I love having to do pure BULLSHIT to make burns work
local scoring_numbers = {}

local gmm_hook = Game.main_menu
function Game:main_menu(cc)
	local card = Card(0,0,0,0,nil, G.P_CENTERS.c_base)
	scoring_numbers = SMODS.shallow_copy(card.ability)
	card:remove()

	return gmm_hook(self,cc)
end

local cie_hook = SMODS.calculate_individual_effect
function SMODS.calculate_individual_effect(effect, scored_card, key, amount, from_edition)

	if scored_card and scored_card.ability and (scored_card.ability.crcr_wdg_statuses.crcr_wdg_s_burnt or scored_card.ability.crcr_wdg_statuses.crcr_wdg_s_sticky) and key ~= "message" then
		local burnt_status = scored_card.ability.crcr_wdg_statuses.crcr_wdg_s_burnt
		local sticky_status = scored_card.ability.crcr_wdg_statuses.crcr_wdg_s_sticky
		local burnt_mult = 0
		local sticky_mult = 1

		if burnt_status then
			burnt_mult = burnt_status.amt * burnt_status.config.perlevel
		end

		if sticky_status then
			sticky_mult = sticky_status.config.reduction
		end

		local base = scoring_numbers[key] or 0

		local burn_mult = 1+burnt_mult

		local new = type(amount)=="number" and ((amount or 0)-base)*burn_mult*sticky_mult+base or amount

		pcall(function ()
			if effect.message then
				effect.message = effect.message:gsub(amount,new)
			end
		end)

		amount = new
	end

	return cie_hook(effect, scored_card, key, amount, from_edition)
end

-- add starry functionality
local luh_hook = level_up_hand
function level_up_hand(card, hand, instant, amount, statustext)
	local status = CrissCross.WingGaster.get_status_data(card, "crcr_wdg_s_starry")
	luh_hook(card, hand, instant, status and (amount or 1)+status.amt or amount, statustext)
end

-- add prophesized functionality
local cu_hook = Card.update
function Card:update(dt)
	if self.ability and self.ability.consumeable and self.ability.consumeable.max_highlighted then
		local mh = self.ability.consumeable.max_highlighted

		local status = CrissCross.WingGaster.get_status_data(self, "crcr_wdg_s_prophesized")
		if status then
			self.ability.consumeable.max_highlighted = self.ability.consumeable.max_highlighted + status.amt * status.config.perlevel
		end
		cu_hook(self,dt)

		self.ability.consumeable.max_highlighted = mh
	else
		cu_hook(self,dt)
	end
end

local card_highlight_ref = Card.highlight
function Card:highlight(is_highlighted)
	if self.config.center.target_consumeables then
		CrissCross.WingGaster.can_multiselect = is_highlighted
		G.consumeables.config.highlighted_limit = G.consumeables.config.highlighted_limit + ((is_highlighted and 1 or -1) * self.ability.max_highlighted)
	end

	local area_check = false
	for i,v in ipairs(CrissCross.WingGaster.ingredient_areas) do
		if self.area == G[v] then area_check = true break end
	end

	if is_highlighted and area_check and G.STATE == G.STATES.CRCR_WDG_BREW_STATION then
		self.children.crcr_wdg_add_button = CrissCross.WingGaster.create_add_button_ui(self)
	elseif self.children.crcr_wdg_add_button then
		self.children.crcr_wdg_add_button:remove()
		self.children.crcr_wdg_add_button = nil
	end

	return card_highlight_ref(self, is_highlighted)
end

local cardarea_can_highlight_ref = CardArea.can_highlight
function CardArea:can_highlight(card, ...)
	if self == G.crcr_wdg_ingredients then return false end
    return cardarea_can_highlight_ref(self, card, ...)
end

local crisscross_reset_game_globals_ref = CrissCross.reset_game_globals or function() end
function CrissCross.reset_game_globals (run_start, ...)
	local ret = crisscross_reset_game_globals_ref(run_start, ...)
	if run_start then
		G.GAME.crcr_wdg_found_potions = {
			c_crcr_wdg_potion_mundane = true
		}
		G.GAME.crcr_wdg_upgrade_cost = 10
		G.GAME.crcr_wdg_cauldron_size = 3
	end
	return ret
end

-- if anyone else can figure out how to stop this from parallaxing please do I've been at it for 4 hours
local moveable_glue_to_major_ref = Moveable.glue_to_major
function Moveable:glue_to_major(major_tab, ...)
	local ret = moveable_glue_to_major_ref(self, major_tab, ...)
	if self.crcr_wdg_custom_logic then
		self.VT.w = major_tab.T.w / 71 * 77
		self.VT.h = major_tab.T.h / 95 * 113
		self.VT.x = self.VT.x - (self.VT.w - major_tab.T.w) / 2 - 0.05
		self.VT.y = self.VT.y - (self.VT.h - major_tab.T.h) / 2
	end
	return ret
end

local node_drag_ref = Node.drag
function Node:drag(...)
	local ret = node_drag_ref(self, ...)
	if self == G.crcr_wdg_spoon then
		if self.config.major then
			CrissCross.WingGaster.brew_game:align_spoon(self)
		end
	end
	return ret
end

local uie_draw_self_ref = UIElement.draw_self
function UIElement:draw_self(...)
	if self.config.crcr_wdg_pointer then
		prep_draw(self, 0.98)
		local parallax_dist = 1.5
		love.graphics.scale(1/(G.TILESIZE))
		if self.config.shadow and G.SETTINGS.GRAPHICS.shadows == 'On' then
				love.graphics.setColor(0,0,0,0.3*self.config.colour[4])
				love.graphics.polygon("fill", CrissCross.WingGaster.draw_pointer_triangle(
					self.layered_parallax.x - self.shadow_parrallax.x*parallax_dist*0.5,
					self.layered_parallax.y - self.shadow_parrallax.y*parallax_dist*0.5,
					self.VT.w*G.TILESIZE,
					self.VT.h*G.TILESIZE,
					self.config.crcr_wdg_pointer == 'vert'
				))
		end
		love.graphics.pop()

		prep_draw(self, 1)
		love.graphics.scale(1/(G.TILESIZE))
		love.graphics.setColor(G.C.WHITE)
		love.graphics.polygon("fill", CrissCross.WingGaster.draw_pointer_triangle(
			self.layered_parallax.x,
			self.layered_parallax.y,
			self.VT.w*G.TILESIZE,
			self.VT.h*G.TILESIZE,
			self.config.crcr_wdg_pointer == 'vert'))
		love.graphics.pop()
	end
	return uie_draw_self_ref(self, ...)
end
