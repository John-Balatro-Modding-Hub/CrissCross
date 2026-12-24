return {
	misc = {
		labels = {
            crcr_sqx_jotaro_hat = "Joe's Hat",
			crcr_sqx_ralsei_hat = "Brim of Darkness",
        },
		dictionary = {
			ph_keys_shop_crisscrossshop_crcr_sqx_exhibition_night = "What interesting pieces!",
		}
	},
	descriptions = {
		Joker = {
			-- Imbue
			j_crcr_sqx_hardlight = {
				name = "Hard Light Bridge",
				text = {
				    {
    				    "Cards {C:purple}Imbued{} by this Joker",
						"inject {C:inject_gradient}%{} of {C:inject_blue}Score{} to {C:inject_orange}Chips{}",
						"equal to {X:attention,C:white}X#1#{} their {C:attention}rank{}"
					}
				}
			},
			-- Wheel
			j_crcr_sqx_wheel_misfortune = {
				name = "Wheel Unfortunate",
				text = {
					{
						"Spins a {C:gold}Wheel{} with {C:red}negative{} effects",
						"when a hand is played",
					},
					{
						"{C:attention}+3{} hand size", -- immutable
						"{C:attention}+1{} consumable slot"
					}
				}
			},
			-- Atypical Operations
			j_crcr_sqx_neurotoxin = {
				name = "Neurotoxin Emmitter",
				text = {
					"Inject {C:inject_gradient}#1#%{} of {C:inject_blue}Chips{} to {C:inject_orange}Mult{}",
					"{C:inactive}(% = (Current Time (24hr) -> Base 4) / 5000){}"
				}
			},
			j_crcr_sqx_16bits_seq = {
				name = "Bit Isolation",
				text = {
					"Inject {C:inject_gradient}#1#%{} of base {C:inject_blue}Chips{} to {C:inject_orange}itself{}",
					"{C:inactive}(% = 100 + (Cards held in hand -> Base 16)){}"
				}
			},
			-- Potions + Keys/Gateways
		    j_crcr_sqx_radio = {
				name = "Transmission Received",
				text = {
					"Creates a {C:attention}3{} {C:dark_edition}Negative{}",
					"{C:crcr_wdg_placebo}Mundane Potions{} and {C:red}destroy{} this",
					"card when entering",
					"a specific {C:attention}Gateway{}",
					"{C:inactive}(Currently {C:attention}#1#{C:inactive}){}"
				}
			},
		},
		Blind = {
		},
		crcr_wdg_Status = {
			crcr_wdg_s_sqx_accel = {
				name = "Accelerated",
				text = {
					{
						"Retriggers all played",
						"and scored cards",
						"{C:attention}#1#{} additional time",
						"per {C:inject_orange}Status{} Level"
					},
					{
						"{C:red}-#2#{} level per round"
					}
				}
			},
			crcr_wdg_s_sqx_bouncy = {
				name = "Bouncy",
				text = {
					"Inject {C:inject_gradient}#1#%{} of {C:inject_blue}Blind Size{} to {C:inject_orange}Score{}",
					"when a {C:attention}playing card{} is scored",
					"{C:inactive}({C:inject_gradient}+#2#%{}{C:inactive} per {C:inject_blue}Status{C:inactive} Level)"
				}
			},
			crcr_wdg_s_sqx_inverted = {
				name = "Inverted",
				text = {
					"Swaps {C:red}Mult{} and {C:blue}Chips{}",
					"when triggered during scoring"
				}
			},
			--[[
			crcr_wdg_s_sqx_stasis = {
				name = "Stasis",
				text = {
					"Inject "
				}
			},
			crcr_wdg_s_sqx_mirrored = {
				name = "Mirrored",
				text = {
					"Inject "
				}
			},]]
		},
		crcr_wdg_Potion = {
			c_crcr_wdg_potion_sqx_propulsion = {
				name = "Propulsion Gel",
				text = {
					"Apply {C:inject_orange}Accelerated #2#{} to {C:attention}#1#",
					"selected {C:attention}Joker"
				}
			},
			c_crcr_wdg_potion_sqx_repulsion = {
				name = "Repulsion Gel",
				text = {
					"Apply {C:inject_blue}Bouncy #2#{} to {C:attention}#1#",
					"selected {C:attention}Joker"
				}
			},
			c_crcr_wdg_potion_sqx_conversion = {
				name = "Conversion Gel",
				text = {
					"Apply {C:9f9f9f}Inverted{} to {C:attention}#1#",
					"selected {C:attention}Joker"
				}
			},
			--[[
			c_crcr_wdg_potion_sqx_adhesion = {
				name = "Adhesion Gel",
				text = {
					"Apply {C:inject_orange}Statis #2#{} to {C:attention}#1#",
					"selected {C:attention}Joker"
				}
			},
			c_crcr_wdg_potion_sqx_reflection = {
				name = "Reflection Gel",
				text = {
					"Apply {C:inject_orange}Mirrored #2#{} to {C:attention}#1#",
					"selected {C:attention}Joker"
				}
			},]]
		},
		crcr_Prize = {
			pz_crcr_sqx_dp_cat = {
				name = "Own a Cat",
				text = {
					"Meow."
				}
			},
			pz_crcr_sqx_dp_wisconsin = {
				name = { "Fly to Wisconsin", "for No Reason" },
				text = {
					"Inject {C:inject_gradient}#1#%{} of {C:inject_blue}Money{} to {C:inject_orange}Discards{}"
				}
			},
			pz_crcr_sqx_dp_mascot = {
				name = "Run a Mile as a Mascot",
				text = {
					"{X:blind,C:white}X#1#{} Blind Size if played hand",
					"does not contain a {C:attention}Straight{}",
				}
			},
			pz_crcr_sqx_dp_sand_bed = { -- the pharaoh's curse
				name = "Sleep in a Bed of Sand",
				text = {
					"Turn all cards held in hand",
					"into {C:purple}Stone Cards{}"
				}
			},
			pz_crcr_sqx_dp_tow_yourself = {
				name = "Tow Your Own Car",
				text = {
					"{C:red}-$#1#{} per {C:attention}Joker{} owned",
					"{C:inactive}(Currently {C:red}-$#2#{C:inactive}){}"
				}
			},
			pz_crcr_sqx_dp_open_mic = {
				name = "Open Mic Comedy",
				text = {
					"Inject {C:inject_gradient}#1#%{} of {C:inject_blue}Hands{} to {C:inject_orange}Blind Size{}",
					"{C:inactive}(Always leaves 1 hand remaining)"
				}
			},
			pz_crcr_sqx_dp_car_wash = {
				name = "One Man Car Wash",
				text = {
					"Inject {C:inject_gradient}#1#%{} of {C:inject_blue}Discards{} to {C:inject_orange}Chips{}",
				}
			},
		},
		crcr_keys_consumables = {
            c_crcr_keys_key_consumable_generic_alt = {
                name = "#1#",
                text = {
                    "Grants you {C:crcr_keys_consumables}#1#{},",
                    "letting you enter {C:attention}#2#"
                }
            }
        },
		CrissCross_Keys = {
			crisscrosskey_crcr_sqx_exhibition_night = {
				name = "Spookey",
			},
		},
		CrissCross_Gateways = {
            crisscrossgateway_crcr_sqx_exhibition_night = {
                name = "The Exhibition",
				text = {
					"Select Jokers,",
					"many of which",
					"are {C:4f5da1}Perishable{}!",
					"{C:inactive}(Injects {C:inject_gradient}100%{C:inactive} of",
					"{C:inject_blue}Hands and Discards{}",
					"{C:inactive}to {C:inject_orange}Selectable Cards{C:inactive}){}"
				}
            },
		},
		crcr_Die = {
			die_crcr_sqx_aperture = {
				name = { "Relativistic", "Permutation Cube" },
				text = {
					"Contains {C:attention}6{} extremely",
					"scientific symbols",
				}
			},
			die_crcr_sqx_comp_cube = {
				name = "Weighted Companion Cube",
				text = {
					"The Enrichment Center reminds you that",
					"the Weighted Companion Cube will never",
					"threaten to stab you and,",
					"in fact, cannot speak."
				}
			}
		},
		crcr_minty_hat_card = {
            c_crcr_sqx_jotaro_hat_card = {
                name = {
					"Joe's Hat",
					"{C:d9d9d9,s:0.6}#1#{}"
				},
                text = {
					{
						"Attached playing card",
						"gains the following:"
					},
					{
						"Injects {C:inject_gradient}#2#%{}",
						"of {C:inject_blue}Mult{} to {C:inject_orange}Chips{}",
					},
					{
						"Retriggers {C:attention}#3#{} additional time"
					}
                }
            },
			c_crcr_sqx_ralsei_hat_card = {
                name = {
					"Brim of Darkness",
					"{C:d9d9d9,s:0.6}#1#{}"
				},
                text = {
					{
						"Attached Joker",
						"gains the following:"
					},
					{
						"Earn {C:money}$#3#{} after a",
						"hand is played"
					},
					{
						"Injects {C:inject_gradient}#2#%{}",
						"of {C:inject_blue}Money{} to {C:inject_orange}Hands{}",
						"at the start of round",
					},
                }
            },
        },
		Other = {
			-- Hats
			crcr_sqx_jotaro_hat = {
                name = {
					"Joe's Hat",
				},
				text = {
					"Injects {C:inject_gradient}#2#%{}",
					"of {C:inject_blue}Mult{} to {C:inject_orange}Chips{};",
					"Retriggers {C:attention}#3#{}",
					"additional time"
                }
            },
			crcr_sqx_ralsei_hat = {
                name = {
					"Brim of Darkness",
				},
                text = {
					"Earn {C:money}$#3#{} after a",
					"hand is played;",
					"Injects {C:inject_gradient}#2#%{}",
					"of {C:inject_blue}Money{} to {C:inject_orange}Hands{}",
					"at the start of round",
                }
            },
			-- Dice
			die_face_crcr_ap_cake = {
				name = "Cake",
				text = {
					"Owned {C:attention}Food Jokers{} Inject",
					"{C:inject_gradient}#1#%{} of {C:inject_blue}Chips{} to {C:inject_orange}Mult{}",
				}
			},
			die_face_crcr_ap_turret = {
				name = "Turret Warning",
				text = {
					"Held {C:attention}face{} cards",
					"give {X:red,C:white}X#1#{} Mult"
				}
			},
			die_face_crcr_ap_goo = {
				name = "Deadly Goo",
				text = {
					"Inject {C:inject_gradient}#1#%{} of {C:inject_blue}Discards{}",
					"to {C:inject_orange}Hands{} after playing {C:attention}1{} Hand"
				}
			},
			die_face_crcr_ap_faith = {
				name = "Faith Plate Indicator",
				text = {
					"{C:attention}Skipped{} Blinds give",
					"{C:attention}#1#{} more random tags"
				}
			},
			die_face_crcr_ap_shock = {
				name = "Shock Camp Warning",
				text = {
					"Inject {C:inject_gradient}#1#%{} of",
					"{C:inject_blue}Mult{} to {C:inject_orange}Money{}"
				}
			},
			die_face_crcr_ap_cube = {
				name = "Preservation of Mass",
				text = {
					{
						"Creates a {C:attention}Companion Cube{}",
						"when rolled, if one isn't",
						"owned already",
						"{C:inactive}(Does not require room){}"
					},
					{
						"If one is owned, gives an",
						"owned {C:attention}Consumable{} {C:dark_edition}Foil{},",
						"{C:dark_edition}Holographic{}, or {C:dark_edition}Polychrome{}"
					}
				}
			},
			die_face_crcr_companion = {
				name = "Weighted Companion Cube",
				text = {
					{
						"{X:blind,C:white}X#1#{} Blind Size",
						"Destroyed after {C:attention}#2#{} Ante(s)"
					},
					{
						"If destroyed this way,",
						"permanently {C:attention}increase{} slots",
						"in the {C:attention}Dice Shop{} by {C:attention}1{}"
					}
				}
			},
		}
	},
}
