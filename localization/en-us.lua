return {
	descriptions = {
		Gameset = {
    		c_crcr_gameset_modest = {
    		    name = "Modest",
    			text = {
    			    "Start with one {C:spectral}Mechanic",
    				"Unlock more during the run",
    				"as it progresses"
    			}
    		},
    		c_crcr_gameset_madness = {
    		    name = "Madness",
    			text = {
    			    "ALL {C:spectral}Mechanics{} are enabled",
    			}
    		},
    		c_crcr_gameset_mysterious = {
    		    name = "Mysterious",
    			text = {
    			    "Choose which {C:spectral}Mechanics{} are",
                    "enabled at run start"
    			}
    		},
		},
		crcr_Die = {
			die_crcr_dice_have_no_eyes = {
				name = "Dice Have No Eyes",
				text = {
					"Roll {C:attention}6{} to Start!",
					"This Die {C:green}rerolls{} after",
					"each played hand"
				}
			},
		},
		Other = {
			die_face_crcr_dice_have_no_eyes_1 = {
				name = "1{C:inactive}..?{}",
				text = {
					{
						"If on a {C:attention}Blind{}",
						"{C:chips}+StoredChips{} Chips",
						"{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
					},
					{
						"First {C:attention}card{} in",
						"hand gets {C:red,E:2}eaten{}"
					}
				}
			},
			die_face_crcr_dice_have_no_eyes_2 = {
				name = "2{C:inactive}..?{}",
				text = {
					{
						"If on a {C:attention}Blind{}",
						"{C:chips}+StoredChips{} Chips",
						"{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
					},
					{
						"{C:green}Reroll{} adjacent",
						"Dice when rolled"
					}
				}
			},
			die_face_crcr_dice_have_no_eyes_3 = {
				name = "3{C:inactive}..?{}",
				text = {
					{
						"If on a {C:attention}Blind{}",
						"{C:chips}+StoredChips{} Chips",
						"{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
					},
					{
						"{C:mult}+#2#{} Mult",
					}
				}
			},
			die_face_crcr_dice_have_no_eyes_4 = {
				name = "4{C:inactive}..?{}",
				text = {
					{
						"If on a {C:attention}Blind{}",
						"{C:chips}+StoredChips{} Chips",
						"{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
					},
					{
						"{C:chips}+#2#{} Chips",
					}
				}
			},
			die_face_crcr_dice_have_no_eyes_5 = {
				name = "5{C:inactive}..?{}",
				text = {
					{
						"If on a {C:attention}Blind{}",
						"{C:chips}+StoredChips{} Chips",
						"{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
					},
					{
						"Earn {C:money}$#2#{}",
						"when rolled"
					}
				}
			},
			die_face_crcr_dice_have_no_eyes_6 = {
				name = "6{C:inactive}..?{}",
				text = {
					{
						"If on a {C:attention}Blind{}",
						"{C:chips}+StoredChips{} Chips",
						"{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
					},
					{
						"{C:white,X:blind}X#2#{} Blind size",
						"when rolled or",
						"{C:attention}Blind{} selected"
					}
				}
			},
		}
	},
	misc = {
    	dictionary = {
            run_select_crcr_gameset_choice = "Select Gameset",
            run_select_crcr_mechanics_choice = "Select Mechanics",
            k_gameset = "Gameset",
            k_mechanic = "Mechanic",
            k_solo_participants = "Solo Participants",
            k_crcr_credits_page = "Credits",
            k_mechanic_pack = "Choose a Mechanic",
            crcr_by_code = "Code by ",
            crcr_by_art = "Art by ",
            crcr_by_team = "of ",
            crcr_comma = ", ",
            crcr_comma_short = ",", -- :droolg:

            b_crcr_mechanics = "Mechanics",
            ph_crcr_mechanics_enabled = "Mechanics enabled:",
            ph_crcr_no_mechanics = "No mechanics enabled",
    	},
	},
}
