return {
	descriptions = {
	    CrissCross = {
		["dev_squeax09"] = {
			    name = "squeax09",
				text = {
				    {
						"they call me the washed machine",
						"oh and also {C:green,E:1}Gabby{}",
						"{s:0.8}you may have noticed i have taken over a certain laboratory",
						"{s:0.8}for a little bit i definitely got permission don't worry"
					},
					{
						"Anyway, I do hope {C:inject_gradient}Inject{} was an interesting",
						"Mechanic to play around with! I was on a time crunch in the latter end",
						"of the first phase, but I still definitely think I cooked period.",
						"This was my first event where I ran solo, so it was definitely",
						"cool to see what I could do and to flex my modding prowess a little.",
					},
					{
						"On that, you've probably seen my work in {C:attention}Balacats{},",
						"{C:blue}Fish and Chips{}, and as part of the {C:dark_edition}Spectrallib{} team.",
						"I also happen to still be working on a mod, {C:81cefd,E:1}WASHMACHINE{},",
						"that I can hopefully have released by the end of the year!",
						"{element:1}"
					}
				},
			}
		},
		Mechanic = {
		    mech_crcr_inject = {
				name = "inject.mch",
				text = {
				    {
						"Use {C:inject_gradient}Inject{}, a new scoring",
						"parameter, to transfer, swap,",
						"and shuffle your score!",
						"{C:inactive}(Courtesy of SQX Labs.){}"
					},
				}
			}
		},
		Joker = {
		    j_crcr_sqx_hopeful = {
				name = "Hopeful Joker",
				text = {
					{
						"{C:blue}+#1#{} Chips per hand",
						"played this round",
						"{C:inactive}(Currently {C:blue}+#3#{C:inactive} Chips){}"
					},
					{
						"Inject {C:inject_gradient}#2#%{} of {C:inject_blue}Chips{} to {C:inject_orange}Mult{}",
						"on final hand of round"
					}
				}
			},
			j_crcr_sqx_pdv = {
				name = "Pneumatic Diversity Vent",
				text = {
					{
						"Increase all Inject",
						"{C:inject_orange}output{} values by {C:inject_orange}5%{}", -- no value manip compat 4 this atm mainly just cuz of time ;w;
						"{C:inactive}(Does not affect input values){}"
					},
				}
			},
			j_crcr_sqx_faulty_judgement = {
				name = "Faulty JuuJ",
				text = {
					{
						"Inject {E:crcr_sqx_glitching, C:inject_gradient}#1#{C:inject_gradient}%{} of base",
						"{C:inject_blue}Mult{} to {C:inject_orange}Chips{}",
						"when a hand is played"
					},
					{
						"{C:red}+1{} Mult"
					}
				}
			},
			j_crcr_sqx_timecard = {
				name = "Time Card",
				text = {
					{
						"Inject {C:inject_gradient}#1#%{} of {C:inject_blue}Mult{} to {C:inject_orange}Chips{}",
						"whenever a scoring card's {C:attention}rank{}",
						"matches the current {C:attention}hour{}",
						"{C:inactive}(12hr Time; Currently {C:attention}#2#{C:inactive}){}"
					},
				}
			},
			j_crcr_sqx_double_esp = {
				name = "Doppio Espresso", -- doppio espresso implies the existence of diavolo espresso
				text = {
					{
						"Inject {C:inject_gradient}#1#%{} of {C:inject_blue}Chips{} to {C:inject_orange}Mult{}",
						"for each played card when scored",
						"{C:inject_gradient}-#2#%{} per non-{C:attention}Boss Blind{} selected"
					},
				}
			},
		},
		Blind = {
			bl_crcr_sqx_lie = {
				name = 'The Lie',
				text = {
					"Injects 90% of base Chips",
					"into itself each hand"
				}
			},
		}
	},
}
