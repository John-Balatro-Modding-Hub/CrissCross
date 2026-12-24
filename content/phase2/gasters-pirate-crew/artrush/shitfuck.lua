SMODS.Atlas {
	key = "shitfuck",
	path = "phase2/gasters-pirate-crew/Artrush/shitfuck3.png",
	atlas_table = 'ANIMATION_ATLAS',
	px = 71,
	py = 95,
	frames = 739,
	fps = 1/0.03
}

SMODS.Joker{
	key = "shitfuck3",
	atlas = "crcr_shitfuck",
	mechanics = {"contraptions", "atypical_operation"},
	blueprint_compat = false,
	rarity = 2,
	cost = 6,
    gear_pos = { 0.5, 0. },
	loc_vars = function(self, info_queue, card)
		return {vars={card.ability.extra.count,card.ability.extra.div}}
	end,
	config = {
		contraption = true,
		extra = {
			count = 3,
			div = 4
		}
	},
	crank = function(self, card, source)
		local cards,targets = SMODS.shallow_copy(G.hand.cards), {}
		for i = 1, card.ability.extra.count do
			local t,index = pseudorandom_element(cards,'crcr_shitfuck3_card')
			if t then
				cards[index] = nil
				targets[#targets+1] = t
			end
		end

		if #targets >0 and not card.ability.extra.destroyed then
			local spotted = 0
			local leftmost, rightmost
			for i, v in ipairs(G.hand.cards) do
				if CrissCross.WingGaster.table_contains(targets,v) then
					spotted = spotted + 1
					if spotted == 1 then
						leftmost = v
					elseif spotted == #targets then
						rightmost = v
					end
				end
			end

			card.ability.extra.destroyed = true
			local dollars = math.atan2(leftmost.base.id,rightmost.base.id)
			dollars = dollars ~= dollars and 0 or dollars
			dollars = math.floor(math.deg(dollars)/card.ability.extra.div)
			SMODS.destroy_cards(targets)
			G.E_MANAGER:add_event(Event{func=function() ease_dollars(dollars) return true end})
			SMODS.destroy_cards(card)
		end
	end,
	crcr_credits = {
		art = {"alexi", "slimestuff"},
		code = "slimestuff",
		team = "gasters_pirate_crew"
	}
}