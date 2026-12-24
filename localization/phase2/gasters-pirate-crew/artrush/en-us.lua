return {
	descriptions = {
		Joker = {
			j_crcr_wdg_mechanical_mixer = {
				name = "Mechanical Mixer",
				text = {
					{
						"When {C:attention}cranked{}",
						"gain {C:purple}+1{} Charge",
					},
					{
						"When {C:attention}added to the Cauldron{}",
						"with at least {C:purple}1{} charge",
						"Consume {C:purple}1{} charge",
						"and add {C:attention}a random card{} instead",
					},
					{
						"{C:inactive}(Currently {C:purple}#1#{} {C:inactive}Charges)",
					}
				}
			},
			j_crcr_shitfuck3 = {
				name = "the shitfuck 3",
				text = {
					{
						"When {C:attention}cranked{}, destroy {C:attention}#1#{} random cards in hand, gain",
						"{C:money}floor(atan2(leftmost destroyed card's rank, rightmost",
						"{C:money}destroyed card's rank) / #2#){} Dollars, then self-destruct",
						"{C:inactive,s:.8}(atan2 is in degrees)",
					}
				}
			},
		},
		crcr_wdg_Status = {
			crcr_wdg_s_superheated = {
				name = "Superheated",
				text = {
					"When {C:attention}Blind{} is selected",
					"crank this {C:attention}Joker #1#{} time#2#"
				}
			},
			crcr_wdg_s_superheated_collection = {
				name = "Superheated",
				text = {
					"When {C:attention}Blind{} is selected",
					"crank this {C:attention}Joker",
					"{C:attention}#1#{} time per level"
				}
			},
			crcr_wdg_s_shocked = {
				name = "{V:1}Shocked",
				text = {
					"When this card {C:attention}triggers{}",
					"crank {C:attention}the Joker to the right{} once"
				}
			},
		},
		crcr_wdg_Potion = {
			c_crcr_wdg_potion_blaze_cake = {
				name = "Blaze Cake",
				text = {
					"Apply {C:crcr_wdg_superheated}Superheated #2#{} to {C:attention}#1#",
					"selected {C:attention}Crankable Joker"
				}
			},
			c_crcr_wdg_potion_taser = {
				name = "Taser",
				text = {
					"Apply {X:crcr_wdg_shocked}Shocked{} to {C:attention}#1#",
					"selected {C:attention}Joker"
				}
			},
		}
	},
	misc = {
		dictionary = {
			k_crcr_wdg_mixer_ex = 'Mixed!'
		}
	}
}
