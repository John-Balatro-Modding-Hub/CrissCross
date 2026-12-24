return {
	descriptions = {
	    CrissCross = {
			team_Artrush = {
			    name = "Artrush",
			},
			dev_notmario = {
			    name = "notmario",
				text = {
         			"Thank you to all who participated",
         			"It went better than I could've expected",
         			"Sorry I dont have more to write"
				},
			},
			dev_pangaea47 = {
			    name = "pangaea47",
				text = {
                    {
			    	    "yo gurt, call me {s:1.7,E:1,C:attention}Argel.",
                        "{C:inactive}thats the name i wanna go by btw{}",
                    },
                    {
                        "chances are im probably the only one who wrote for their credits",
                        "here, so i want to say my thanks to both my teammates for this event",
                        "{s:0.7,C:inactive}im also gonna take a break from spriting after this event lol{}"
			    	},
                }
			},
			dev_Lusha = {
			    name = "Lusha",
				text = {
    				"queergirlbunnydollthing",
                    "i love my frens and i like to think i'm cool, hugs to everyone",
                    "play my mod lushedup whenever it comes out",
                    "check out my stuff here if you want (click!)",
                    "{C:spectral}https://lushabun.carrd.co/",
				},
			}
		},
		Mechanic = {
		    mech_crcr_contraptions = {
				name = "Contraptions",
				text = {
    				"Crank {C:attention}Contraption Jokers{}",
                    "with {C:attention}Wrenches{} to trigger",
                    "extra effects"
				}
			}
		},
		Joker = {
		    j_crcr_artrush_lever = {
                name = "Lever",
                text = {
                    "Gains {C:mult}#2#{} Mult",
                    "when this is {C:attention}Cranked",
                    "{C:inactive}(Currently {C:mult}#1#{} {C:inactive}Mult)"
                }
            },
            j_crcr_artrush_large_cogwheel = {
                name = "Large Cogwheel",
                text = {
                    {
                        "{C:attention}#1#{} hand size"
                    },
                    {
                        "When this is {C:attention}Cranked{},",
                        "crank the {C:attention}Joker{} to",
                        "the right {C:attention}two{} times"
                    }
                }
            },
            j_crcr_artrush_windmill = {
                name = "Windmill",
                text = {
                    {
                        "When {C:attention}Blind{} is selected",
                        "or when this is {C:attention}Cranked{},",
                        "crank the {C:attention}Joker{} to the right",
                    },
                    {
                        "When this is {C:attention}Cranked{}",
                        "in a {C:attention}Blind{}, gives {C:red}#1#{} discard",
                        "and puts the top {C:attention}#2#{}",
                        "cards of your deck",
                        "into the discard pile",
                    }
                }
            },
            j_crcr_artrush_hand_crank = {
                name = "Hand Crank",
                text = {
                    {
                        "{C:chips}#1#{} Chips"
                    },
                    {
                        "If {C:attention}discard{} has only {C:attention}1{} card,",
                        "crank a random {C:attention}Contraption{}",
                    }
                }
            },
            j_crcr_artrush_water_wheel = {
                name = "Water Wheel",
                text = {
                    {
                        "When {C:attention}Blind{} is selected",
                        "or when this is {C:attention}Cranked{},",
                        "crank the {C:attention}Joker{} to the right",
                    },
                    {
                        "When this is {C:attention}Cranked{}, every",
                        "{C:attention}played card{} counts in scoring",
                        "until end of round",
                        "{C:inactive}(Currently #1#)"
                    }
                }
            },
            j_crcr_artrush_time_sieve = {
                name = "Time Sieve",
                text = {
                    "{C:attention}#1#{} Ante every {C:attention}#3#{} times",
                    "this is {C:attention}Cranked{}, then",
                    "increases requirement by {C:attention}#4#{}",
                    "{C:inactive}(Currently #2#/#3#)"
                }
            },
            j_crcr_artrush_horse_plinko_tycoon = {
                name = "Horse Plinko Tycoon",
                text = {
                    {
                        "{C:green}#4# in #5#{} chance to earn {C:gold}$#1#{} at",
                        "end of round, triggers {C:attention}#2#{} times",
                    },
                    {
                        "Increases trigger count by {C:attention}#3#{}",
                        "when this is {C:attention}Cranked{}"
                    }
                }
            },
            j_crcr_artrush_bunny_beacon = {
                name = "Bunny Beacon",
                text = {
                    "When this is {C:attention}Cranked{},",
                    "gives {C:gold}#1#{} selection limit and",
                    "{C:blue}#3#{} hand until end of Ante",
                    "{C:inactive}(Currently {C:gold}#2#{C:inactive} CSL and {C:blue}#4#{C:inactive} hands)",
                    "{C:inactive}(Can't put hands below 1)"
                }
            },
            j_crcr_artrush_ballista = {
                name = "Ballista",
                text = {
                    "When this is {C:attention}Cranked{}",
                    "in a {C:attention}Blind{}, gives",
                    "{X:purple,C:white}X#1#{} Blind Size"
                }
            },
            j_crcr_artrush_blow_a_fuse = {
                name = "BLOW A FUSE",
                text = {
                    "When this is {C:attention}Cranked{},",
                    "{C:planet}level up{} a random {C:attention}hand{}"
                }
            },
            j_crcr_artrush_damoclism = {
                name = "DAMOCLISM",
                text = {
                    {
                        "When this is {C:attention}Cranked{}, convert",
                        "the rightmost non-{C:attention}King{} card",
                        "held in hand to a {C:attention}King{}"
                    },
                    {
                        "{C:red}Destroy{} scored {C:attention}Kings{}",
                        "after scoring"
                    },
                }
            },
		},
		Wrench = {
		    c_crcr_artrush_wrench = {
				name = "Wrench",
				text = {
				    {
				        "{C:attention}Crank{} a selected Joker"
					},
					{
					    "This is three times",
						"more common"
					}
				}
			},
			c_crcr_artrush_lucky_wrench = {
               	name = "Lucky Wrench",
               	text = {
                    "{C:green}#2# in #3#{} chance to {C:attention}Crank{}",
           	        "a selected Joker {C:attention}#1#{} times",
                    "{C:green}#4# in #5#{} chance to {C:attention}Crank{}",
           	        "each owned Joker",
               	}
            },
            c_crcr_artrush_golden_wrench = {
               	name = "Golden Wrench",
               	text = {
                    "Spend {C:gold}$#1#{} to {C:attention}Crank{} a random",
                    "crankable {C:attention}Joker{} {C:attention}#2#{} times"
               	}
            },
            c_crcr_artrush_ceremonial_wrench = {
               	name = "Ceremonial Wrench",
               	text = {
                    "{C:red}Destroy{} a selected Joker",
                    "{C:attention}Crank{} all other Jokers",
               	}
            },
            c_crcr_artrush_monkey_wrench = {
               	name = "Monkey Wrench",
               	text = {
                    "{C:attention}Crank{} a selected",
                    "Joker {C:attention}#1#{} times",
                    "{C:attention}#2#{} hand size until",
                    "{C:attention}Boss Blind{} is defeated"
               	}
            },
            c_crcr_artrush_scarab_wrench = {
               	name = "Scarab Wrench",
               	text = {
                    {
                        "{C:attention}Crank{} a selected",
                        "Joker {C:attention}#1#{} times",
                        "{C:attention}#3#{} consumable slot until",
                        "{C:attention}Boss Blind{} is defeated"
                    },
                    {
                        "Increase {C:attention}Cranks{} by one",
                        "when you use a {C:spectral}Spectral{} card",
                        "while this is held {C:inactive}(max #2#)"
                    },
                    {
                        "{C:inactive,s:0.7}For some reason, this one hurts to hold.{}"
                    }
               	}
            },
		},
	},
	misc = {
    	dictionary = {
            k_wrench = "Wrench",
            b_wrench_cards = "Wrenches",

            k_active = "active",
            k_inactive = "inactive",
            k_mill_ex = "Mill!",
        },
	},
}
