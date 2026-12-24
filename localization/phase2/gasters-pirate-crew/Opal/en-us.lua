return {
	descriptions = {
		Joker = {
			j_crcr_intrusive = {
				name = "{f:crcr_barcode}!!__INTRUSIVE__!!",
				text = {
					"Spin a {C:gold}Wheel{} based on the",
					"currently enabled {C:attention}Mechanics"
				}
			}
		},
		crcr_Die = {
			die_crcr_intrusive_bomb = {
				name = "{f:crcr_barcode}!!__BOMB_DIE__!!",
				text = {
					"Has a {C:attention}#1#{} second timer and",
					"{C:red}self-destructs{} upon reaching {C:attention}0",
					"Die {C:green}rerolls{} after each played hand"
				}
			}
		},
		Other = {
			die_face_crcr_intrusive1 = {
				name = "{f:crcr_beech}1",
				text = {
					"Create a random {C:attention}consumable",
					"{C:inactive}(Must have room)"
				}
			},
			die_face_crcr_intrusive2 = {
				name = "{f:crcr_beech}2",
				text = {
					"Played cards give",
					"{C:white,X:mult}X#1#{} Mult when scored"
				}
			},
			die_face_crcr_intrusive3 = {
				name = "{f:crcr_beech}3",
				text = {
					"Jokers have a",
					"{C:green}#1# in #2#{} chance",
					"to retrigger"
				}
			},
			die_face_crcr_intrusive4 = {
				name = "{f:crcr_beech}4",
				text = {
					"Create a {C:attention}copy{} of this Die",
					"and split the remaining",
					"{C:attention}time{} between both Dice"
				}
			},
			die_face_crcr_intrusive5 = {
				name = "{f:crcr_beech}5",
				text = {
					"Spin the {C:crcr_intrusive}Intrusive{} wheel"
				}
			},
			die_face_crcr_intrusive6 = {
				name = "{f:crcr_beech}6",
				text = {
					"{C:green}Reroll{} a random Die"
				}
			}
		},
		crcr_Prize = {
			pz_crcr_intrusive_dice = {
				name = "{f:crcr_barcode}!!__DICE__!!",
				text = {
					"Create a {C:crcr_intrusive}Bomb Die"
				}
			},
			pz_crcr_intrusive_contraptions = {
				name = "{f:crcr_barcode}!!__CONTRAPTIONS__!!",
				text = {
					"Crank all held {C:attention}Jokers{} once"
				}
			},
			pz_crcr_intrusive_status = {
				name = "{f:crcr_barcode}!!__STATUS_EFFECTS__!!",
				text = {
					"Give a random held",
					"card {C:crcr_intrusive}Intrusive"
				}
			},
			pz_crcr_intrusive_cache = {
				name = "{f:crcr_barcode}!!__CACHE__!!",
				text = {
					"{C:crcr_cache}Cache{} a random held Card",
					"and apply a random {C:attention}Enhancement"
				}
			},
			pz_crcr_intrusive_hats = {
				name = "{f:crcr_barcode}!!__COOL_HATS__!!",
				text = {
					"Give a random {C:attention}Joker",
					"a random {C:attention}Hat"
				}
			},
			pz_crcr_intrusive_atyp = {
				name = "{f:crcr_barcode}!!__ATYPICAL_OPERATIONS__!!",
				text = {
					"Convert Money and Round Score",
					"to Base {element:1}"
		}}},
		crcr_wdg_Status = {
			crcr_wdg_s_intrusive = {
				name = "{f:crcr_barcode}!!__INTRUSIVE__!!",
				text = {
					"{C:green}#1# in #2#{} chance to",
					"spin the {C:crcr_intrusive}Intrusive{} wheel"
	}}}},
	misc = {
    	dictionary = {
			-- Mechanic Names
			name_pz_crcr_intrusive_dice = "DICE",
			name_pz_crcr_intrusive_contraptions = "COGS",
			name_pz_crcr_intrusive_status = "STATUS",
			name_pz_crcr_intrusive_cache = "CACHE",
			name_pz_crcr_intrusive_hats = "HATS",
			name_pz_crcr_intrusive_atyp = "ATYP.OPS",

			-- Flavour text
			crcr_intrusive_textstart = "???",
			flavour_pz_crcr_intrusive_dice = "BOOM :=)",
			flavour_pz_crcr_intrusive_contraptions = "CRANKING/ IT!",
			flavour_pz_crcr_intrusive_status = "SSP IN  THE WHEE L LL LL",
			flavour_pz_crcr_intrusive_cache = "BAD TIM!::E NO,W!",
			flavour_pz_crcr_intrusive_hats = "THINK AGAIN",
			flavour_pz_crcr_intrusive_atyp = "LUCKY! CHA CHA",
	}}
}