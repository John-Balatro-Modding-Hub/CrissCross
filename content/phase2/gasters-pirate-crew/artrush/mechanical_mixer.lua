SMODS.Atlas {
	key = "wdg_artrush_mechanical_mixer",
	path = "phase2/gasters-pirate-crew/Artrush/mechanical_mixer.png",
    -- atlas_table = "ANIMATION_ATLAS",
	px = 71,
	py = 95,
    -- frames = 4,
}

-- idk if it's legal to edit file in phase 1 for this so
local thej = SMODS.Joker {
    key = 'wdg_mechanical_mixer',
    atlas = 'wdg_artrush_mechanical_mixer',
    mechanics = { 'contraptions', 'wdg_status' },
    config = {
        contraption = true, 
        extras = {
            charges = 0,
        }
    },
    rarity = 3,
    cost = 7,
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                card.ability.extras.charges
            }
        }
    end,
    gear_pos = { 0.5, 0. },
	crcr_credits = {
		art = "aikoyori",
		code = "aikoyori",
		team = "gasters_pirate_crew",
	},
    crank = function(self, card, source)
        card.ability.extras.charges = (card.ability.extras.charges or 0) + 1
    end,
    update = CrissCross.Teams.Artrush.contraption_update,
}

CrissCross.WingGaster.MIXER_ALLOWED_SETS = {
    'Tarot',
    'Joker',
    'Spectral',
    'Planet',
    'Base',
    'Enhanced',
    'crcr_wdg_Potion',
    'Wrench',
    'crcr_Die',
    'crcr_minty_hat_card',
    'crcr_keys_consumables',
}

local aih = G.FUNCS.crcr_wdg_add_ingredient
function G.FUNCS.crcr_wdg_add_ingredient(e)
    local card = e.config.ref_table
    if card.config.center.key == thej.key and card.ability.extras.charges > 0 then
        SMODS.calculate_effect({
            func = function ()
                card.ability.extras.charges = card.ability.extras.charges - 1
            end,
            message = localize("k_crcr_wdg_mixer_ex"),
        }, card)
        local c2 = SMODS.create_card({set = pseudorandom_element(CrissCross.WingGaster.MIXER_ALLOWED_SETS)})
        G.crcr_wdg_ingredients:emplace(c2)
        SMODS.calculate_context{
            crcr_add_ingredient = true,
            card = c2
        }
    else
        return aih(e)
    end
end
