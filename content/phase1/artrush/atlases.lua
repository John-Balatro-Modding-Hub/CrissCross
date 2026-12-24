SMODS.Atlas {
    key = "crcr_artrush_phase1",
    path = "phase1/artrush/sprites.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "crcr_artrush_credits",
    path = "phase1/artrush/crcrcredits.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "crcr_artrush_gear",
    path = "phase1/artrush/gear.png",
    px = 64,
    py = 64,
}

for _, sprite in ipairs({"ballista", "damoclism", "waterwheel", "windmill"}) do
    SMODS.Atlas {
        key = "crcr_artrush_gear_"..sprite,
        path = "phase1/artrush/gear_"..sprite..".png",
        px = 64,
        py = 64,
    }
end

for _, sprite in ipairs({"enchtable"}) do
    SMODS.Atlas {
        key = "crcr_artrush_gear_"..sprite,
        path = "phase2/artrush/gear_"..sprite..".png",
        px = 64,
        py = 64,
    }
end

SMODS.Atlas {
    key = "crcr_artrush_phase1_lever",
    path = "phase1/artrush/lever.png",
    px = 71,
    py = 95,
    atlas_table = "STATE_ATLAS"
}

SMODS.Atlas {
    key = "crcr_artrush_wrenches",
    path = "phase1/artrush/wrenches.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "crcr_artrush_phase2jokers",
    path = "phase2/artrush/phase2jokers.png",
    px = 71,
    py = 95,
}
