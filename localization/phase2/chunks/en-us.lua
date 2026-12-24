return {
    descriptions = {
        Joker = {
            j_crcr_chunks_broken_remote_alt = {
                name = {
                    "Broken Remote",
                    "{C:inactive,s:0.5}It's broken",
                },
                text = {
                    "{C:attention}Cranks{} adjacent Jokers",
                    "when {C:attention}Boss Blind{} triggers",
                    "or {C:attention}Alternate Blind{} scores",
                    "{s:0.8,V:1}#2#{s:0.8} excluded"
                }
            },
            j_crcr_chunks_broken_remote = {
                name = {
                    "Broken Remote",
                    "{C:inactive,s:0.5}It's broken",
                },
                text = {
                    "{C:attention}Cranks{} adjacent Jokers",
                    "when {C:attention}Boss Blind{} triggers",
                }
            },
        },
        Blind = {
            bl_crcr_chunks_alt_machine = {
                name = "The Machine",
                text = {
                    "Crank {C:attention}#1#{} times"
                }
            },
            bl_crcr_chunks_alt_reaction = {
                name = "The Reaction",
                text = {
                    "Change the level of a",
                    "{C:red}Status{} {C:attention}#1#{} times"
                }
            },
            bl_crcr_chunks_alt_vaccine = {
                name = "The Vaccine",
                text = {
                    "Trigger {C:attention}#1#{} effects",
                    "from {V:1}#2#{} Jokers"
                }
            },
            bl_crcr_chunks_alt_superstition = {
                name = "The Superstition",
                text = {
                    "Play scoring {V:1}#2#{} cards",
                    "from {C:attention}#1#{} different Jokers"
                }
            },
        },
        Wrench = {
            c_crcr_chunks_combat_wrench = {
                name = "Combat Wrench",
                text = {
                    {
                        "{C:attention}Crank{} a random",
                        "Joker {C:attention}#1#{} times"
                    },
                    {
                        "While inside a {C:attention}Boss Blind{},",
                        "{X:default,C:white} X#2# {} Blind requirements"
                    },
                    {
                        "While inside an {C:attention}Alternate Blind{},",
                        "{C:purple}+#3#{} Score"
                    }
                }
            },
        },
        crcr_wdg_Status = {
            crcr_wdg_s_chunks_obfuscated = {
                name = "Obfuscated",
                text = {
                    --[[
                    {
                        "At Level {C:attention}#3#{},",
                        "this card has no {C:attention}rank"
                    },
                    {
                        "At Level {C:attention}#4#{},",
                        "this card has no {C:attention}suit",
                        "and always scores"
                    },
                    {
                        "At Level {C:attention}#5#{},",
                        "{X:purple,C:white} X#1# {} Score on {C:attention}Boss Blinds",
                        "or {C:purple}+#2#{} Score on {C:attention}Alternate Blinds{},",
                        "then removes {C:crcr_wdg_chunks_obfuscated}#6#"
                    },
                    ]]
                    "At Level {C:attention}#3#{},",
                    "this card has no {C:attention}rank",
                    "At Level {C:attention}#4#{},",
                    "this card has no {C:attention}suit",
                    "and always scores",
                    "At Level {C:attention}#5#{},",
                    "{X:purple,C:white} X#1# {} Score on {C:attention}Boss Blinds",
                    "or {C:purple}+#2#{} Score on {C:attention}Alternate Blinds{},",
                    "then removes {C:crcr_wdg_chunks_obfuscated}#6#",
                }
            },
        },
        crcr_wdg_Potion = {
            c_crcr_wdg_potion_chunks_obfuscatory = {
                name = "Obfuscatory Flask",
                text = {
                    "Apply {C:crcr_wdg_chunks_obfuscated}Obfuscated #2#{} to",
                    "up to {C:attention}#1#{} random {C:attention}Playing Cards"
                }
            }
        }
    },
}
