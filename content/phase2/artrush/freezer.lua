-- removed because this does .   nothing    ever,

--[[SMODS.Joker {
    key = "artrush_freezer",

    atlas = "crcr_artrush_phase2jokers",
    pos = { x = 1, y = 0 },
    rarity = 2,
    cost = 5,

    eternal_compat = true,
    blueprint_compat = false,
    perishable_compat = true,

    mechanics = { "cache", "wdg_status" },
    attributes = {},
    crcr_credits = {
        code = "notmario",
        art = "pangaea47",
        team = "Artrush",
    }
}

local wdg_add_status_ref = CrissCross.WingGaster.add_status
function CrissCross.WingGaster.add_status(args)
    if not (next(SMODS.find_card("j_crcr_artrush_freezer")) and args.card and args.card.area and args.card.area == G.crcr_cache) then
        return wdg_add_status_ref(args)
    else
        return false
    end
end

local wdg_remove_status_ref = CrissCross.WingGaster.remove_status
function CrissCross.WingGaster.remove_status(args)
    if not (next(SMODS.find_card("j_crcr_artrush_freezer")) and args.card and args.card.area and args.card.area == G.crcr_cache) then
        return wdg_remove_status_ref(args)
    else
        return false
    end
end
]]