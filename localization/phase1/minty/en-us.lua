return {
    misc = {
        dictionary = {
            k_crcr_minty_hat_card = "Hat",
            b_crcr_minty_hat_card_cards = "Hats",
            run_select_crcr_haberdasher_starter_choice = "Select hat starter",
            run_select_crcr_haberdasher_starter_choice_random = "Random hat starter",

            k_crcr_richass_goodjob = "Good job.",
            k_inactive = "inactive", --Cannot fucking believe this is not a vanilla key.
            k_crcr_minty_extruded_el = "Extruded...",
            k_crcr_minty_gross_el = "Gross...",
            k_crcr_minty_pull = "Pull",
            k_crcr_minty_gacha_success_1 = "7 stars!",
            k_crcr_minty_gacha_success_2 = "SSSR!",
            k_crcr_minty_gacha_success_3 = "XS+++!",

            k_crcr_minty_mythic_rare = "Mythic Rare",
            k_crcr_minty_unusual = "Unusual",
            k_crcr_minty_not_unusual = "Not Unusual"
        },
        labels = {
            crcr_minty_hat_card = "Hat",
            crcr_minty_mystery_hat = "Mystery hat",
            crcr_minty_banker_hat = "Banker hat",
            crcr_minty_glass_hat = "Glass hat",
            crcr_minty_baseball_hat = "Baseball cap",
            crcr_minty_egg_hat = "Egg hat",
            crcr_minty_gacha_hat = "Gacha hat",
            crcr_minty_wizard_hat = "Wizard hat",
            crcr_minty_steampunk_hat = "Steampunk hat",
        },
        achievement_names = {
            ach_crcr_unusual = "It's unusual!",
        },
        achievement_descriptions = {
            ach_crcr_unusual = {
                "Find an unusual Joker!"
            }
        },
    },
    descriptions = {
        CrissCross = {
            dev_minty = {
                name = "mys. minty",
                text = {
                    {
                        "hey there everynyan",
                        "it's Minty again! :3"
                    },
                    {
                        "please wear these",
                        "cool hats!"
                    },
                    {
                        "i... didn't get as much done in",
                        "phase 2 as i'd like to have, oopsie",
                        "accursed fatigue and other issues..."
                    }
                }
            }
        },
        Mechanic = {
            mech_crcr_hats = {
                name = "Cool Hats!",
                text = {
                    {
                        "Find {C:ca7ca7}hats{} in shops",
                        "and stuff to put",
                        "on your cards!"
                    },
                    {
                        "They have effects",
                        "and/or make them",
                        "count as something!"
                    },
                    {
                        "NOTE TO OTHER DEVS (TBD before final release)",
                        "It is VITAL to the mechanic",
                        "that these hats are badly",
                        "drawn on purpose! Get your",
                        "least artistic coder to",
                        "freehand them on their phone",
                        "or something. I'm serious!"
                    }
                }
            }
        },
        Joker = {
            j_crcr_minty_hat_man = {
                name = "The Hat Man",
                text = {
                    "{C:attention}Mystery Hats{} are",
                    "more fortunate",
                    " ",
                    "{C:inactive,s:0.8}The walls are wrong."
                }
            },
            j_crcr_minty_richass_fucker = {
                name = "Richmond Aspen Fuchsia",
                text = {
                    "{C:money}$#1#{} at end of round",
                    "per hat type on all cards,",
                    "if you can score",
                    "the #2# of #3#", --todo color and probably rank localization
                    "{C:inactive}(Currently #5#, {C:money}$#4#{C:inactive})",
                    " ",
                    "{C:inactive,s:0.8}That's his name.",
                    "{C:inactive,s:0.8}Don't wear it out.",
                }
            },
            j_crcr_minty_chihiro = {
                name = "Four-Hat Chihiro",
                text = {
                    "This Joker can wear",
                    "{C:attention}#1#{} hats",
                    " ",
                    "{C:inactive,s:0.8}Does anyone here even know that",
                    "{C:inactive,s:0.8}this was briefly my Tumblr handle?",
                }
            },
            j_crcr_minty_cinderella = {
                name = "Cinderella",
                text = {
                    "When entering blind,",
                    "reforges 1 {C:attention}Glass Card{}",
                    "into a {C:attention}Glass Hat{}"
                }
            },
            j_crcr_minty_eggmaster = {
                name = "Horrible Eggstruder",
                text = {
                    "When entering blind,",
                    "create an {C:attention}Egg Hat{}",
                    "{C:inactive}(Must have room)",
                    " ",
                    "{C:purple}Gross:{} If the Blind saw",
                    "that, {X:purple,C:white}X#1#{} blind size",
                    "after each hand"
                }
            },
            j_crcr_minty_collector = {
                name = "The Collector",
                text = {
                    "Before scoring hand, this Joker gains",
                    "{C:chips}+#1#{} Chip per {C:chips}Common{} Joker ({C:chips}+#2#{})",
                    "{C:mult}+#3#{} Mult per {C:green}Uncommon{} Joker ({C:mult}+#4#{})",
                    "{C:white,X:mult}X#5#{} Mult per {C:mult}Rare{} Joker ({C:white,X:mult}X#6#{})",
                }
            },
            j_crcr_minty_collector_alt = {
                name = "The Collector",
                text = {
                    {
                        "Before scoring hand, this Joker gains",
                        "{C:chips}+#1#{} Chip per {C:chips}Common{} Joker ({C:chips}+#2#{})",
                        "{C:mult}+#3#{} Mult per {C:green}Uncommon{} Joker ({C:mult}+#4#{})",
                        "{C:white,X:mult}X#5#{} Mult per {C:mult}Rare{} Joker ({C:white,X:mult}X#6#{})",
                    },
                    {
                        "And at end of round,",
                        "{C:white,X:purple}X#7#{} to {C:purple}all{} stats per",
                        "{C:purple}Legendary{} Joker"
                    }
                }
            },
            j_crcr_minty_tf2 = {
                name = "Team Fortress 2",
                text = {
                    {
                        "All Jokers can wear",
                        "{C:attention}#1#{} additional hat#2#"
                    },
                    {
                        "{C:mult}+#3#{} Mult per hat",
                        "on owned Jokers"
                    }
                }
            },
        },
        Back = {
            b_crcr_minty_hat = {
                name = "Milliner's Deck",
                text = {
                    "Pick a hat Joker",
                    "to be your partner!",
                    "Start with one of",
                    "their {C:attention}hats{}, and more",
                    "are {X:ca7ca7,C:white}#1#X{} more common"
                }
            }
        },
        crcr_minty_hat_card = {
            c_crcr_minty_mystery_hat_card = {
                name = "Mystery hat!",
                text = {
                    "What will it dooooo?",
                    "{C:inactive}Mysterious things, that's what."
                }
            },
            c_crcr_minty_banker_hat_card = {
                name = "Banker hat",
                text = {
                    "{C:money}$#1#{} for each",
                    "type of hat among",
                    "all cards owned",
                    "{C:inactive}(Currently {C:money}$#2#{C:inactive})"
                }
            },
            c_crcr_minty_glass_hat_card = {
                name = "Glass hat",
                text = {
                    "{X:mult,C:white}X#1#{} Mult",
                    "{C:green}#2# in #3#{} chance to",
                    "shatter, sending glass",
                    "shards everywhere and",
                    "destroying attached card"
                }
            },
            c_crcr_minty_baseball_hat_card = {
                name = "Baseball cap",
                text = {
                    "Attached Joker counts",
                    "as {C:4BC292}Uncommon{}"
                }
            },
            c_crcr_minty_egg_hat_card = {
                name = "Egg hat",
                text = {
                    "Attached Joker gains",
                    "{C:money}$#1#{} sell value",
                    "at end of round"
                }
            },
            c_crcr_minty_gacha_hat_card = {
                name = "Gacha hat",
                text = {
                    "Once per round, {C:attention}use",
                    "attached Joker to spend",
                    "{C:money}$#1#{} of its sell value",
                    "for a {C:green}#2#%{} chance",
                    "of receiving {C:spectral}The Soul{}",
                    "{C:inactive}(Debt does have consequences...){}"
                }
            },
            c_crcr_minty_wizard_hat_card = {
                name = "Wizard hat",
                text = {
                    "Attached Joker can imbue 1",
                    "Retrigger imbued card"
                }
            },
            c_crcr_minty_steampunk_hat_card = {
                name = "Steampunk hat",
                text = {
                    "Crank adjacent Jokers once",
                    "during main scoring"
                }
            },
        },

        Other = {
            undiscovered_crcr_minty_hat_card = {
                name = "Undiscovered Hat",
                text = {
                    "Wear this hat in",
                    "an unseeded run to",
                    "learn what it does"
                }
            },
            crcr_minty_mystery_hat = {
                name = "Mystery hat",
                text = {
                    "Does hat things"
                }
            },
            crcr_minty_banker_hat = {
                name = "Banker hat",
                text = {
                    "{C:money}$#1#{} for each",
                    "type of hat among",
                    "all cards owned",
                    "{C:inactive}(Currently {C:money}$#2#{C:inactive})"
                }
            },
            crcr_minty_glass_hat = {
                name = "Glass hat",
                text = {
                    "{X:mult,C:white}X#1#{} Mult",
                    "{C:green}#2# in #3#{} chance to",
                    "shatter, sending glass",
                    "shards everywhere and",
                    "destroying attached card"
                }
            },
            crcr_minty_baseball_hat = {
                name = "Baseball cap",
                text = {
                    "Attached Joker counts",
                    "as {C:4BC292}Uncommon{}"
                }
            },
            crcr_minty_egg_hat = {
                name = "Egg hat",
                text = {
                    "Attached Joker gains",
                    "{C:money}$#1#{} sell value",
                    "at end of round"
                }
            },
            crcr_minty_gacha_hat = {
                name = "Gacha hat",
                text = {
                    "Once per round, {C:attention}use",
                    "attached Joker to spend",
                    "{C:money}$#1#{} of its sell value",
                    "for a {C:green}#2#%{} chance",
                    "of receiving {C:spectral}The Soul{}",
                    "{C:inactive}(Debt does have consequences...){}"
                }
            },
            crcr_minty_wizard_hat = {
                name = "Wizard hat",
                text = {
                    "Retrigger imbued card#1#"
                }
            },
            crcr_minty_steampunk_hat = {
                name = "Steampunk hat",
                text = {
                    "Crank adjacent Jokers once",
                    "during main scoring",
                    "{V:1}#1#{}  {V:2}#2#{}" --todo, do this correctly with the bubble things
                }
            },
        }
    },
}