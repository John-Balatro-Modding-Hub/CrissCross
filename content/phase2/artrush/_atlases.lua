SMODS.Atlas {
    key = "crcr_artrush_phase2jokers",
    path = "phase2/artrush/phase2jokers.png",
    px = 71,
    py = 95,
}

for _, sprite in ipairs({"217", "enchtable"}) do
    SMODS.Atlas {
        key = "crcr_artrush_gear_"..sprite,
        path = "phase2/artrush/gear_"..sprite..".png",
        px = 64,
        py = 64,
    }
end

SMODS.Atlas {
    key = "crcr_artrush_phase2_radium_clock",
    path = "phase2/artrush/radiumclock.png",
    px = 71,
    py = 95,
    atlas_table = "STATE_ATLAS"
}
