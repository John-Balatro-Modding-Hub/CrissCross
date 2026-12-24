SMODS.Atlas { key = 'keys_jokers', path = 'phase1/The-Keychains/jokers.png', px = 71, py = 95 }
SMODS.Joker({
	key = "keys_thief",
	atlas = "keys_jokers",
	pos = { x = 0, y = 0 },
	cost = 8,
	rarity = 2,
	config = {
		extra = { thief_count = -1, thief_redeemed = false },
	},
	mechanics = { "keys" },
	attributes = { "generation" },
	crcr_credits = {
		art = "Inkyst",
		code = { "Axyraandas", "UnusedParadox" },
		team = "The Keychains",
	},
	loc_vars = function(self, info_queue, card)
		return {
			vars = { card.ability.extra.redeem_voucher },
		}
	end,
	blueprint_compat = false,
	calculate = function(self, card, context)
		-- Current thief
		if
			context.keys_blind_selected
			and G.GAME.crisscross_current_shop == 'crisscrossshop_crcr_exit_shop'
			and CrissCross.KEYS.thief_initial == card.ability.extra.thief_count
			and not card.ability.extra.thief_redeemed
		then
			card.ability.extra.thief_redeemed = true
			if card.ability.extra.thief_count == 1 then
				-- G.E_MANAGER:clear_queue("base")
				CrissCross.KEYS.remove_blind()
				SMODS.calculate_effect({ message = localize("k_crcr_keys_stolen") }, card)
			end
			G.E_MANAGER:add_event(Event({
					trigger = "immediate",
					blocking = false,
					func = function()
						if CrissCross.KEYS.thief_initial ~= card.ability.extra.thief_count then
							return false
						end
						-- G.blind_select.states.visible = false
						-- print("Executing voucher redeem for thief:", CrissCross.KEYS.thief_initial)

						-- print("pre voucher")
						CrissCross.KEYS.keys_redeem_item(SMODS.poll_object({ type = "Voucher" }))
						-- print("post voucher")
						G.E_MANAGER:add_event(
							Event({
								trigger = "after",
								delay = math.max(0.825 * G.SETTINGS.GAMESPEED, 1),
								blocking = false,
								blockable = true,
								func = function()
									-- print("pre booster")
									CrissCross.KEYS.keys_redeem_item(SMODS.poll_object({ type = "Booster" }), 1.27)
									return true
								end,}), "base", false)
						return true
					end,}), "base", false)
		end

		-- Next thief
		if
			context.ending_booster
			and CrissCross.KEYS.thief_initial == card.ability.extra.thief_count
			and not CrissCross.KEYS.thief_incremented
		then
			-- print("post booster")
			CrissCross.KEYS.thief_initial = CrissCross.KEYS.thief_initial + 1
			CrissCross.KEYS.thief_incremented = true
			-- print("Incrementing thief initial to:", CrissCross.KEYS.thief_initial)
		end

		-- final thief
		if
			context.ending_booster
			and CrissCross.KEYS.thief_incremented
			and card.ability.extra.thief_count == G.GAME.keys_thief_count
			and card.ability.extra.thief_count + 1 == CrissCross.KEYS.thief_initial
		then
			CrissCross.KEYS.restore_blind()
		end

		-- Is thief, compat with unusedparadox's code
		if context.crcr_is_thief then
			return { yes = true }
		end
	end,
})

CrissCross.KEYS.remove_blind = function()
	-- print("removing blind")
  G.E_MANAGER:add_event(Event({
    trigger = "immediate", 
    blocking = false,
    func = function()
      if not G.blind_select then return false end
      G.blind_select:remove()
      G.blind_prompt_box:remove()
      G.blind_select = nil
      -- G.blind_select.alignment.offset.y = G.ROOM.T.y + 35
      return true
    end
  }))
end

CrissCross.KEYS.restore_blind = function()
	if not G.blind_select then
		G.E_MANAGER:add_event(Event({
			func = function()
				G.E_MANAGER:add_event(Event({
					trigger = "immediate",
					blocking = false,
					func = function()
						G.blind_select = UIBox({
							definition = create_UIBox_blind_select(),
							config = {
								align = "bmi",
								offset = { x = 0, y = G.ROOM.T.y + 29 },
								major = G.hand,
								bond = "Weak",
							},
						})
						if G.blind_select then
							-- print("restoring blind select")
							G.blind_select.states.visible = true
							G.blind_select.alignment.offset.y = 0.8 - (G.hand.T.y - G.jokers.T.y) + G.blind_select.T.h
							G.ROOM.jiggle = G.ROOM.jiggle + 3
							G.blind_select.alignment.offset.x = 0
							return true
						end
						return false
					end,
				}))
				return true
			end,
		}))
	else
		G.E_MANAGER:add_event(Event({
			func = function()
				G.E_MANAGER:add_event(Event({
					trigger = "immediate",
					blocking = false,
					func = function()
							-- print("restoring blind select")
							G.blind_select.states.visible = true
							G.blind_select.alignment.offset.y = 0.8 - ((G.hand.T.y or 8.88963414634146) - G.jokers.T.y) + G.blind_select.T.h
							G.ROOM.jiggle = G.ROOM.jiggle + 3
							G.blind_select.alignment.offset.x = 0
							return true
					end,
				}))
				return true
			end,
		}))
	end
  G.E_MANAGER:add_event(Event({ func = function() save_run(); return true end}))
end

local orig_blind_select = Game.update_blind_select
Game.update_blind_select = function(self, dt)
	orig_blind_select(self, dt)
	SMODS.calculate_context({ keys_blind_selected = true })
end

local orig_new_round = new_round
new_round = function()
	SMODS.calculate_context({ keys_new_round = true })
	orig_new_round()
end

CrissCross.KEYS = CrissCross.KEYS or {}
CrissCross.KEYS.keys_redeem_item = function(forced_key, scale, should_save)
	local selected_item = forced_key or SMODS.poll_object({ type = "Voucher" })
	local scale = scale or 1
	local _card = SMODS.create_card({ area = G.play, key = selected_item, scale = { w = scale, h = scale } })
	_card:add_to_deck()
	_card.cost = 0
	_card.from_tag = true
	G.play:emplace(_card)
	-- delay(0.8)
	G.FUNCS.use_card({ config = { ref_table = _card } }, false, should_save or false)
	_card:start_materialize()
end

CrissCross.KEYS.config = CrissCross.KEYS.config or {}
CrissCross.KEYS.config.extra = CrissCross.KEYS.config.extra or {}
SMODS.merge_defaults(CrissCross.KEYS.config.extra, { number_of_rounds = G.GAME and G.GAME.crcr_keys_number_of_rounds or 5 })
local calc_ref = CrissCross.Developers["Axyraandas"].calculate
CrissCross.Developers["Axyraandas"].calculate = function(self, context)
	if calc_ref then calc_ref() end
	-- initialize thieves
	if context.blind_defeated and (not CrissCross.KEYS.thief_initial or CrissCross.KEYS.thief_initial == 0) then
		local thieves = 0
		for _, v in pairs(G.jokers.cards) do
			if v.config.center_key == "j_crcr_keys_thief" then
				thieves = thieves + 1
				v.ability.extra.thief_count = thieves
				v.ability.extra.thief_redeemed = false
			end
		end
		if thieves > 0 then
			CrissCross.KEYS.thief_initial = 1
			G.GAME.keys_thief_count = thieves
		end
		-- print("thief initial is:", CrissCross.KEYS.thief_initial)
		-- print("Thief count is:", G.GAME.keys_thief_count)
	end

	-- reset thieves
	if context.setting_blind and (CrissCross.KEYS.thief_initial or 0) > 0 then
		CrissCross.KEYS.thief_initial = nil
	end
	-- Redeem keypacks each round
	if
		(CrissCross.KEYS.thief_initial == (G.GAME.keys_thief_count or 0) + 1 and context.ending_booster)
		or (CrissCross.KEYS.thief_initial == nil and context.blind_defeated)
    then     	    CrissCross.KEYS.thief_initial = 0 end
	if context.blind_defeated and G.GAME.crcr_enabled_mechanics.keys then
		G.GAME.crcr_keys_free_pack_rounds_until = G.GAME.crcr_keys_free_pack_rounds_until - 1
		if CrissCross.KEYS.Debug.prints then print("Should trigger: "..tostring(G.GAME.crcr_keys_free_pack_rounds_until <= 0)) end
    	local number_of_rounds = math.max(1, G.GAME.crcr_keys_number_of_rounds or CrissCross.KEYS.config.extra.number_of_rounds or 5)
    	if G.GAME.crcr_enabled_mechanics.keys and (G.GAME.crcr_keys_free_pack_rounds_until <= 0) then
			if CrissCross.KEYS.Debug.prints then print("Queueing event") end
    	    G.E_MANAGER:add_event(Event({
    	      trigger = "immediate",
    	      blocking = false,
    	      no_delete = true,
    	      func = function()
    	        if not G.blind_select then return false end
    	        -- print("meow meow meow meow")
    	        CrissCross.KEYS.keys_redeem_item(CrissCross.KEYS.free_key_pack(true))
				      G.GAME.crcr_keys_free_pack_rounds_until = number_of_rounds
    	        return true
    	      end,
    	    }))
		end
	end

	if G.GAME and context.crcr_key_consumed and G.GAME.crcr_enabled_mechanics.keys then
		G.GAME.crisscross_keys_consumed = G.GAME.crisscross_keys_consumed + 1
	end
end

local crcr_keys_toggle_shop = G.FUNCS.toggle_shop
G.FUNCS.toggle_shop = function(e)
	SMODS.calculate_context({ toggling_shop = true })
	crcr_keys_toggle_shop(e)
end

local crcr_keys_calculate_context = SMODS.calculate_context
SMODS.calculate_context = function(context, ...)
	if context.ending_booster then
		CrissCross.KEYS.thief_incremented = nil
	end
	return crcr_keys_calculate_context(context, ...)
end

--[[    calculate = function(self, card, context)
        if context.starting_gateway_select or context.crcr_thief_delayed then
            if context.crcr_thief_delayed then print(card.ability.extra.effect_allowed) end
            -- Basic explanation of what's happening here:
            -- First thief does all its effects, sets currently_executing to true and everyone but its effect_allowed to false.
            -- Upon finishing (finishing the booster pack), it's no longer currently_executing and the next thief gets its effect_allowed to true, then the context is calculated so it can run.
            -- After all thieves have finished, effect_allowed is set to true for all thieves.
            if not card.ability.extra.effect_allowed then return end
            --local index
            --for i, joker in ipairs(G.jokers.cards) do
            --    if joker == card then index = i
            --    end
            --end
            --print(tostring(card.ability.extra.effect_allowed).." "..index)

            for i, joker in ipairs(G.jokers.cards) do
                if joker ~= card and joker.config.center.key == "j_crcr_keys_thief" then
                    joker.ability.extra.effect_allowed = false
                    print(i.." is disallowed")
                end
            end

            card.ability.extra.currently_executing = true
            G.should_gateway_select_return = false

            G.E_MANAGER:add_event(Event({
                trigger = "immediate",
                func = function()
                    CrissCross.KEYS.keys_redeem_item(SMODS.poll_object({ type = "Voucher" }))
                    G.E_MANAGER:add_event(Event({
                        trigger = "immediate",
                        func = function()
                            G.STATE = G.STATES.SMODS_BOOSTER_OPENED
                            CrissCross.KEYS.keys_redeem_item(SMODS.poll_object({ type = "Booster" }), 1.27)
                            return true
                        end,
                    }))
                    return true
                end,
            }))
        elseif context.ending_booster and card.ability.extra.currently_executing then
            G.E_MANAGER:add_event(Event({
                trigger = "immediate",
                func = function()
                    card.ability.extra.currently_executing = false
                    card.ability.extra.effect_allowed = false
                    local found_self = false
                    local found_next_thief = false
                    for _, joker in ipairs(G.jokers.cards) do
                        if joker == card then found_self = true print("hey it's me it's joker") end
                        if joker ~= card and joker.config.center.key == "j_crcr_keys_thief" and found_self == true then
                            joker.ability.extra.effect_allowed = true
                            print("allowed")
                            found_next_thief = true
                            break
                        end
                    end
                    SMODS.calculate_effect({message = localize("k_crcr_keys_stolen")}, card)
                    if found_next_thief then SMODS.calculate_context{crcr_thief_delayed = true} print("delayed effects are back")
                    else
                        for _, joker in ipairs(G.jokers.cards) do
                            if joker.config.center.key == "j_crcr_keys_thief" then
                                card.ability.extra.effect_allowed = true
                            end
                        end
                        G.should_gateway_select_return = true
                    end
                    return true
                end,
            }))
        end
    end]]
--
