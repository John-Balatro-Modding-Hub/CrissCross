SMODS.Atlas {
	key = "wdg_hat",
	path = "phase2/gasters-pirate-crew/minty/hat.png",
	px = 71,
	py = 95,
}

local recursive_check = false
CrissCross.Developers.minty.Hat{
	key = "wdg_hat",
	atlas = "crcr_wdg_hat",
	mechanics = {"hats", "wdg_status"},
	crcr_credits = {
		art = "alexi",
		code = "slimestuff",
	},
	calculate = function (self, card, context)
		if context.crcr_add_status and context.card == card and not recursive_check then
			local status = pseudorandom_element(G.P_CENTER_POOLS.crcr_wdg_Status, 'crcr_wdg_hat', {in_pool=function(s)
				return s.key ~= context.status.key and CrissCross.WingGaster.can_apply(card,s)
			end})
			
			recursive_check = true
			CrissCross.WingGaster.add_status({card=card,status=status.key})
			recursive_check = false
		end
	end
}

CrissCross.Developers.minty.HatCard{
	key = "wdg_hat_card",
	atlas = "crcr_wdg_hat",
	mechanics = {"hats", "wdg_status"},
	compat_areas = {"jokers"},
	compat_types = {
		Joker = true
	},
}