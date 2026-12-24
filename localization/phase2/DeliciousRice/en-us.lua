return {
    descriptions = {
        Joker = {
            j_crcr_delrice_idea1 = {
                name = "Icarus",
                text = {
                    "{C:attention}Crank{} this Joker to add 1 {C:purple}Imbue{} stack to",
					"all of this Joker's {C:purple}Imbued{} cards. They score",
					"{C:mult}+#1#{} Mult per stack but have a fixed {C:green}1 in 13{}",
					"chance per stack to be destroyed when played",
                }
            },
            j_crcr_delrice_idea2 = {
                name = "Patron's Blessing",
                text = {
                    "At the start of every round,",
                    "spin a {C:attention}Wheel{} to decide the effect",
                    "of this Joker's {C:purple}Imbued{} cards",
                    "{C:inactive}(Currently: #1#){}"
                }
            },
            j_crcr_delrice_idea3 = {
                name = "Gambit",
                text = {
                    "When one of this Joker's {C:purple}Imbued{}",
					"cards is played, spin a {C:attention}Wheel{}",
					"to decide its effect"
                }
            },
			j_crcr_delrice_idea5 = {
                name = "Illegal Move",
                text = {
					{
						"This Joker's {C:purple}Imbued{} cards score",
						"{C:mult}+#1#{} Mult per {C:purple}Imbue{} stack"
					},
                    {
						"The first hand drawn in an",
						"{C:attention}Alternate Blind{} gains a stack",
						"of this Joker's {C:purple}Imbue{} ability"
					}
                },
            },
            j_crcr_delrice_idea8 = {
                name = "Card Trick",
                text = {
                    {
						"This Joker's Imbued gives effects when",
						"scored based on the current blind"
                	},
					{
						"{element:1} Small Blind: {C:mult}+#1#{} Mult",
						"{element:2} Big Blind: {C:mult}+#2#{} Mult",
						"{element:3} Boss Blinds: {X:mult,C:white}X#3#{} Mult",
						"{element:4} Alternate Blinds: Earn {C:money}$#4#{}"
					}
				}
            }
        },

        crcr_Prize = {
			pz_crcr_delrice_nothing = {
				name = 'Nothing',
				text = {'No effect'}
            },
			pz_crcr_delrice_mult = {
				name = 'Mult',
				text = {'{C:mult}+#1#{} Mult'}
            },
			pz_crcr_delrice_mult2 = {
				name = 'Mult+',
				text = {'{C:mult}+#1#{} Mult'}
            },
			pz_crcr_delrice_chips = {
				name = 'Chips',
				text = {'{C:chips}+#1#{} Chips'}
            },
			pz_crcr_delrice_xmult = {
				name = 'XMult',
				text = {'{X:mult,C:white}X#1#{} Mult'}
            },
			pz_crcr_delrice_xmult2 = {
				name = 'XMult+',
				text = {'{X:mult,C:white}X#1#{} Mult'}
            },
			pz_crcr_delrice_dollars = {
				name = 'Economy',
				text = {'Earn {C:money}$#1#{}'}
            },
			pz_crcr_delrice_dollars2 = {
				name = 'Economy+',
				text = {'Earn {C:money}$#1#{}'}
            },
			pz_crcr_delrice_repetition = {
				name = 'Repetition',
				text = {'+1 {C:attention}Retrigger{}'}
            },
			pz_crcr_delrice_chips2 = {
				name = 'Chips+',
				text = {'{C:chips}+#1#{} Chips'}
            },
			pz_crcr_delrice_oneshot = {
				name = 'Oneshot',
				text = {'{X:mult,C:white}X#1#{} Mult, gets {C:attention}destroyed{}'}
            },
			pz_crcr_delrice_evil = {
				name = 'Tradeoff',
				text = {'{C:mult}+#1#{} Mult, {X:mult,C:white}X#2#{} Mult'}
            },
			pz_crcr_delrice_greedy = {
				name = 'Greedy',
				text = {'Gives {C:money}$#1#{}, {X:mult,C:white}X#2#{} Mult'}
            },
			pz_crcr_delrice_risky = {
				name = 'Risky',
				text = {
					'{X:mult,C:white}X#1#{} Mult, fixed {C:green}1 in #2#{} chance to be {C:attention}destroyed{}',
				}
            },
			pz_crcr_delrice_costly = {
				name = 'Costly',
				text = {
					'{X:mult,C:white}X#1#{} Mult, {C:red}-$#2#{}',
				}
            },
        },
		Blind = {
			bl_crcr_delrice_idea7 = {
				name = "Arcane Surge",
				text = {
					"Play your highest level hand",
					"using only {C:purple}Imbued{} cards"
				}
			},
		}
    }
}