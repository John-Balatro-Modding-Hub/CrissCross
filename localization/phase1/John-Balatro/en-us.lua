return {
	descriptions = {
	    CrissCross = {
			["dev_John Balatro"] = {
			    name = "John Balatro",
				text = {
				    {
						"Thank you for joining my Event!",
						"This is going to be removed in the",
						"final build so .... uhh"
					},
					{
	                    "Play Numbergem or Something"
					},
				},
			}
		},
		Mechanic = {
		    mech_crcr_farmmerge = {
				name = "Farm Merge",
				text = {
				    {
    				    "Merge {C:green}Crops{} to level them up!",
    					"{C:gold}Sell{} them or use their {C:green}bonuses",
					},
					{
    					"{C:inactive}(This Mechanic is left as an example",
    					"{C:inactive}and will not be in the final mod)"
					}
				}
			}
		},
		Joker = {
		    j_crcr_jb_farmer = {
				name = "Farmer",
				text = {
				    "Create {C:attention}#1#{} {C:green}Crops{}",
                    "when {C:attention}Blind{} is selected",
                    "{C:inactive}(Must have room)",
				}
			}
		},
		Back = {
		    b_crcr_dark_green = {
				name = "Dark Green Deck",
				text = {
				    "{C:dark_edition}+#1#{} Consumeable Slots",
                    "Create {C:attention}#2#{} {C:green}Crops{}",
                    "at start of run"
				}
			}
		},
		Tag = {
			tag_crcr_crop = {
				name = "Crop Tag",
				text = {
					"Gives some Crops",
				},
			},
		},
		Crop = {
		    c_crcr_jb_carrot = {
				name = "Carrot",
				text = {
				    {
    				    "{C:inactive,s:0.8}(level #1#)",
    					"{C:mult}+#2#{} Mult",
    					"{X:spectral,C:white}X#3#{} Mult given per level",
    					"{C:inactive}(Currently {C:mult}+#4#{C:inactive} Mult)",
					},
					{
					    "{C:attention}Use{} this to merge three",
						"{C:attention}Carrots{} of the same level",
						"and level them up!",
						"{C:inactive,s:0.8}(max level 4)",
					}
				}
			},
            c_crcr_jb_wheat = {
               	name = "Wheat",
               	text = {
               	    {
    				    "{C:inactive,s:0.8}(level #1#)",
       					"{C:chips}+#2#{} Chips",
       					"{X:spectral,C:white}X#3#{} Chips given per level",
       					"{C:inactive}(Currently {C:chips}+#4#{C:inactive} Chips)",
              		},
              		{
              		    "{C:attention}Use{} this to merge three",
             			"{C:attention}Wheat{} of the same level",
             			"and level them up!",
             			"{C:inactive,s:0.8}(max level 4)",
              		}
               	}
            },
		}
	},
	misc = {
    	dictionary = {
            k_crop = "Crop",
            b_crop_cards = "Crops",
            k_plus_crops = "+Crops",
    	},
	},
}
