return {
    misc = {
        dictionary = {
            k_deoxidized = "Deoxidized",
            k_imbued_ex = "Imbued!",
            k_imbue_fail_ex = "Nothing to imbue!"
        },
        labels = {
            crcr_artrush_goggles = "Goggles",
        }
    },
    descriptions = {
        Joker = {
            j_crcr_artrush_enchanting_table = {
                name = "Enchanting Table",
                text = {
                    "Level up a random card's",
                    "status effects every {C:attention}#2#{}",
                    "times this is {C:attention}Cranked{}",
                    "{C:inactive}(Currently #1#/#2#)"
                }
            },
            j_crcr_artrush_freezer = {
                name = "Freezer",
                text = {
                    "{C:attention}Cached{} cards with",
                    "{C:attention}status effects{} cannot",
                    "change effect {C:attention}level{}"
                }
            },
            j_crcr_artrush_cargo_box = {
                name = "{s:0.3,C:inactive}in a{}Cargo Box{s:0.3,C:inactive}?{}",
                text = {
                    {
                        "{C:attention}Cache{} the leftmost",
                        "card held in hand when",
                        "this is {C:attention}Cranked{}",
                    },
                    {
                        "Swaps with the leftmost",
                        "card in the {C:attention}Cache{}",
                        "if it is full"
                    }
                }
            },
            j_crcr_artrush_clockwork_virus = {
                name = "Clockwork Virus",
                text = {
                    {
                        "Every {C:attention}#1#{} {C:inactive}[#2#] times this Joker",
                        "is {C:attention}Cranked{}, it {C:purple}Imbues{} a",
                        "random card held in hand"
                    },
                    {
                        "Each {C:purple}Imbued{} card {C:attention}Cranks{} a random",
                        "{C:attention}Contraption{} Joker when scored",
                        "{C:inactive}(Except Clockwork Viruses){}"
                    },
                    {
                        "The {C:attention}third{} time an {C:attention}Imbued card",
                        "does this, it is {C:red}destroyed{}"
                    }
                }
            },
            j_crcr_artrush_trainwheel = {
                name = "Train Wheel of Fortune",
                text = {
                    "When this is {C:attention}Cranked{},",
                    "spin a {C:gold}Wheel{} with {C:attention}6{} {C:red}0s{},",
                    "{C:attention}3{} {C:money}2s{} and {C:attention}1{} {C:dark_edition}Edition{}"
                }
            },
            j_crcr_artrush_radium_clock = {
                name = "Radium Clock",
                text = {
                    {
                        "Inject {C:inject_gradient}(2*X*Y*pi/180+1)%{} of {C:inject_blue}Chips{} to {C:inject_orange}Mult{}",
                        "{C:inactive}(X = #1#, Y = #2#, {C:inject_gradient}#3#%{C:inactive})"
                    },
                    {
                        "Increase {C:inject_gradient}X{} by {C:attention}60{} when",
                        "this is {C:attention}Cranked{}",
                        "Resets and increases {C:inject_gradient}Y{} by {C:attention}1{}",
                        "when {C:inject_gradient}X{} reaches {C:attention}360{}"
                    }
                }
            },
            j_crcr_artrush_broken_padlock = {
                name = "Broken Padlock",
                text = {
                    "{C:attention}Crank{} two random",
                    "{C:attention}Contraptions{} when a {C:attention}Blind{}",
                    "is selected if a {C:attention}Key{}",
                    "was used up"
                }
            },
            j_crcr_artrush_sewing_machine = {
                name = "Sewing Machine",
                text = {
                    "Apply an {C:attention}Enhancement{},",
                    "{C:dark_edition}Edition{}, and {C:attention}Seal{} to a",
                    "{C:attention}Cached{} card every {C:attention}#2#{}",
                    "times this is {C:attention}Cranked{}",
                    "{C:inactive}(Currently #1#/#2#)"
                }
            },
        },
        crcr_minty_hat_card = {
            c_crcr_artrush_goggles_card = {
                name = "Goggles",
                text = {
                    "{C:attention}Crank{} a random {C:attention}Joker{}",
                    "at end of round"
                }
            },
        },
        crcr_Prize = {
            pz_crcr_artrush_twheel_nothing = {
                name = "0",
                text = { "{C:inactive}No effect{}" }
            },
            pz_crcr_artrush_twheel_money = {
                name = "2",
                text = { "Earn {C:money}$2{}" }
            },
            pz_crcr_artrush_twheel_edition = {
                name = "Edition",
                text = {
                    "Upgrades the edition of a",
                    "random {C:attention}Joker{}, in this pattern:",
                    "None -> {C:dark_edition}Foil{} -> {C:dark_edition}Holographic{}",
                    "-> {C:dark_edition}Polychrome{} -> {C:dark_edition}Negative{}"
                }
            },
        },

        crcr_Die = {
            die_crcr_artrush_die_of_the_beast = {
                name = "Die of the Beast",
                text = {
                    "{C:attention,X:black,E:1,s:2}LET'S  GO  GAMBLING!!",
                }
            },
            die_crcr_artrush_copper_die = {
                name = "Copper Die",
                text = {
                    {
                        "This Die's {C:green,E:2}oxidization{}",
                        "{C:green,E:2}level{} may change, and its",
                        "faces reference that value"
                    },
                    {
                        "{C:green,E:2}Oxidizes{} when rolled,",
                        "{C:attention,E:2}deoxidizes{} after",
                        "hand is played"
                    }
                }
            }
        },

        Other = {
            crcr_artrush_goggles = {
                name = "Goggles",
                text = {
                    "{C:attention}Crank{} a random {C:attention}Joker{}",
                    "at end of round"
                }
            },

            die_face_crcr_artrush_cherries = {
                name = "Cherries",
                text = {
                    "When rolled, levels up a",
                    "random {C:attention}Joker{}'s statuses",
                }
            },
            die_face_crcr_artrush_lemons = {
                name = "Lemons",
                text = {
                    "When rolled, levels up a",
                    "random {C:attention}Joker{}'s statuses",
                }
            },
            die_face_crcr_artrush_bells = {
                name = "Bells",
                text = {
                    "When rolled, {C:attention}Crank{} two",
                    "random {C:attention}Contraptions",
                }
            },
            die_face_crcr_artrush_clovers = {
                name = "Clovers",
                text = {
                    "When rolled, {C:attention}Crank{} two",
                    "random {C:attention}Contraptions",
                }
            },
            die_face_crcr_artrush_diamonds = {
                name = "Diamonds",
                text = {
                    "When rolled, {C:planet}level up{}",
                    "three random {C:attention}poker hands{}",
                }
            },
            die_face_crcr_artrush_treasure = {
                name = "Treasure",
                text = {
                    "When rolled, {C:planet}level up{}",
                    "three random {C:attention}poker hands{}",
                }
            },
            die_face_crcr_artrush_lucky_seven = {
                name = "Lucky 7",
                text = {
                    "When rolled, each {C:attention}Cached",
                    "card gains {C:money}$#1#{} when scored",
                }
            },
            die_face_crcr_artrush_devils_six = {
                name = "Devil's Six",
                text = {
                    "{X:money,C:white}X$0{} at end of shop"
                }
            },
            die_face_crcr_artrush_angels_nine = {
                name = "Angels's Nine",
                text = {
                    "{X:money,C:white}X$1.5{} at end of shop"
                }
            },
            die_face_crcr_artrush_eye = {
                name = "Eye",
                text = {
                    "Eye"
                }
            },

            die_face_crcr_artrush_0_stroke = {
                name = "Ø",
                text = {
                    "When rolled, this",
                    "Die {C:green,E:2}oxidizes{} to",
                    "its {C:attention}maximum{} level"
                }
            },
            die_face_crcr_artrush_divide = {
                name = "/",
                text = {
                    "When rerolling the {C:money}shop{},",
                    "{C:green}#1#{} in {C:green}#2#{} chance to add",
                    "a random {C:attention}Wrench{} to it",
                    "{C:inactive,S:0.9}(Denominator equals{}",
                    "{C:inactive,S:0.9}oxidization level){}"
                }
            },
            die_face_crcr_artrush_times = {
                name = "*",
                text = {
                    "{C:white,X:mult}X#1#{} Mult",
                    "{C:inactive,S:0.9}(XMult equals",
                    "{C:inactive,S:0.9}oxidization level){}"
                }
            },
            die_face_crcr_artrush_plus_1 = {
                name = "+",
                text = {
                    "Retriggers all played",
                    "or held {V:1}#1#{},",
                    "{s:0.9}suit changes at end of round{}",
                    "{C:inactive}(Number of suits{}",
                    "{C:inactive}equals oxidization level){}"
                }
            },
            die_face_crcr_artrush_plus_2 = {
                name = "+",
                text = {
                    "Retriggers all played or",
                    "held {V:1}#1#{} and {V:2}#2#{},",
                    "{s:0.9}suits change at end of round{}",
                    "{C:inactive}(Number of suits{}",
                    "{C:inactive}equals oxidization level){}"
                }
            },
            die_face_crcr_artrush_plus_3 = {
                name = "+",
                text = {
                    "Retriggers all played or",
                    "held {V:1}#1#{}, {V:2}#2#{} and {V:3}#3#{},",
                    "{s:0.9}suits change at end of round{}",
                    "{C:inactive}(Number of suits{}",
                    "{C:inactive}equals oxidization level){}"
                }
            },
            die_face_crcr_artrush_plus_4 = {
                name = "+",
                text = {
                    "Retriggers all played or held",
                    "{V:1}#1#{}, {V:2}#2#{}, {V:3}#3#{} and {V:4}#4#{},",
                    "{s:0.9}suits change at end of round{}",
                    "{C:inactive}(Number of suits{}",
                    "{C:inactive}equals oxidization level){}"
                }
            },
            die_face_crcr_artrush_minus = {
                name = "-",
                text = {
                    "Held {C:attention}Contraption Jokers{}",
                    "and {C:attention}Wrenches{} each earn",
                    "{C:money}$#2#{} at the end of round",
                    "{C:inactive}(Money equals{}",
                    "{C:inactive}#1# - oxidization level){}"
                }
            },
            die_face_crcr_artrush_hash = {
                name = "#1#",
                text = {
                    "When rolled, this Die",
                    "{C:attention,E:2}deoxidizes{} to its",
                    "{C:attention}minimum{} level and",
                    "creates a random {C:attention}Tag{}"
                }
            },
        }
    },
}
