local ret = {
    descriptions = {
        Back = {
        },
        Blind = {},
        Edition = {
        },
        Enhanced = {},
        Joker = {
            j_crcr_keys_key_copier = {
                name = "Key Copier",
                text = {
                    "When this Joker is {C:attention}cranked{},",
                    "copy a random owned {C:attention}Key{}",
                }
            },
			j_crcr_keys_numeric_core = {
				name = "Numeric Core",
				text = {
					"{V:3}+${}Max({V:1}NumericCore{}(Concat({V:2}KeysUsed{},{V:1}SumOfRanks{},",
                    "{V:3}Money{},{V:4}TimesHandPlayed{}))){} each ante",
                    "{s:0.67,C:inactive}(Currently {s:0.67,V:1}#1#{s:0.67,C:inactive})"
				}
			},
            j_crcr_keys_key_roulette = {
                name = "Roulette Wheel",
                text = {
                    "When this Joker is {C:attention}cranked{},",
                    "Spin a {C:gold,E:1}Wheel{} with {C:hearts}Reds{} and {C:spades}Blacks{},",
                    "if the color corresponds with the ",
                    "selected card {C:attention}double{} your money,", 
                    "otherwise set money to {C:money}$0",
                }
            },
            j_crcr_smashbrosrevealorsomethingidk = {
                name = {
                    "{C:dark_edition}CrissCross{}'d Joker",
                    "{C:inactive,s0.85}comes with a side of applesauce"
                },
                text = {
                    {
                        "When this Joker is {C:attention}cranked{}, spin a {C:gold,E:1}Wheel{} of numbers from 1 -> {C:attention}(x = #1#){}+1,",
                        "then set {C:purple}Imbue{} limit to ({C:attention}y = #2#{} x 7)/(Result of {C:gold,E:1}Wheel{}) {C:inactive}Capped to #3#{}",
                        "{C:inactive, s:0.85}Minimum: #6#, Average: #5#, Maximum: #4#"
                    },
                    {
                        "x = Number of hats applied to currently owned Jokers,",
                        "y = Highest number in current dice roll"
                    },
                    {
                        "If first hand of {C:attention}alternate blind{} contains",
                        "an {C:purple}Imbued{} card with a {C:crcr_wdg_potion}status{},",
                        "{C:inject_gradient}Inject{} 100% of blind requirements into {C:crcr_cache}cache slots{},",
                        "and {C:red}ban the vanilla shop for one round.{}"
                    }
                }
            }
        },
        crcr_Prize = {
            pz_crcr_key_red = {
				name = 'Red',
				text = {
					"{C:hearts}Hearts{} and {C:diamonds}Diamonds{}"
				}
			},
			pz_crcr_key_black = {
				name = 'Black',
				text = {
                    "{C:spades}Spades{} and {clubs}Clubs{}"
                }
			},
            pz_crcr_number = {
                text = {"#1#"}
            }
        },
        Other = {
            crcr_inc_dosage = {
                name = "Increased Dosage",
                text = {
                    "This Joker injects",
                    "#1#% more",
                },
            },
            crcr_max_dosage = {
                name = "Maximized Dosage",
                text = {
                    "This Joker injects",
                    "#1#% more",
                },
            },
            crcr_keys_windup_hat = {
                name = "Wind-Up Hat",
                text = {
                    "When a {C:attention}Key{} is consumed",
                    "retrigger all played cards",
                    "in the next {C:attention}#2#{} hands",
                    "{C:inactive,s:0.67}(Currently {C:attention,s:0.67}#1#{C:inactive,s:0.67} #3# left)"
                }
            },
            crcr_keys_numeric_core = {
                name = "- STEPS TO FIND A NUMERIC CORE -",
                text = {
                    -- {
                    "Take any number with four or more digits. Without",
                    "changing the sequence, split that number into four",
                    "smaller numbers. {C:inactive,s:0.7}(ex. #1# becomes#2#)",
                    -- },{
                    "Next, assign each a different elementary arithmetic",
                    "operation, resulting in a valid mathematical equation",
                    "that produces the smallest whole number possible. The",
                    "first number should always be assigned + to begin with",
                    "a positive number. {C:inactive,s:0.7}(ex. #3#)",
                    -- },{
                    "If the result is a number with more than three",
                    "digits, repeat the above process. The final number",
                    "you obtain that is less than four digits is considered",
                    "the " .. '"' .. "numeric core" .. '" ' .. "of the larger number. {C:inactive,s:0.7}(ex. #4#)"
                    -- }
                }
            }
        },
        Planet = {},
        Spectral = {
        },
        Stake = {},
        Tag = {},
        Tarot = {},
        crcr_keys_consumables = {
        },
        Voucher = {
            v_crcr_keys_discount_code = {
                name = "Discount Code",
                text = {
                    "When spending money in custom shops",
                    "instead spend {X:money,C:white}Floor(OriginalMoneyLost^(2/3))"
                }
            },
            v_crcr_keys_employee_discount_code = {
                name = "Employee Discount Code",
                text = {
                    "The exponent in Discount Code",
                    "becomes {X:money,C:white}^(1/2)"
                }
            },
        },
        Mechanic = {
        },
        CrissCross = {
            ["dev_The Proto System"] = {
                name = {
                    "{C:crcr_proot}The Proto System",
                },
                text = {
                    {
                        "{C:crcr_proot}The Proto System",
                        "{C:inactive,s:0.85}Plural, it/she"
                    },
                    {
                        "We& made the CrissCross'd Joker!",
                        "{s:0.85}also you can click the card to check",
                        "{s:0.85}out our kofi, it'd mean a lot."
                    },
                },
            },
            ["dev_Incognito"] = {
                name = "Incognito",
                text = {
                    {
                        "{s:10}Meow :3"
                    },
                },
            },
        },
        CrissCross_Keys = {
            crisscrosskey_crcr_hospital = {
                name = "Medical Key"
            },
            crisscrosskey_crcr_keys_dice_key = {
                name = "Dice Key"
            },
            crisscrosskey_crcr_workshop = {
                name = "Mechanical Key"
            }
        },
        CrissCross_Gateways = {
            crisscrossgateway_crcr_workshop = {
                name = "Workshop",
            },
            crisscrossgateway_crcr_hospital = {
                name = "Hospital"
            }
        },
        crcr_minty_hat_card = {
            c_crcr_keys_windup_hat_card = {
                name = "Wind-Up Hat",
                text = {
                    "When a {C:attention}Key{} is consumed",
                    "retrigger all played cards in",
                    "the next {C:attention}#2#{} hands",
                    "{C:inactive,s:0.67}(Currently {C:attention,s:0.67}#1#{C:inactive,s:0.67} #3# left)"
                }
            }
        },
    },
    misc = {
        achievement_descriptions = {},
        achievement_names = {},
        blind_states = {},
        challenge_names = {},
        collabs = {},
        dictionary = {
            b_selshops_1 = "Return to",
            b_selshops_2 = "Gateways",
            b_next_round_whole = "Next Round",
            k_crcr_increase_dosage = "Increase Dosage",
            k_crcr_maximize_dosage = "Maximize Dosage",
            crcr_forgotten_1 = "(Well, there is a man here.)",
            crcr_forgotten_2 = "(He offered you something.)",
            crcr_forgotten_3 = "",
            crcr_forgotten_4 = "(You received an Egg.)",
            crcr_forgotten_5 = "",
            crcr_forgotten_6 = "(Well, there is not a man here.)",
            crcr_forgotten_yes = "Yes",
            crcr_forgotten_no = "No",
            crcr_forgotten_exit = "Exit",
            k_crcr_buy_and_use_all = "Buy and Use All",
            k_crcr_reroll_wrenches = "Reroll Wrenches",
            k_crcr_crank_all = "Crank All",
            crcr_workshop_flavor = "Construct your run!",
            crcr_gateway_astral_plane = "Ghostify your run!",
            crcr_gateway_booster_depot = "Pack your run!",
            crcr_gateway_hyperspace = "Level up your run!",
            crcr_gateway_tarot_reading = "Read your run!",
            crcr_gateway_voucher_trade_in = "Certify your run!",
            crcr_gateway_hospital = "Inject your run!",
            crcr_gateway_forgotten = "Well, there was a run here...",
        },
        high_scores = {},
        labels = {
            crcr_inc_dosage = "Increased Dosage",
            crcr_max_dosage = "Maximized Dosage",
            crcr_keys_windup_hat = "Wind-up hat",
        },
        poker_hand_descriptions = {},
        poker_hands = {},
        quips = {},
        ranks = {},
        suits_plural = {},
        suits_singular = {},
        tutorial = {},
        v_dictionary = {},
        v_text = {}
    },
}
for i = 2, 8, 2 do
    ret.misc.achievement_descriptions["ach_crcr_completewithoutissue_"..i] = "COMPLETE WITHOUT ISSUE."
    ret.misc.achievement_names["ach_crcr_completewithoutissue_"..i] = "ANTE "..i.." END"
end
return ret
