return {
	descriptions = {
	    CrissCross = {
			["dev_Opal"] = {
			    name = "Opal",
				text = {
                    {'Hello. I am Opal :D',
					'This is my first event in a solo team!',
					'{C:inactive,s:0.7}please gamble please please please'},
					{'Go check out {C:attention,E:1}Opalstuff{}!'}
                },
			}
		},
		Mechanic = {
		    mech_crcr_wheel = {
				name = "Wheel",
				text = {
				    "Spin the {C:gold,E:1}Wheel{} to get {C:attention}Prizes",
				}
			}
		},
		Blind = {
			bl_crcr_gambler = {
				name = 'The Gambler',
				text = {
					"Bet 1/4 of your Money on Red when pressing Play"
				}
			}
		},
		Joker = {
			j_crcr_gambler = {
				name = 'Gambler',
				text = {
					'When hand played, spin a {C:gold}Wheel',
					'to determine what this {C:attention}Joker{} does'
				}
			},
			j_crcr_slot_machine = {
				name = 'Slot Machine',
				text = {
					'When hand played, spin {C:attention}3 {C:gold}Wheels',
					'{s:0.8}Match {C:attention,s:0.8}2{s:0.8} symbols to win {C:mult,s:0.8}Mult',
					'{s:0.8}Match {C:attention,s:0.8}3{s:0.8} to win {X:red,C:white,s:0.8}XMult',
					'{s:0.8} Amounts for each {C:attention,s:0.8}Symbol{s:0.8} listed below'
				}
			},
			j_crcr_saving_throw = {
				name = 'Wheel of Life',
				text = {
					{'Upon Death, spin a {C:gold}Wheel{} with',
					'{C:attention}1{C:green} Yes{} and {C:attention}#1# {C:red}#2#',},
					{'Prevents Death and adds {C:attention}1{C:red} No',
					'if you stop on the {C:green}Yes'}
				}
			},
		},
		crcr_Prize = {
			pz_crcr_mult = {
				name = 'Mult',
				text = {'{C:mult}+#1#{} Mult'}
			},
			pz_crcr_chips = {
				name = 'Chips',
				text = {'{C:chips}+#1#{} Chips'}
			},
			pz_crcr_xmult = {
				name = 'XMult',
				text = {'{X:red,C:white}X#1#{} Mult'}
			},
			pz_crcr_cherry = {
				name = 'Cherry',
				text = {
					'2X: {C:mult}#1#{}, 3X: {X:mult,C:white}X#2#{}'
				}
			},
			pz_crcr_grape = {
				name = 'Grape',
				text = {
					'2X: {C:mult}#1#{}, 3X: {X:mult,C:white}X#2#{}'
				}
			},
			pz_crcr_bell = {
				name = 'Bell',
				text = {
					'2X: {C:mult}#1#{}, 3X: {X:mult,C:white}X#2#{}'
				}
			},
			pz_crcr_banana = {
				name = 'Banana',
				text = {
					'2X: {C:mult}#1#{}, 3X: {X:mult,C:white}X#2#{}'
				}
			},
			pz_crcr_orange = {
				name = 'Orange',
				text = {
					'2X: {C:mult}#1#{}, 3X: {X:mult,C:white}X#2#{}'
				}
			},
			pz_crcr_seven = {
				name = '7',
				text = {
					'2X: {C:mult}#1#{}, 3X: {X:mult,C:white}X#2#{}'
				}
			},
			pz_crcr_yes = {
				name = 'Yes',
				text = {'Success!'}
			},
			pz_crcr_no = {
				name = 'No',
				text = {'Failure!'}
			},
			pz_crcr_red = {
				name = 'Red',
				text = {
					"Well, it's Red."
				}
			},
			pz_crcr_black = {
				name = 'Black',
				text = {"Well, it's Black."}
			},
			pz_crcr_green = {
				name = 'Green',
				text = {"Well, it's Green."}
			},
		}
	},
	misc = {
    	dictionary = {
            k_wheel = 'Wheel',
			k_prize = 'Prize',
			b_winning_ex = "I can't stop winning!",
        },
	},
}