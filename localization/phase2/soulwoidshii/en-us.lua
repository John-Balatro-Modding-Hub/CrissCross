-- note to translators: Mad Hat is taken from the name "Mad Hatter", who is a character in Alice in Wonderland 
return {
	descriptions = {
		crcr_Die = {
			die_crcr_packaging = {
				name = {
					"3 in 1 Dice Set",
					"For Kids Adult With",
					"Plus Minus Mult Chips",
					"Division Rollable Math",
					"Atypical Operations"
				},
				text = {
					{
						"Gain 3 {C:attention}Dice{} that make",
						"up a effect, each reroll",
						"after each played hand"
					},
					{
						"Get a random score operator",
						"score param effect for joy!",
						"Or horror"
					}
				}
			},
			die_crcr_operator = {
				name = "Operator Die",
				text = {
					"Rolls {C:attention}+{}, {C:attention}-{}, {C:attention}X{}, or {C:attention}÷{}"
				}
			},
			die_crcr_operand = {
				name = "Typical D10",
				text = {
					"Nothing {C:attention}atypical{} here!"
				}
			},
			die_crcr_parameter = {
				name = "Score Parameter Coin",
				text = {
					"{C:attention}Chips{} XOR {C:attention}Mult"
				}
			},
		},
		Joker = {
			j_crcr_fefeta = {
				name = "Fefeta",
				text = {
					"If played card's",
					"rank % 3 = 0",
					"Deject {C:deject_gradient}#1#%{} of",
					"{C:deject_blue}Mult{} into {C:deject_orange}Chips",
					"{C:inactive}(3, 6, 9, Q)",
				}
			},
			j_crcr_hatchipper = {
				name = "Hat Chipper",
				text = {
					{
						"This Joker {C:attention}destroys{}",
						"hats given to it",
					},
					{
						"{X:mult,C:white}X#1#+log#2#(DestroyedHats+1){} Mult",
						"{C:inactive}(Currently {X:mult,C:white}X#3#{C:inactive} Mult)"
					}
				}
			},
			j_crcr_lockeddoors = {
				name = "Locked Doors",
				text = {
					"{X:chips,C:white}X#1#+log#2#(OwnedKeys+1){} Chips",
					"{C:inactive}(Currently {X:chips,C:white}X#3#{C:inactive} Chips)"
				}
			},
			j_crcr_baseconverger = {
				name = "Base Converger",
				text = {
					{
						"Converts Chips and Mult",
						"to {C:chips}Base{C:mult} #1#"
					},
					{
						"when this is {C:attention}Cranked",
						"Decrease Base by {C:attention}#2#",
					}
				}
			},
			j_crcr_sassacre = {
				name = "WD Sassacre",
				text = {
					"Inject {C:inject_gradient}X%{} of {C:inject_blue}Chips{} to {C:inject_orange}Mult{}",
					"{C:attention}X{} being the largest number of all",
					"of your {C:attention}Jokers'{} values below {C:attention}#1#",
					"{C:inactive}(Currently injecting {C:inject_gradient}#2#%{C:inactive})"
				}
			},
			j_crcr_scratch = {
				name = "Doc Scratch",
				text = {
					"Inject {C:inject_gradient}#1#%{} of {C:inject_blue}Mult{} to {C:inject_orange}Chips{}",
					"{C:attention}without{} reducing Mult"
				}
			},
		},
        crcr_minty_hat_card = {
            c_crcr_mad_hat_card = {
                name = "Mad Hat",
                text = {
                    "Scored {C:attention}2s{} convert",
                    "Chips to {C:chips}Base #1#",
					"{C:inactive}(Only attachable to Jokers)"
                }
            },
		},
		Other = {
            crcr_mad_hat = {
                name = "Mad Hat",
                text = {
                    "Scored {C:attention}2s{} convert",
                    "Chips to {C:chips}Base #1#",
                }
            },
			-- the below have #1# in place of their number so it was easier to copy and paste them
			die_face_crcr_operand_1 = {
				name = "Typical #1#",
				text = {
					"#1#",
				}
			},
			die_face_crcr_operand_2 = {
				name = "Typical #1#",
				text = {
					"#1#",
				}
			},
			die_face_crcr_operand_3 = {
				name = "Typical #1#",
				text = {
					"#1#",
				}
			},
			die_face_crcr_operand_4 = {
				name = "Typical #1#",
				text = {
					"#1#",
				}
			},
			die_face_crcr_operand_5 = {
				name = "Typical #1#",
				text = {
					"#1#",
				}
			},
			die_face_crcr_operand_6 = {
				name = "Typical #1#",
				text = {
					"#1#",
				}
			},
			die_face_crcr_operand_7 = {
				name = "Typical #1#",
				text = {
					"#1#",
				}
			},
			die_face_crcr_operand_8 = {
				name = "Typical #1#",
				text = {
					"#1#",
				}
			},
			die_face_crcr_operand_9 = {
				name = "Typical #1#",
				text = {
					"#1#",
				}
			},
			die_face_crcr_operand_star = {
				name = "Star",
				text = {
					{
						"This {C:attention}Face{}'s effect",
						"depends on the operator"
					},
					{
						"If {C:attention}+{}, #1#",
						"If {C:attention}-{}, #2#",
						"If {C:attention}X{}, #3#",
						"If {C:attention}÷{}, #4#"
					},
				}
			},
			die_face_crcr_operator_add = {
				name = "+",
				text = {
					"+",
				}
			},
			die_face_crcr_operator_subtract = {
				name = "-",
				text = {
					"-",
				}
			},
			die_face_crcr_operator_multiply = {
				name = "X",
				text = {
					"X",
				}
			},
			die_face_crcr_operator_divide = {
				name = "÷",
				text = {
					"÷",
				}
			},
			die_face_crcr_chips = {
				name = "Chips",
				text = {
					"Chips",
				}
			},
			die_face_crcr_mult = {
				name = "Mult",
				text = {
					"Mult",
				}
			},
		},

	},
	misc = {
		labels = {
			crcr_minty_mad_hat = "Mad Hat",
		},
	},
}
