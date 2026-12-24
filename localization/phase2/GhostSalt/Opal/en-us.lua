return {
	descriptions = {
		crcr_Die = {
			die_crcr_superlucky = {
				name = "Super Lucky Die",
				text = {
					"Often rolls {C:attention}II{}, but",
					"also has {C:attention}0{} and {C:attention}VIII{}"
				}
			},
		},
		Other = {
			die_face_crcr_0_superlucky = {
				name = "0",
				text = {
					"{C:white,X:mult}X#1#{} Mult on {C:attention}first{}",
					"hand of round"
				}
			},
			die_face_crcr_ii = {
				name = "II",
				text = {
					"When rolled, spin a {C:gold}Wheel{}",
					"with {C:attention}4 Deuces{}, {C:attention}2{} {C:tarot}Trebles{},",
					"{C:attention}1{} {C:money}Double{} and {C:attention}1{} {C:red}Miss{}"
				}
			},
			die_face_crcr_viii = {
				name = "VIII",
				text = {
					"When rolled, spin a",
					"{C:gold}Wheel{} with {C:attention}9{} {C:red}Misses{}",
					"and {C:attention}1{} {C:money}Jackpot{}"
				}
			},
		},
		crcr_Prize = {
			pz_crcr_ghostsalt_jackpot = {
				name = "Jackpot",
				text = {
					"Earn {C:money}$#1#{}",
					"on {C:red}discard{}"
				}
			},
			pz_crcr_ghostsalt_jackpot_miss = {
				name = "Miss",
				text = { "{C:inactive}No reward{}" }
			},
			pz_crcr_ghostsalt_deuce = {
				name = "Deuce",
				text = {
					"Earn {C:money}$#1#{} when",
					"hand is played"
				}
			},
			pz_crcr_ghostsalt_tarots = {
				name = "Treble",
				text = {
					"When landed on,",
					"fills your {C:attention}consumable{}",
					"{C:attention}slots{} with {C:tarot}Tarot{} cards"
				}
			},
			pz_crcr_ghostsalt_double = {
				name = "Double",
				text = {
					"When landed on,",
					"doubles money",
					"{C:inactive}(Max of {C:money}$#1#{C:inactive}){}"
				}
			},
		}
	},
	misc = {
		dictionary = {
		}
	}
}
