SMODS.Joker {
	key = "tsen",
	atlas = "crcr_wdg_jokers_phase2",
    pos = {x=0, y=0},
	mechanics = {"wdg_status", "cache"},
	blueprint_compat = true,
	rarity = 3,
	cost = 8,
    config = {
        extra = { xmult = 1.5 }
    },
	loc_vars = function(self, info_queue, card)
		return {
            vars = {card.ability.extra.xmult}
        }
	end,
	calculate = function(self, card, context)
		if context.joker_main then
			return {
                xmult = card.ability.extra.xmult
            }
		end

        if context.card_cached and context.other_card.ability.crcr_wdg_statuses then
            for status, _ in pairs(context.other_card.ability.crcr_wdg_statuses) do
                local data = CrissCross.WingGaster.get_status_data(context.other_card, G.P_CENTERS[status])
                if data then -- I'M GONNA FUCKING KILL SOMEONE
                    CrissCross.WingGaster.add_status({
                        card = card,
                        status = status,
                        amount = data.amt,
                        force = true
                    })
                end
            end
        end
        -- achievement check, dw abt crediting me for this -elle
        if context.crcr_add_status and context.card == card then
            local check = true
            for _, v in ipairs(G.P_CENTER_POOLS.crcr_wdg_Status) do -- using G.playing_cards[1] is SCUFFED AF but oh well
                local can = not not (not (v:can_apply(card) or v:can_apply(G.playing_cards[1])) or card.ability.crcr_wdg_statuses[v.key]) -- not using universal check as that returns false if ur at max level
                check = check and can
            end
            if check then check_for_unlock{type="wdg_tsen"} end
        end
	end,
	crcr_credits = {
		art = "alexi",
		code = "tsen", -- hehe
		team = "gasters_pirate_crew"
	}
}