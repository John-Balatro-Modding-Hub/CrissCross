local chunks = CrissCross.chunks

SMODS.Atlas {
    key = "chunks_alt_blinds_2",
    path = "phase2/chunks/alt_blinds.png",
    frames = 21,
    atlas_table = 'ANIMATION_ATLAS',
    px = 34,
    py = 34,
}

SMODS.Atlas {
    key = "chunks_jokers",
    path = "phase2/chunks/jokers.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "chunks_potions",
    path = "phase2/chunks/potions.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "chunks_wrenches",
    path = "phase2/chunks/wrenches.png",
    px = 71,
    py = 95,
}

assert(SMODS.load_file("content/phase2/chunks/blinds.lua"))()
assert(SMODS.load_file("content/phase2/chunks/jokers.lua"))()
assert(SMODS.load_file("content/phase2/chunks/wrenches.lua"))()
assert(SMODS.load_file("content/phase2/chunks/potions_and_statuses.lua"))()
