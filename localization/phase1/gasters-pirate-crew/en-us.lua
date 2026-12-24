return {
	descriptions = {
		CrissCross = {
			dev_foo54 = {
				name = "Foo54",
				text = {"hi"}
			},
			dev_slimestuff = {
				name = "slimestuff.",
				text = {"hi"}
			},
			dev_alexi = {
				name = "Alexi",
				text = {"hi"}
			},
			dev_aikoyori = {
				name = "aikoyori",
				text = {"hi"}
			},
			dev_azazel = {
				name = "ThatAzazelFire",
				text = {"hi"}
			},
			team_gasters_pirate_crew = {
				name = "Gaster's Pirate Crew",
				text = {"hi"}
			}
		},
		Joker = {
			j_crcr_wdg_doc = {
				name = "Doc",
				text = {
					"{C:green}#1# in #2#{} chance to",
					"create a {C:tarot}Tarot{} when",
					"{C:attention}Brewing{} a {C:crcr_wdg_potion}Potion",
					"{C:inactive}(Must have room)"
				}
			},
			j_crcr_wdg_drago = {
				name = "Drago",
				text = {
					"Create a {C:crcr_wdg_placebo}Mundane Potion",
					"when {C:attention}Blind{} is selected",
					"{C:inactive}(Must have room)"
				}
			},
			j_crcr_wdg_kori = {
				name = {
					"Korihas",
					"{s:0.5}(it/they)"
				},
				text = {
					"{C:crcr_wdg_frozen}Frozen{} cards don't lose",
					"levels unless {C:attention}overleveled{}"
				}
			}
		},
		Tarot = {
			c_crcr_wdg_tarot_alchemist = {
				name = "The Alchemist",
				text = {
					"Move a {C:attention}playing card",
					"from your deck",
					"into the cauldron",
					"Can be used {C:attention}#1#{} time#2#"
				}
			}
		},
		Spectral = {
			c_crcr_wdg_proliferate = {
				name = "Proliferate",
				text = {
					"Add {C:attention}+#1#{} level to",
					"all {C:attention}Statuses{} that can",
					"be levelled up"
				},
			},
		},
		Other = {
			crcr_wdg_max_level = {
				name = "Max Level",
				text = {
					"This status can",
					"reach level {C:attention}#1#{}.",
					"It can#2# be {C:attention}overlevelled"
				}
			},
			crcr_wdg_max_level_maybe = {
				name = "Max Level",
				text = {
					"This status can",
					"reach level {C:attention}#1#{}.",
					"It can be {C:attention}overlevelled",
					"in some situations"
				}
			}
		},
		Mechanic = {
			mech_crcr_wdg_status = {
				name = "Status Effects",
				text = {
					"Mix your cards together to brew magical {C:crcr_wdg_potion}Potions{}!",
					" ",
					"Unlocks access to the {C:dark_edition}Brewery{} in the {C:attention}Shop{}.",
					"Take your cards into the {C:attention}Cauldron{}, and play a",
					"{C:attention}Minigame{} to keep the {C:crcr_wdg_potion}Potion{} stable as you mix.",
					"Use these {C:crcr_wdg_potion}Potions{} to apply various bonuses to",
					"your {C:attention}Jokers{}, {C:attention}Consumables{}, and {C:attention}Playing Cards{}."
				}
			}
		},
		Back = {
			b_crcr_wdg_green_and_inbetween = {
				name = "I'm Wing Gaster",
				text = {"the royal scientist"}
			}
		},
		crcr_wdg_Status = {
			crcr_wdg_s_undiscovered = {
				name = "Unknown Status",
				text = {
					"Find this effect",
					"in an unseeded run",
					"to learn what it does"
				}
			},
			crcr_wdg_s_broken = {
				name = "Broken Effect",
				text = {
					"This card is missing",
					"required data for",
					"status effects"
				}
			},
			crcr_wdg_s_infected = {
				name = "Infected",
				text = {
					"{X:mult,C:white}X#1#{} Mult",
					"{C:green}#2# in #3# chance{} to",
					"to {C:attention}upgrade",
				}
			},
			crcr_wdg_s_infected_third = {
				name = "Infected",
				text = {
					"{X:mult,C:white}X#1#{} Mult",
					"{C:green}#2# in #3# chance{} to",
					"{C:red}destroy{} this card",
				}
			},
			crcr_wdg_s_infected_collection = {
				name = "Infected",
				text = {
					"Gains {X:mult,C:white}X#4#{} Mult per-level",
					"{C:green}#2# in #3# chance{} to {C:attention}upgrade",
					"{C:green}Denominator{} increases with",
					"level but {C:red,E:2}self destructs",
					"when {C:attention}overlevelled",
				}
			},
			crcr_wdg_s_sticky = {
				name = "Sticky",
				text = {
					"{X:attention,C:white}X#1#{} Scoring Values",
					"Returns to hand",
					"after scoring",
				}
			},
			crcr_wdg_s_burnt = {
				name = "Burnt",
				text = {
					"{X:attention,C:white}X#1#{} Scoring Values on",
					"this Card, {C:red}self-destructs",
					"when {C:attention}overlevelled"
				}
			},
			crcr_wdg_s_burnt_collection = {
				name = "Burnt",
				text = {
					"Gains {X:attention,C:white}X#2#{} Scoring Values",
					"per-level, {C:red}self-destructs",
					"when {C:attention}overlevelled"
				}
			},
			crcr_wdg_s_frozen = {
				name = "Frozen",
				text = {
					"{X:mult,C:white}X#1#{} Mult on trigger",
					"during scoring,",
					"Gives less {X:mult,C:white}XMult{}",
					"when {C:attention}overlevelled{},",
					"{C:red}-#2#{} level per round"
				}
			},
			crcr_wdg_s_placebo = {
				name = "Placebo'ed",
				text = {
					"This card is",
					"slightly better",
					"{s:0.6,C:inactive}At least thats",
					"{s:0.6,C:inactive}what the packaging says..."
				}
			},
			crcr_wdg_s_starry = {
				name = "Starry",
				text = {
					"{C:attention}+#1#{} #2# Level#3#"
				}
			},
			crcr_wdg_s_starry_collection = {
				name = "Starry",
				text = {
					"{C:attention}+#1#{} Hand Level",
					"per {C:crcr_wdg_starry}Status{} Level"
				}
			},
			crcr_wdg_s_prophesized = {
				name = "Prophesized",
				text = {
					"{C:attention}+#1#{} Selected Cards"
				}
			},
			crcr_wdg_s_prophesized_collection = {
				name = "Prophesized",
				text = {
					"{C:attention}+#1#{} Selected Cards",
					"per {C:crcr_wdg_prophesized}Status{} Level"
				}
			},
			crcr_wdg_s_suggestible = {
				name = "Suggestible",
				text = {
					"{C:green}#1# in #2#{} chance to copy",
					"most expensive {C:attention}Joker",
					"{element:1}",
				}
			},
			crcr_wdg_s_suggestible_collection = {
				name = "Suggestible",
				text = {
					"{C:green}#1# in #2#{} chance to copy",
					"most expensive {C:attention}Joker{},",
					"{C:green}Denominator{} decreases",
					"with level"
				}
			},
		},
		crcr_wdg_Potion = {
			c_crcr_wdg_potion_flaming = {
				name = "Flaming Potion",
				text = {
					"Apply {C:crcr_wdg_burnt}Burnt #2#{} to {C:attention}#1#",
					"selected {C:attention}Playing Cards"
				}
			},
			c_crcr_wdg_potion_glue = {
				name = "Glue Bottle",
				text = {
					"Apply {C:crcr_wdg_sticky}Sticky{} to {C:attention}#1#",
					"selected {C:attention}Playing Card"
				}
			},
			c_crcr_wdg_potion_frozen = {
				name = "Frosted Potion",
				text = {
					"Apply {C:crcr_wdg_frozen}Frozen #2#{} to {C:attention}#1#",
					"selected {C:attention}Joker"
				}
			},
			c_crcr_wdg_potion_infected = {
				name = "Miasma Vial",
				text = {
					"Apply {C:crcr_wdg_infected}Infected #2#{} to",
					"up to {C:attention}#1#{} random {C:attention}Playing Cards"
				}
			},
			c_crcr_wdg_potion_mundane = {
				name = "Mundane Potion",
				text = {
					"Apply {C:crcr_wdg_placebo}Placebo'ed{} to {C:attention}#1#",
					"selected {C:attention}Card"
				}
			},
			c_crcr_wdg_potion_celestial = {
				name = "Celestial Potion",
				text = {
					"Apply {C:crcr_wdg_starry}Starry #2#{} to {C:attention}#1#",
					"selected {C:planet}Planet"
				}
			},
			c_crcr_wdg_potion_scarlixir = {
				name = "Scarlixir",
				text = {
					"Apply {C:crcr_wdg_prophesized}Prophesized #2#{} to {C:attention}#1#",
					"selected {C:tarot}Tarot"
				}
			},
			c_crcr_wdg_potion_trancing = {
				name = "Trancing Tonic",
				text = {
					"Apply {C:crcr_wdg_suggestible}Suggestible #2#{} to {C:attention}#1#",
					"selected {C:attention}Joker"
				}
			},
		}
	},
	misc = {
		dictionary = {
			b_crcr_wdg_potion_cards = "Potions",
			k_crcr_wdg_potion = "Potion",
			b_crcr_wdg_statuses = "Statuses",
			ml_crcr_wdg_status_explanation = {
				"Cards may have any amount of statuses,",
				"but some statuses may be exclusive",
				"to certain cards"
			},
			b_crcr_wdg_brewery = "The Brewery",
			b_crcr_wdg_ingredients = "Ingredients",
			b_crcr_wdg_brew = "Brew!",
			b_crcr_wdg_upgrade = "Upgrade",
			b_crcr_wdg_add = "Add",
			k_crcr_wdg_max_cap = "Max Capacity: ",

			k_plus_potion = "+1 Potion"
		},
		label = {
			crcr_wdg_status = "Status",
		},
		tutorial = {
			crcr_wdg_brewing_1 = {
				"Welcome to the {C:dark_edition}Brewery!",
				"Here you can make all kinds of potions."
			},
			crcr_wdg_brewing_2 = {
				"Let's start by mixing a",
				"{C:common}Common{}, {C:uncommon}Uncommon{},",
				"and {C:rare}Rare{} Joker together."
			},
			crcr_wdg_brewing_2a = {
				"Try clicking on the highlighted card!"
			},
			crcr_wdg_brewing_2_joker_display = {
				"Next, right click the card to disable joker display."
			},
			crcr_wdg_brewing_2b = {
				"Finally, click on the {C:attention}Add{} button"
			},
			crcr_wdg_brewing_2c = {
				"Now do the same for this card ..."
			},
			crcr_wdg_brewing_2d = {
				"... and this card!"
			},
			crcr_wdg_brewing_3 = {
				"Be careful when adding ingredients.",
				"Once you put them in, you can't take them back out!"
			},
			crcr_wdg_brewing_4a = {
				"The {C:attention}first 2{} ingredients will determine",
				"the kind of potion you get.",
				"Change the order if you want to."
			},
			crcr_wdg_brewing_4b = {
				"The rest of the ingredients,",
				"along with any status effects,",
				"will make your potion stronger."
			},
			crcr_wdg_brewing_5a = {
				"The potions each combination make",
				"will change across runs.",
				"Make sure to experiment!"
			},
			crcr_wdg_brewing_5b = {
				"Putting in only {C:attention}1{} ingredient",
				"will always make a {C:attention}Mundane{} potion though."
			},
			crcr_wdg_brewing_5b_no_room = {
				"Brewing will require an empty consumable slot,",
				"so make sure you have space."
			},
			crcr_wdg_brewing_6 = {
				"Click the {C:attention}Brew{} button to start."
			},
			crcr_wdg_brewing_7 = {
				"This is the {C:attention}Brewing Station{}.",
				"Here you'll be mixing your ingredients",
				"into a potion."
			},
			crcr_wdg_brewing_8 = {
				"This bar keeps track of how stable your brew is.",
				"The arrow will move around randomly as you brew your potion."
			},
			crcr_wdg_brewing_12 = {
				"If you let the arrow touch the {C:red}red{} zones,",
				"your potion will collapse into a {C:attention}Mundane{} potion."
			},
			crcr_wdg_brewing_9 = {
				"The white bar is your progress in brewing the potion",
				"It will steadily go up as you work."
			},
			crcr_wdg_brewing_10a = {
				"This is your {C:attention}Spoon{}.",
				"Spinning it around the cauldron will move the arrow around."
			},
			crcr_wdg_brewing_10b = {
				"Spinning {C:attention}clockwise{} will move the arrow right,",
				"while {C:attention}counter-clockwise{} will move it left."
			},
			crcr_wdg_brewing_11 = {
				"Keeping the arrow in this {C:green}Green{} zone",
				"will make the progress bar go up faster."
			},
			crcr_wdg_brewing_13 = {
				"Let's try brewing a potion now.",
				"Every time you start this game, you'll get a 2 second delay",
				"to get adjusted before the arrow starts to move."
			},
			crcr_wdg_brewing_14 = {
				"Look at that, your first potion."
			},
			crcr_wdg_brewing_15 = {
				"Have fun making more!"
			},
		}
	}
}