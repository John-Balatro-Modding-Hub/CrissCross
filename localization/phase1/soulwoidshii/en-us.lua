return {
	descriptions = {
	    CrissCross = {
			["dev_Soulware"] = {
			    name = "Soulware",
				text = {
					"Ugh! Pure {C:soulware_green}soulware{} slop!"
				},
			},
			["dev_Marshii"] = {
			    name = "Marshii",
				text = {
					"How {C:atypical_cyan}atypical{} of me!"
				},
			},
			["team_Soulwoidshii"] = {
			    name = "{C:soulware_green}Soulwoid{C:marshii_lilac}shii",
				text = {
					"Where... Where am I? Hello...? Anyone...? Is... is anybody out there...? Someone!? Anyone!? Can anyone hear me!? ... It's dark. It's so dark here. Someone, anyone, if you can hear me... Say something... please...",
					"No one can hear me, can they...? ... I guess not. To be honest, I'm not even sure if I can hear myself. It's so quiet here... and yet, sometimes, I swear I hear something... Something like... scratching?",
					"What is this place, anyway...? How did I get here? ... as if I haven't asked that question a billion times already. I... I always did have that nightmare. Walking into the darkness, With the light shining from the doorway... Then the door slams behind me. And everything goes black. ... is this that nightmare? ... or was everything else a dream?",
					"I'm starting to lose track of the time. Has it been days? Hours? If someone told me it's been years, I might believe them... Before, the sun came up, And so many wonderful things happened that made time meaningful. Things like breakfast, or late night TV... In this place, I don't eat or drink anymore. I can't tell if I'm awake or dreaming. I can't even tell if I'm dead or alive. It's just nothing but pitch black silence. ... except for the noise. The scratching noise I sometimes hear... This sounds crazy, but even though no one can hear me, When I hear that noise, I feel like someone's listening. Anyone, if you're there... thank you.",
					"I do have one thing, though. And that's memories. Memories of my life... Maybe that's all I am at this point. A collection of memory... ... Then all I can do is... not forget, right? Don't forget. I just have to keep telling myself that...",
				},
			},
		},
		Mechanic = {
		    mech_crcr_atypical_operation = {
				name = "Atypical Operations",
				text = {
				    {
    				    "Get {C:dark_edition}Operations{} that aren't",
						"just {C:mult}+ x ^{}!"
					},
				}
			}
		},
		Joker = {
			j_crcr_goldenratio = {
				name = "Golden Ratio",
				text = {
				    "{X:mult,C:white}=Chips÷#1#{} Mult",
					"(Currently {X:mult,C:white}=#2#{} Mult)"
				}
			},
			j_crcr_numerical_alert = {
				name = "Numerical Alert",
				text = {
				    "Convert {C:chips}Chips{} to {C:chips}Base #1#",
				}
			},
			j_crcr_swagman = {
				name = "Swagman",
				text = {
				    "{X:mult,C:white}X#1#+(#2#÷Money){} Mult",
					"(Currently {X:mult,C:white}X#3#{} Mult)"
				}
			},
			j_crcr_onion = {
				name = "Onion",
				text = {
				    "{B:1,C:white}X#1#+(#2#÷#3# Root of Money){} Chips",
					"(Currently {X:chips,C:white}X#5#{} Chips)",
					"{C:attention}-#4#{} Root per round"
				}
			},
			j_crcr_waveform = {
				name = "Waveform",
				text = {
				    "{B:1,C:white}X#1#(#3#)+#2#{} #4#",
					"This Joker changes {C:attention}waveform",
					"and {C:mult}Score{} {C:chips}Parameters{} every round"
				}
			},
			j_crcr_euclid = {
				name = "Euclid",
				text = {
				    "Convert {C:mult}Mult{} to Base {element:1}{}",
				}
			},
			j_crcr_wunker = {
				name = "Wunker",
				text = {
				    "{C:mult}+SumOfAllVisibleDigits(Mult){} Mult",
					"{C:inactive}(ex: 1.4 -> 5, 1.8e308 -> 20)"
				}
			},
			j_crcr_loggeir = {
                name = {
                -- this is a song name, probably shouldn't be localized idk :worm:
                    'LOGGEIR',
                    '{s:0.75}By 123connorpoop',
                },
				text = {
				    {"If on a {C:attention}Non-Boss Blind",
					"{X:mult,C:white}÷#1#{} Mult and {C:attention}store lost mult",},
					{"If on a {C:attention}Boss Blind",
					"{C:mult}+StoredMult{} Mult and",
					"{C:attention}reset{} stored mult",
					"{C:inactive}(Currently +#2# Mult)"}
				}
			},
			j_crcr_bambi_nostalgic = {
                name = {
                -- this is a song name, probably shouldn't be localized idk :worm:
                    'BAMBI (Nostalgic Version)',
                    '{s:0.75}By Stomach Book Archives!',
                },
				text = {
				    {"If on a {C:attention}Non-Boss Blind",
					"{C:mult}-{element:1}{} Mult and {C:attention}store{} Lost Mult",},
					{"If on a {C:attention}Boss Blind",
					"{C:mult}+StoredMult{} Mult and",
					"{C:attention}reset{} Stored Mult",
					"{C:inactive}(Currently +#3# Mult)"}
				}
			},
			j_crcr_nonagon = {
				name = "Nonagon",
				text = {
					"{C:mult}=#1#^ceil(log#1#(Mult)){} Mult",
					"{C:chips}=#1#^ceil(log#1#(Chips)){} Chips",
				}
			},
			j_crcr_modulo = {
				name = "Modulo",
				text = {
				    {"If {C:mult}Mult%#1# == #2#{}",
					"{X:mult,C:white}X#1#{} Mult",},
				    {"If {C:chips}Chips%#1# == #2#{}",
					"{X:chips,C:white}X#1#{} Chips",},
				}
			},
			j_crcr_noyouarentgettingaofficalnamehaha = {
				-- all of these have a prefix meaning "Several" or "Few", notably excluding "Poly-"
				name = "{element:3}gon",
				text = {
					-- can someone make this look better like misprint's glitch text or smth
					"{C:mult}={element:2}{C:mult}^ceil(log{element:2}{C:mult}(Mult)){} Mult",
					"{C:chips}={element:1}{C:chips}^ceil(log{element:1}{C:chips}(Chips)){} Chips",
				}
			},
		},
		Back = {
		    b_crcr_odd = {
				name = "Atypical Deck",
				text = {
					"Create #1# {C:attention}Joker{} that uses",
					"{C:attention}Atypical Operations",
					"at start of the run",
				}
			}
		},
		misc = {
			dictionary = {
				k_downgrade_ex = "Downgrade!",
			},
		},
	},
}
