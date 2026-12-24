SMODS.Atlas{
    key = "keys_credits_2",
    path = "phase2/The-Keychains/credits.png",
    px = 71,
    py = 95
}

SMODS.Gradient{
    key = "proot",
    colours =  {
        HEX("F59BAD"),HEX("F8EADC"),HEX("FFD995"),HEX("D66B1C"),HEX("F8EADC")
    },
    cycle = 5
}

CrissCross.Developer {
    name = "The Proto System",
    colour = SMODS.Gradients["crcr_proot"],
    atlas = "crcr_keys_credits_2",
    pos = { x = 0, y = 0 },
    team = "The Keychains",
    calculate = function (self, context)
        if context.setting_blind and G.GAME.crcr_shop_ban then
            G.GAME.crcr_shop_ban = false
        end
    end,
    click = function(self)
        love.system.openURL("https://ko-fi.com/foxgirlproto/")
    end
}

CrissCross.Developer {
    name = "Incognito",
    colour = HEX("d0d0d0"),
    atlas = "crcr_keys_credits_2",
    pos = { x = 1, y = 0 },
    team = "The Keychains",
}