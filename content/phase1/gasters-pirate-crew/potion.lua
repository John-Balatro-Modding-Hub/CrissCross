SMODS.ConsumableType{
	key = "crcr_wdg_Potion",
	primary_colour = HEX("019c94"),
	secondary_colour = HEX("019c94"),
	collection_rows = {4, 4},
	in_shop = false,
	shop_rate = 0,
	prefix_config = {
		key = {
			mod = false
		}
	},
	default = "c_crcr_wdg_potion_dummy",
    cauldron_colours = {HEX("019c94"), HEX("3ddb3a"), HEX("bcfd87")},
}

-- SMODS.UndiscoveredSprite{
-- 	key = "crcr_wdg_potion",
-- 	atlas = "tuning",
-- 	pos = {x = 0, y = 0}
-- }

function CrissCross.WingGaster.default_loc_vars (self, info_queue, card)
	return {vars = {card.ability.max_highlighted, card.ability.level or 1}}
end

function CrissCross.WingGaster.default_can_use (self, card)
	if card.ability.status and card.ability.max_highlighted then
		local targets = 0
		---@type CrissCross.WingGaster.StatusClass
		local target_status = G.P_CENTERS[card.ability.status]
		for _, cardarea in ipairs(G.I.CARDAREA) do
			if cardarea.highlighted then
				for _, _card in ipairs(cardarea.highlighted) do
					if _card ~= card and CrissCross.WingGaster.can_apply(_card, target_status) then
						targets = targets + 1
					end
				end
			end
		end
		return targets > 0 and targets <= card.ability.max_highlighted
	end
end

function CrissCross.WingGaster.default_use (self, card, area)
	if card.ability.status and card.ability.max_highlighted then
		local targets = {}
		---@type CrissCross.WingGaster.StatusClass
		local target_status = G.P_CENTERS[card.ability.status]
		for _, cardarea in ipairs(G.I.CARDAREA) do
			if cardarea.highlighted then
				for _, _card in ipairs(cardarea.highlighted) do
					if _card ~= card and CrissCross.WingGaster.can_apply(_card, target_status) then
						targets[#targets+1] = _card
					end
				end
			end
		end
		if #targets > 0 and #targets <= card.ability.max_highlighted then
			for _, _card in ipairs(targets) do
				CrissCross.WingGaster.add_status{
					card = _card,
					status = card.ability.status,
					amount = card.ability.level or 1
				}
			end
		end
	end
end

---@param args CrissCross.WingGaster.PotionClass
function CrissCross.WingGaster.Potion (args)
	args.set = "crcr_wdg_Potion"
	args.key = "wdg_potion_" .. args.key
	args.mechanics = args.mechanics or {}
	args.mechanics[#args.mechanics+1] = "wdg_status"
	args.use = args.use or CrissCross.WingGaster.default_use
	args.can_use = args.can_use or CrissCross.WingGaster.default_can_use
	args.loc_vars = args.loc_vars or CrissCross.WingGaster.default_loc_vars
---@diagnostic disable-next-line: return-type-mismatch
	return SMODS.Consumable(args)
end