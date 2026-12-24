--[[function CrissCross.create_wheel_UI()
    return {n=G.UIT.ROOT, config = {colour = G.C.DYN_UI.MAIN, emboss = 0.05, padding = 0.05, align = 'cm', r = 0.1}, nodes = {
                {n=G.UIT.R, config = {align = 'bm', padding = 0.1, colour = G.C.DYN_UI.BOSS_DARK, r = 0.1, minh = 15}, nodes = {
                    {n=G.UIT.C, config = {align = "cm", colour = G.C.BLACK, padding = 0.1, r = 0.1}, nodes = {
                        {n=G.UIT.R, config = {align = 'cm', padding = 0.1, colour = G.C.DYN_UI.BOSS_DARK, r = 0.1, minh = 2.5}, nodes = {
                            {n=G.UIT.C, config = {align = "cm", colour = G.C.CLEAR}, nodes = {
                                {n=G.UIT.O, config = {object = G.wheel_sprite}}
                            }},
                            {n=G.UIT.C, config = {align = "cm", colour = G.C.CLEAR, padding = 0.05}, nodes = {
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm'}, nodes = {
                                    {n=G.UIT.O, config={align = 'cm', object = DynaText({string = localize('k_wheel'), colours = {G.C.WHITE}, shadow = true, spacing = 2, bump = true, scale = 0.9})}}
                                }},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm', minh = 4.2}, nodes = {}},
                                {n=G.UIT.R, config = {button = 'crcr_spin_wheel', colour = G.C.GREEN, r = 0.1, padding = 0.1, align = 'cm', minw = 2.5, func = 'crcr_can_spin'}, nodes = {
                                    {n=G.UIT.C, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {
                                        {n=G.UIT.R, config = {colour=G.C.CLEAR, align = 'cm'}, nodes = {{n=G.UIT.T, config = {align = 'cm', text = localize('b_gambling_ex'), colour = G.C.UI.TEXT_LIGHT, scale = 0.5}}}},
                                    }},
                                }},
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm', minh = 0.1}, nodes = {}},
                                {n=G.UIT.R, config = {button = 'crcr_close_wheel', colour = G.C.RED, r = 0.1, padding = 0.1, align = 'cm', func = 'crcr_can_exit'}, nodes = {
                                    {n=G.UIT.T, config = {align = 'cm', text = localize('b_next_round_1'), colour = G.C.UI.TEXT_LIGHT, scale = 0.5}}
                                }},
                            }}
                        }},
                    }},
                }},
            }
        }
end]]

function CrissCross.Wheel.create_wheel_UI(sprite)
    return {n=G.UIT.ROOT, config = {colour = G.C.DYN_UI.MAIN, emboss = 0.05, padding = 0.05, align = 'cm', r = 0.1}, nodes = {
                {n=G.UIT.R, config = {align = 'bm', padding = 0.1, colour = G.C.DYN_UI.BOSS_DARK, r = 0.1, minh = 15}, nodes = {
                    {n=G.UIT.C, config = {align = "cm", colour = G.C.BLACK, padding = 0.1, r = 0.1}, nodes = {
                        {n=G.UIT.R, config = {align = 'cm', padding = 0.1, colour = G.C.DYN_UI.BOSS_DARK, r = 0.1, minh = 2.5}, nodes = {
                            {n=G.UIT.C, config = {align = "cm", colour = G.C.CLEAR}, nodes = {
                                {n=G.UIT.R, config = {colour = G.C.CLEAR, align = 'cm', minh = 0.1}, nodes = {{n=G.UIT.O, config = {object = sprite}},}}
                            }},
                        }},
                    }},
                }},
            }
        }
end