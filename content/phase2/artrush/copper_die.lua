SMODS.Atlas {
    key = "crcr_artrush_phase2_copper_die",
    path = "phase2/artrush/copper_die.png",
    px = 31,
    py = 31,
}

SMODS.Sound {
    key = "oxidize",
    path = "artrush/oxidize.ogg"
}

SMODS.Sound {
    key = "deoxidize",
    path = "artrush/deoxidize.ogg"
}

G.FUNCS.crcr_artrush_copper_die_face_get_pos = function(pip, die)
    local pos = pip and copy_table(pip.pos) or { x = 0, y = 0 }
    pos.y = die.ability.immutable.stage - 1
    return pos
end

G.FUNCS.crcr_artrush_copper_die_face_get_rate = function(pip, die)
    if pip.key == "die_face_crcr_snake_eye" then
        if not (die and die.ability and die.ability.crcr_prev_roll) then
            return 0
        elseif not (die and die.ability and die.ability.crcr_snake_eye_tainted) then
            return 1.5
        end
    end
    return 1
end

CrissCross.Dice.Die {
    key = "artrush_copper_die",
    pos = { x = 0, y = 0 },
    atlas = "crcr_artrush_phase2_copper_die",
    config = { immutable = { stage = 1 } },
    crcr_die_pips = {
        { key = "die_face_crcr_artrush_0_stroke", pos = { x = 1, y = 0 }, pos_func = "crcr_artrush_copper_die_face_get_pos", rate_func = "crcr_artrush_copper_die_face_get_rate" },
        { key = "die_face_crcr_artrush_divide",   pos = { x = 2, y = 0 }, pos_func = "crcr_artrush_copper_die_face_get_pos" },
        { key = "die_face_crcr_artrush_times",    pos = { x = 3, y = 0 }, pos_func = "crcr_artrush_copper_die_face_get_pos" },
        { key = "die_face_crcr_artrush_plus",     pos = { x = 4, y = 0 }, pos_func = "crcr_artrush_copper_die_face_get_pos" },
        { key = "die_face_crcr_artrush_minus",    pos = { x = 5, y = 0 }, pos_func = "crcr_artrush_copper_die_face_get_pos" },
        { key = "die_face_crcr_artrush_hash",     pos = { x = 6, y = 0 }, pos_func = "crcr_artrush_copper_die_face_get_pos" },
    },
    calculate = function(self, die, context)
        if context.after and die.ability.immutable.stage > 1 then
            G.E_MANAGER:add_event(Event({
                func = function()
                    die.ability.immutable.stage = die.ability.immutable.stage - 1
                    die:juice_up()
                    play_sound("crcr_deoxidize", 1, 0.3)
                    return true
                end
            }))
            return { message = localize("k_deoxidized") }
        end
    end,
    crcr_credits = {
        art = "Lusha",
        code = "notmario",
        team = "Artrush"
    },
    mechanics = { "contraptions", "dice" }
}

CrissCross.Dice.Face {
    key = "artrush_0_stroke",
    crcr_number = 0,
    apply = function(self, die, config)
        if die.ability.immutable.stage ~= 4 then
            die.ability.immutable.stage = 4
            die:juice_up()
            play_sound("crcr_oxidize", 1, 0.8)
        end
    end
}

CrissCross.Dice.Face {
    key = "artrush_divide",
    config = { extra = { num = 1 } },
    loc_vars = function(self, info_queue, face, config, die)
        local original_denom = die.ability.immutable and die.ability.immutable.stage or 1
        local num, denom = SMODS.get_probability_vars(die, config.extra.num, original_denom,
            "crcr_die_face_artrush_divide")
        return { key = key, vars = { num, denom } }
    end,
    apply = function(self, die, config)
        if die.ability.immutable.stage < 4 then
            die.ability.immutable.stage = die.ability.immutable.stage + 1
            die:juice_up()
            play_sound("crcr_oxidize", 1, 0.8)
        end
    end,
    calculate = function(self, die, config, context)
        if context.reroll_shop and SMODS.pseudorandom_probability(card, "crcr_die_face_artrush_divide", config.extra.num, die.ability.immutable and die.ability.immutable.stage or 1) then
            local wrench = SMODS.create_card { set = "Wrench", area = G.shop_jokers, silent = true, skip_materialize = true, immediate = true }
            G.shop_jokers:emplace(wrench)
            wrench.states.visible = false
            create_shop_card_ui(wrench)
            G.E_MANAGER:add_event(Event({
                func = function()
                    wrench:start_materialize()
                    return true
                end
            }))
            return { message = "+" .. localize("k_wrench"), colour = G.C.RED }
        end
    end
}

CrissCross.Dice.Face {
    key = "artrush_times",
    loc_vars = function(self, info_queue, face, config, die)
        return { vars = { die.ability.immutable and die.ability.immutable.stage or 1 } }
    end,
    apply = function(self, die, config)
        if die.ability.immutable.stage < 4 then
            die.ability.immutable.stage = die.ability.immutable.stage + 1
            die:juice_up()
            play_sound("crcr_oxidize", 1, 0.8)
        end
    end,
    calculate = function(self, die, config, context)
        if context.main_scoring then
            return { xmult = die.ability.immutable.stage }
        end
    end
}

local igo = Game.init_game_object
function Game:init_game_object()
    local ret = igo(self)
    ret.crcr_artrush_copper_suits = { "Hearts", "Clubs", "Diamonds", "Spades" }
    return ret
end

local crisscross_reset_game_globals_ref = SMODS.current_mod.reset_game_globals or function() end
function CrissCross.reset_game_globals(run_start, ...)
    local ret = crisscross_reset_game_globals_ref(run_start, ...)
    G.GAME.crcr_artrush_copper_suits = { "Hearts", "Clubs", "Diamonds", "Spades" }
    pseudoshuffle(G.GAME.crcr_artrush_copper_suits, "crcr_die_face_artrush_plus" .. G.GAME.round_resets.ante)
    return ret
end

CrissCross.Dice.Face {
    key = "artrush_plus",
    loc_vars = function(self, info_queue, face, config, die)
        local stage = die.ability.immutable and die.ability.immutable.stage or 1
        local key = self.key .. "_" .. stage

        local suits
        if not G.GAME or not G.GAME.current_round or not G.GAME.crcr_artrush_copper_suits then
            suits = { "Hearts", "Clubs", "Diamonds", "Spades" }
        else
            suits = G.GAME.crcr_artrush_copper_suits
        end

        local localised_suits = {}
        localised_suits.colours = {}
        for i = 1, stage do
            localised_suits[i] = localize(suits[i], "suits_plural")
            localised_suits.colours[i] = G.C.SUITS[suits[i]] or G.C.JOKER_GREY
        end

        return { key = key, vars = localised_suits }
    end,
    apply = function(self, die, config)
        if die.ability.immutable.stage < 4 then
            die.ability.immutable.stage = die.ability.immutable.stage + 1
            die:juice_up()
            play_sound("crcr_oxidize", 1, 0.8)
        end
    end,
    calculate = function(self, die, config, context)
        if context.repetition and (context.cardarea == G.play or context.cardarea == G.hand) then
            local suits
            if not G.GAME or not G.GAME.current_round or not G.GAME.crcr_artrush_copper_suits then
                suits = { "Hearts", "Clubs", "Diamonds", "Spades" }
            else
                suits = G.GAME.crcr_artrush_copper_suits
            end

            for i = 1, die.ability.immutable.stage do
                if context.other_card:is_suit(suits[i]) then
                    return { repetitions = 1 }
                end
            end
        end
    end
}

CrissCross.Dice.Face {
    key = "artrush_minus",
    config = { extra = { money = 5 } },
    loc_vars = function(self, info_queue, face, config, die)
        return { vars = { config.extra.money, config.extra.money - (die.ability.immutable and die.ability.immutable.stage or 1) } }
    end,
    apply = function(self, die, config)
        if die.ability.immutable.stage < 4 then
            die.ability.immutable.stage = die.ability.immutable.stage + 1
            die:juice_up()
            play_sound("crcr_oxidize", 1, 0.8)
        end
    end,
    calculate = function(self, die, config, context)
        if context.end_of_round and context.main_eval and not context.game_over then
            for _, v in ipairs(G.jokers.cards) do
                if v and v.ability and v.ability.contraption then
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            die:juice_up()
                            return true
                        end
                    }))
                    SMODS.calculate_effect({ dollars = config.extra.money - die.ability.immutable.stage }, v)
                end
            end

            for _, v in ipairs(G.consumeables.cards) do
                if v and v.ability and v.ability.set == "Wrench" then
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            die:juice_up()
                            return true
                        end
                    }))
                    SMODS.calculate_effect({ dollars = config.extra.money - die.ability.immutable.stage }, v)
                end
            end
        end
    end
}

-- Thanks, All in Jest!
function crcr_poll_tag(seed, options)
    local pool = options or get_current_pool("Tag")
    local tag_key = pseudorandom_element(pool, pseudoseed(seed))

    while tag_key == "UNAVAILABLE" do
        tag_key = pseudorandom_element(pool, pseudoseed(seed))
    end

    local tag = Tag(tag_key)

    if tag_key == "tag_orbital" then
        local available_hands = {}

        for _, k in ipairs(G.handlist) do
            local hand = G.GAME.hands[k]
            if hand.visible then
                available_hands[#available_hands + 1] = k
            end
        end

        tag.ability.orbital_hand = pseudorandom_element(available_hands, pseudoseed(seed .. "_orbital"))
    end

    return tag
end

CrissCross.Dice.Face {
    key = "artrush_hash",
    loc_vars = function(self, info_queue, face, config)
        return { vars = { "#" } }
    end,
    apply = function(self, die, config)
        if die.ability.immutable.stage > 1 then
            die.ability.immutable.stage = 1
            die:juice_up()
            play_sound("crcr_deoxidize", 1, 0.3)
        end
        G.E_MANAGER:add_event(Event({
            func = function()
                add_tag(crcr_poll_tag("crcr_face_artrush_hash_tag"))
                play_sound("generic1", 0.9 + math.random() * 0.1, 0.8)
                play_sound("holo1", 1.2 + math.random() * 0.1, 0.4)
                card_eval_status_text(die, "extra", nil, nil, nil, {
                    message = "+" .. localize {
                        type = "name_text",
                        key = "tag_foil",
                        set = "Tag"
                    },
                    colour = G.C.FILTER,
                    card = die
                })
                return true
            end
        }))
    end
}
