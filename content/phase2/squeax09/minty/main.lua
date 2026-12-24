-- 2

-- hat time

SMODS.Atlas {
    key = "sqx_hats",
    path = "phase2/squeax09/minty/sqx_hats.png",
    px = 71,
    py = 95,
}

CrissCross.Developers.minty.Hat{
    key = "sqx_jotaro_hat",
    atlas = "sqx_hats",
    pos = { x = 0, y = 0 },
    mechanics = {"hats", "inject"},
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    config = {
        extra = {
            inject_perc = .17,
            repetitions = 1
        }
    },
    loc_vars = function(self, info_queue, hat)
        local table = {
            "Who's Joe?",
            "So it's the same kind of hat as Jolly Joker...",
            "Good grief."
        }
        local ret = pseudorandom_element(table, pseudoseed("good grief"))
        return {
            vars = {
                ret, (self.config.extra.inject_perc * 100), self.config.extra.repetitions
            }
        }
    end,
    calculate = function (self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return {
                crcr_sqx_inject = self.config.extra.inject_perc,
                from = {"mult", mult},
                to = {"hand_chips", hand_chips},
            }
        end
        if context.repetition and context.cardarea == G.play then
            return {
                repetitions = self.config.extra.repetitions
            }
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "sqx_jotaro_hat_card",
    atlas = "sqx_hats",
    pos = { x = 0, y = 0 },
    mechanics = {"hats", "inject"},
    compat_areas = {"hand", "jokers"},
    compat_types = {
        Default = true,
        Enhanced = true,
    },
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    config = {
        extra = {
            inject_perc = .17,
            repetitions = 1
        }
    },
    loc_vars = function(self, info_queue, hat)
        local table = {
            "Who's Joe?",
            "So it's the same kind of hat as Jolly Joker...",
            "Good grief."
        }
        local ret = pseudorandom_element(table, pseudoseed("good grief"))
        return {
            vars = {
                ret, (self.config.extra.inject_perc * 100), self.config.extra.repetitions
            }
        }
    end,
}

CrissCross.Developers.minty.Hat{
    key = "sqx_ralsei_hat",
    atlas = "sqx_hats",
    pos = { x = 1, y = 0 },
    mechanics = {"hats", "inject"},
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    config = {
        extra = {
            inject_perc = .04,
            dollars = 1
        }
    },
    loc_vars = function(self, info_queue, hat)
        local table = {
            "Hey guys, I think I found a glue!",
            "The Prince no longer needs this.",
            "Don't poke your eye out.",
            "SWOONED first.",
        }
        local ret = pseudorandom_element(table, pseudoseed("prophetic"))
        return {
            vars = {
                ret, (self.config.extra.inject_perc * 100), self.config.extra.dollars
            }
        }
    end,
    calculate = function (self, card, context)
        if context.after then 
            return {
                dollars = self.config.extra.dollars
            }
        end
        if context.setting_blind then
            return {
                crcr_sqx_inject = self.config.extra.inject_perc,
                from = {'dollars', G.GAME.dollars},
                to = {'hands', G.GAME.current_round.hands_left},
            }
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "sqx_ralsei_hat_card",
    atlas = "sqx_hats",
    pos = { x = 1, y = 0 },
    mechanics = {"hats", "inject"},
    compat_areas = {"hand", "jokers"},
    compat_types = {
        Joker = true,
    },
    crcr_credits = {
        art = "squeax09",
        code = "squeax09",
    },
    config = {
        extra = {
            inject_perc = .04,
            dollars = 1
        }
    },
    loc_vars = function(self, info_queue, hat)
        local table = {
            "Hey guys, I think I found a glue!",
            "The Prince no longer needs this.",
            "Don't poke your eye out.",
            "SWOONED first.",
        }
        local ret = pseudorandom_element(table, pseudoseed("prophetic"))
        return {
            vars = {
                ret, (self.config.extra.inject_perc * 100), self.config.extra.dollars
            }
        }
    end,
}