
-- largely based this off the AIJ handling of this but im pretty sure this is The Method period anyway so -w-

table.insert(SMODS.calculation_keys, "crcr_sqx_inject")
if SMODS.other_calculation_keys then
	table.insert(SMODS.other_calculation_keys, "crcr_sqx_inject")
end
table.insert(SMODS.calculation_keys, "crcr_sqx_inject")

local function calculate_inject(val_from, val_to, percent)

	ret = {
		0,
		0
	}

	-- this actually does the transfer calculations
	if next(SMODS.find_card('j_crcr_sqx_pdv')) then
		ret[2] = val_to + (val_from * (percent + 0.05))
	else
		ret[2] = val_to + (val_from * percent)
	end
	ret[1] = val_from - (val_from * percent)

	if ret[1] < 0 then ret[1] = 0 end -- for >100% not setting negative score
	
	-- returnables
	return ret[1], ret[2]
end

local crcr_sqx_inject_mix = false
local crcr_calc_indv_ref = SMODS.calculate_individual_effect
SMODS.calculate_individual_effect = function(effect, scored_card, key, amount, from_edition)
	if key == "crcr_sqx_inject" then

		-- calculations of the scoring itself
		if effect.card and effect.card ~= scored_card then
			juice_card(effect.card)
		end

		local order = {}
		order[1] = effect.from
		order[2] = effect.to

		output_alpha, output_beta = calculate_inject(order[1][2], order[2][2], amount)
		local output = {
			output_alpha,
			output_beta,
		}

		-- Vanilla Accounting of outputs to Actions
		local vanilla_param_list = {
			{'hand_chips', hand_chips},
			{'mult', mult},

			{'dollars', G.GAME.dollars},

			{'hands', G.GAME.current_round.hands_left},
			{'discards', G.GAME.current_round.discards_left},

			{'hand_size', G.hand.config.card_limits.base},
			{'consumeable_slots', G.jokers.config.card_limits.base},
			{'joker_slots', G.consumeables.config.card_limits.base},

			{'blind_chips', G.GAME.blind.chips},
			{'chips', G.GAME.chips},

			{'ante', G.GAME.round_resets.ante},
			{'round', G.GAME.round},
		} 
		for i, param in ipairs(vanilla_param_list) do 
			for j=1, 2 do 
				if param[1] == order[j][1] then
					if param[1] == 'hand_chips' then
						SMODS.Scoring_Parameters.chips:modify(output[j] - order[j][2])
					elseif param[1] == 'mult' then
						SMODS.Scoring_Parameters.mult:modify(output[j] - order[j][2])
					elseif param[1] == 'blind_chips' then
						G.GAME.blind.chips = output[j]
						G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
						G.GAME.blind.role.major.role.major.UIRoot.children[2].children[2].children[2].children[2].children[3]:juice_up()
					elseif param[1] == 'chips' then
						G.GAME.chips = output[j]
						G.GAME.chips_text = number_format(G.GAME.chips)
						G.HUD:get_UIE_by_ID('chip_UI_count'):juice_up()
					elseif param[1] == 'hands' then
						local death_override_calc = effect.override_death and (-1 * (G.GAME.current_round.hands_left - 1)) or math.floor((output[j] - order[j][2]) + 0.5)
						ease_hands_played(death_override_calc)
						G.HUD:get_UIE_by_ID('hand_UI_count'):juice_up()
					elseif param[1] == 'discards' then
						ease_discard(math.floor((output[j] - order[j][2]) + 0.5))
						G.HUD:get_UIE_by_ID('discard_UI_count'):juice_up()
					elseif param[1] == 'dollars' then
						ease_dollars(math.floor((output[j] - order[j][2]) + 0.5))
						G.HUD:get_UIE_by_ID('dollar_text_UI'):juice_up()
					elseif param[1] == 'hand_size' then
						local death_override_calc = effect.override_death and (-1 * (G.GAME.current_round.hands_left - 1)) or (output[j] - order[j][2])
						G.hand:change_size(death_override_calc)
					elseif param[1] == 'consumeable_slots' then
						G.consumeables:change_size(output[j] - order[j][2])
					elseif param[1] == 'joker_slots' then
						G.jokers:change_size(output[j] - order[j][2])
					elseif param[1] == 'ante' then
						ease_ante(output[j] - order[j][2])
					else
						param[2] = output[j]
					end
				end
			end
		end

		
		local modded_inject_visual = false

		-- Ditto, but for mod objects
		for i, param in ipairs(CrissCross.squeax09.modded_inject_param_list) do 
			for j=1, 2 do 
				if order[j][1] == param[1] then
					param[2] = output[j]
					if param.func then param.func(output[j], order[j][2]) end
					for k, func in ipairs(CrissCross.squeax09.modded_inject_visuals) do 
						if func[1] == param[1] then
							modded_inject_visual = true
						end
					end
				end
			end
		end

		-- visual in the scoring windows
		local text = (amount * 100) .. "%"
		if next(SMODS.find_card('j_crcr_sqx_pdv')) then
			text = ((amount * 100) + 5) .. "%"
		end
		
		-- Func handling visually, for vanilla
		G.E_MANAGER:add_event(Event({
			trigger = "immediate",
			func = function()

				for i, param in ipairs(vanilla_param_list) do 
					for j=1, 2 do 
						if order[j][1] == param[1] then
							local color = (j == 1) and G.C.SQX_INJECT_BLUE or G.C.SQX_INJECT_ORANGE
							if param[1] == 'hand_chips' then
								ease_colour(G.C.UI_CHIPS, mix_colours(color, G.C.UI_CHIPS, amount))
							elseif param[1] == 'mult' then
								ease_colour(G.C.UI_MULT, mix_colours(color, G.C.UI_MULT, amount))
							elseif param[1] == 'blind_chips' then
								ease_colour(G.C.DYN_UI.MAIN, mix_colours(color, G.C.DYN_UI.MAIN, .9))
                   				ease_background_colour{new_colour = mix_colours(color, G.C.DYN_UI.MAIN, .9), special_colour = darken(mix_colours(color, G.C.DYN_UI.MAIN, .9), 0.2), contrast = 1.5}
							end
						end
					end
				end

				if not crcr_sqx_inject_mix then
					crcr_sqx_inject_mix = true
					G.E_MANAGER:add_event(Event({
						trigger = "after",
						blockable = false,
						blocking = false,
						delay = 5.9,
						func = function()
							ease_colour(G.C.UI_CHIPS , G.C.BLUE, 2)
							ease_colour(G.C.UI_MULT, G.C.RED, 2)
							ease_background_colour_blind(nil, nil)
							crcr_sqx_inject_mix = false
							return true
						end,
					}))
				end
				return true
			end,
		}))

		if modded_inject_visual then
			G.E_MANAGER:add_event(Event({
				trigger = "immediate",
				func = function()
	
					for i, func in ipairs(CrissCross.squeax09.modded_inject_visuals) do 
						for j=1, 2 do 
							if func[1] == order[j][1] then
								func.func()
							end
						end
					end
					return true
				end,
			}))
		end

		-- card that gave the effect does thing
		if not effect.remove_default_message then
			if from_edition then
				card_eval_status_text(
					scored_card,
					"jokers",
					nil,
					percent,
					nil,
					{ message = text, colour = SMODS.Gradients.sqx_inject_gradient, sound = "crcr_sqx_p2editor_blip_2", edition = true }
				)
			else
				card_eval_status_text(
					effect.message_card or effect.juice_card or scored_card or effect.card or effect.focus,
					"extra",
					nil,
					percent,
					nil,
					{ message = text, colour = SMODS.Gradients.sqx_inject_gradient, sound = "crcr_sqx_p2editor_blip_2", edition = true }
				)
			end
		end

		return true
	end

	return crcr_calc_indv_ref(effect, scored_card, key, amount, from_edition)
end

CrissCross.squeax09 = {}

CrissCross.squeax09.modded_inject_param_list = {
	-- test param
	--{'sqx_test', func = function() ease_dollars(output[j] - order[j][2]) end}
}

CrissCross.squeax09.modded_inject_visuals = {
	-- test func
	--{'sqx_test', func = function() print("yeah") end}
}
