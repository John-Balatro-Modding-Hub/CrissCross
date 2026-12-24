return {
    descriptions = {
        Joker = {
            j_crcr_arta_printing = {
                name = "Printing Press",
                text = {
                    "When this is {C:attention}Cranked{},",
                    "create and add a {C:attention}#1#",
                    "of {C:attention}#2#{} to {C:crcr_cache}Cache",
                    "{s:0.8}Card changes every round",
                    "{C:inactive}(Must have room)"
                }
            },
            j_crcr_arta_transfusion = {
                name = "Transfusion",
                text = {
                    "Inject {C:inject_gradient}#1#%{} of {C:inject_blue}Mult{} to {C:inject_orange}Chips{},",
                    "then give a random card in",
                    "{C:crcr_cache}Cache{} a random {C:attention}enhancement",
                    "at end of scoring"
                }
            }
        },
        crcr_minty_hat_card = {
            c_crcr_arta_collector_card = {
                name = "Collector's hat",
                text = {
                    "{X:chips,C:white}X#1#{} Chips",
                    "Attached Joker is",
                    "{C:red}destroyed{} if {C:crcr_cache}Cache",
                    "is empty"
                }
            }
        },
        Other = {
            crcr_arta_collector = {
                name = "Collector's hat",
                text = {
                    "{X:chips,C:white}X#1#{} Chips",
                    "Attached Joker is",
                    "{C:red}destroyed{} if {C:crcr_cache}Cache",
                    "is empty"
                }
            },
            die_face_crcr_arta_jack = {
                name = "Jack",
                text = {
                    "Cards in {C:crcr_cache}Cache",
                    "permanently gain {C:chips}+#1#",
                    "Chips during scoring"
                }
            },
            die_face_crcr_arta_queen = {
                name = "Queen",
                text = {
                    "Cards in {C:crcr_cache}Cache",
                    "give {C:mult}+#1#{} Mult"
                }
            },
            die_face_crcr_arta_king = {
                name = "King",
                text = {
                    "Cards become {C:attention}Kings",
                    "when {C:crcr_cache}Cached"
                }
            }
        },
        crcr_Die = {
            die_crcr_arta_notadie = {
                name = "Strangely Card-Like Die",
                text = {
                    "Often rolls {C:attention}1{},",
                    "but also has {C:attention}Jack{},",
                    "{C:attention}Queen{}, and {C:attention}King{}"
                }
            }
        },
        crcr_wdg_Status = {
            crcr_wdg_s_arta_intangible = {
                name = "Intangible",
                text = {
                    "{C:white,X:blind}X#1#{} Blind size when in {C:crcr_cache}Cache{}",
                    "Loses {C:white,X:blind}X#2#{} Blind size",
                    "and has a {C:green}#3# in #4#{} chance to",
                    "{C:red}disappear{} when {C:attention}leveled"
                }
            }
        },
        crcr_wdg_Potion = {
            c_crcr_wdg_potion_arta_sparkling = {
                name = "Sparkling Water",
                text = {
                    "Apply {C:crcr_cache}Intangible{} to {C:attention}#1#",
                    "selected {C:attention}Playing Card"
                }
            }
        }
    }
}