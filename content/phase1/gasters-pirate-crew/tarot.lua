SMODS.Atlas{
	key = "wdg_tarot",
	path = "phase1/gasters-pirate-crew/tarot.png",
	px = 71,
	py = 95
}

SMODS.Consumable{
	set = "Tarot",
	atlas = "wdg_tarot",
	key = "wdg_tarot_alchemist",
	mechanics = { "wdg_status", },
	config = {uses = 3},
	loc_vars = function(self, info_queue, card)
		return {vars = {card.ability.uses, card.ability.uses == 1 and "" or "s"}}
	end,
	can_use = function (self, card)
		return #G.deck.cards >= 1 and G.STATE == G.STATES.CRCR_WDG_BREW_STATION
	end,
	keep_on_use = function (self, card)
		return card.ability.uses > 1
	end,
	use = function (self, card, area, copier)
		card.ability.uses = card.ability.uses - 1
		---@type Card
		local _card = pseudorandom_element(G.deck.cards, "crcr_wdg_tarot_alchemist")
		_card:remove_from_deck()
		local copy = copy_card(_card)
		G.crcr_wdg_ingredients:emplace(copy)
		_card:remove() -- avoid calculations, since we aren't actually destroying the card
		if _card.facing == "back" then
			_card:flip()
		end
	end,
	crcr_credits = {
		art = "foo54",
		code = {"foo54"},
		team = "gasters_pirate_crew"
	},
}

-- todo: don't overlevel things
SMODS.Consumable{
	set = "Spectral",
	atlas = "wdg_tarot",
	pos = { x=1, y=0 },
	mechanics = { "wdg_status", },
	key = "wdg_proliferate",
	config = {extra = {levels = 1}},
	loc_vars = function(self, info_queue, card)
		return {vars = {card.ability.extra.levels}}
	end,
	use = function(self, card, area, copier)
		for _, other_card in ipairs(G.I.CARD) do
			if other_card.is and other_card:is(Card) then
				if other_card.ability.crcr_wdg_statuses then
					for status, _ in pairs(other_card.ability.crcr_wdg_statuses) do
						CrissCross.WingGaster.add_status({
							card = other_card,
							status = status,
							amount = card.ability.extra.levels
						})
					end
				end
			end
		end
	end,
	can_use = function (self, card)
		return true
	end,
	crcr_credits = {
		art = "alexi",
		code = {"alexi"},
		team = "gasters_pirate_crew"
	},
}