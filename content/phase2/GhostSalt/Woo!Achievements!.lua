SMODS.Achievement {
    key = "deadace",
    bypass_all_unlocked = true,
    unlock_condition = function (self, args)
        if args and args.type == "crcr_deadace" then
            return true
        end
    end
}

SMODS.Achievement {
    key = "snakecharmer",
    bypass_all_unlocked = true,
    unlock_condition = function (self, args)
        if args and args.type == "crcr_snakecharmed" then
            return true
        end
    end
}