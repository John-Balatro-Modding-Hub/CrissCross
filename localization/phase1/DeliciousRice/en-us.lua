return {
	descriptions = {
	    CrissCross = {
			["dev_cheekyrotter"] = {
			    name = "cheekyrotter",
				text = {
				    {
						"my first mod will be releasing within",
						"the next {C:attention}4 years{}"
					},
				},
			},
			
			["dev_EDriGO"] = {
			    name = "EDriGO",
				text = {
				    {
						"{C:5fc137}I'm that lime man{}"
					},
				},
			}
		},
		Mechanic = {
		    mech_crcr_delrice_imbue = {
				name = "Imbue",
				text = {
				    {
    				    "Certain Jokers can {C:purple}Imbue{} playing cards,",
						"granting them special abilities which can be",
						"copied between cards"
					}
				}
			}
		},
		Joker = {
			j_crcr_delrice_qsr = {
				name = "Quicksilver Reload",
				text = {
				    {
    				    "The first time each round that one",
						"of this Joker's {C:purple}Imbued{} cards scores,",
						"it gives {B:mult,C:white}X#1#{} Mult{} and resets",
						"the Hands and Discards"
					}
				}
			},
			
			j_crcr_delrice_merc = {
				name = "Mercurial Magnum",
				text = {
					{
						
    				    "The first time each round one of this",
						"Joker's {C:purple}Imbued{} cards scores, gain",
						"+1 Hand & Discard. Until the end of the round,", 
						"all cards give bonus Chips & Mult equal to current",
						"Hands and Discards respectively when scored"
					}
				}
			}
		},
		Other = {
			crcr_delrice_imbued_sticker = {
				name = "Imbued",
				text = {
					"This playing card is imbued by",
					"#1#"
				}
			},
			crcr_delrice_can_imbue = {
				name = "Imbuing",
				text = {
					"This Joker can {C:purple}Imbue{} up",
					"to {C:attention}#1#{} playing cards"
				}
			},
			crcr_delrice_has_imbued = {
				name = "Imbued",
				text = {
					"This Joker has {C:purple}Imbued{}",
					"{C:attention}#1#{} playing cards"

				}
			},
			crcr_delrice_imbue_stackable = {
				name = "Stackable",
				text = {
					"This Joker's {C:purple}Imbue{} effect",
					"can {C:attention}stack{} multiple times"

				}
			},
			crcr_delrice_imbue_stackable_int = {
				name = "Stackable",
				text = {
					"This Joker's {C:purple}Imbue{} effect",
					"can {C:attention}stack{} up to {C:attention}#1#{} times"

				}
			},
            p_crcr_delrice_imbuing = {
                name = "Imbuing Pack",
                text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2# {C:purple}Imbuing{} Jokers to",
                    "be {C:purple}Imbued{} immediately",
                },
            }
		},
		Spectral = {
			c_crcr_delrice_boundless = {
				name = "Boundless",
				text = {
					"{C:purple}Imbue{} all cards in hand",
					"with a random {C:purple}Imbuing{} Joker",
					"{C:inactive}(Must have room)"
				}
			}
		},
		Back = {
			b_crcr_delrice_overflow = {
				name = "Overflow Deck",
				text = {
					"{C:purple}Imbued{} cards are", 
					"{C:attention}cloned{} when played and",
					"{C:red}destroyed{} when discarded"
				}
			}
		}
	},
	misc = {
    	dictionary = {
			b_delrice_imbue = "IMBUE",
			k_delrice_imbuing_pack = "Imbuing Pack",
			crcr_delrice_reload = "Reload!"
    	},
		labels = {
			crcr_delrice_imbued_sticker = "Imbued"
		}
	},
}
