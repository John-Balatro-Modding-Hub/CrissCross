SMODS.Atlas {
    key = "twheel_prizes",
    path = "phase2/artrush/twheel_prizes.png",
    px = 30,
    py = 30,
}

SMODS.Attribute {
    key = "pz_twheel"
}

CrissCross.Prize {
    key = "artrush_twheel_nothing",
    atlas = "twheel_prizes",
    pos = { x = 0, y = 0 },
    attributes = { "pz_twheel" }
}

CrissCross.Prize {
    key = "artrush_twheel_money",
    atlas = "twheel_prizes",
    pos = { x = 1, y = 0 },
    attributes = { "pz_twheel" },
}
CrissCross.Prize {
    key = "artrush_twheel_edition",
    atlas = "twheel_prizes",
    pos = { x = 2, y = 0 },
    attributes = { "pz_twheel" }
}
