CrissCross.chunks = CrissCross.chunks or {}
local chunks = CrissCross.chunks

local function call(func, ...)
    if type(func) == "function" then return func(...) end
end

local rewards = {
    nothing = { no_mystery = true, },
    cashout = {
        validate = function(args)
            assert(args.dollars, "Cashout rewards must have a dollars field")
            assert(type(args.dollars) == "number", "Cashout rewards dollars field must be a number")
        end,
        reward_table = function(args, nodes, in_collection)
            table.insert(nodes,
            {
                n = G.UIT.C,
                config = { align = "cm" },
                nodes = {
                    { n = G.UIT.T, config = { text = string.rep(localize("$"), args.dollars) .. '+', scale = 0.35, colour = G.C.MONEY } }
                }
            })
        end,
        -- This is a special snowflake and is handled in the hooks so it uses the exisitng blind payout ui
    },
    shop = {
        payout = function(args)
            G.GAME.chunks_alt_score.shop = true
        end,
        row = function(config, left_text, scale)
            table.insert(left_text,
            { n = G.UIT.O, config = { object = DynaText({ string = localize "shop_available", colours = { G.C.WHITE }, shadow = true, pop_in = 0, scale = (0.6) * scale, silent = true }) } })
        end,
        reward_table = function(args, nodes, in_collection)
            local shop_sign = AnimatedSprite(0, 0, 4.4 * 0.325, 2.2 * 0.325, G.ANIMATION_ATLAS['shop_sign'])
            table.insert(nodes,
            {
                n = G.UIT.C,
                config = { align = "cm" },
                nodes = {
                    { n = G.UIT.O, config = { object = shop_sign } }
                }
            })
        end,
    },
    tag = {
        row = function(config, left_text, scale)
            local tag = G.P_TAGS[config.reward.key]
            local tag_sprite = SMODS.create_sprite(0, 0, 0.7, 0.7, tag.atlas or 'tags', copy_table(tag.pos))

            tag_sprite:define_draw_steps({
                { shader = 'dissolve', shadow_height = 0.05 },
                { shader = 'dissolve' }
            })
            tag_sprite:juice_up()
            table.insert(left_text,
            { n = G.UIT.O, config = { w = 0.7, h = 0.7, object = tag_sprite, hover = true, can_collide = false } })
            table.insert(left_text,
            { n = G.UIT.O, config = { object = DynaText({ string = localize { set = "Tag", key = config.reward.key, type = 'name_text' }, colours = { G.C.BLUE }, shadow = true, pop_in = 0, scale = (0.6) * scale, silent = true }) } })
        end,
        reward_table = function(args, nodes, in_collection)
            if in_collection and args.random_tag  then
                table.insert(nodes,
                {
                    n = G.UIT.C,
                    config = { align = "cm" },
                    nodes = {
                        { n = G.UIT.T, config = { text = "(" .. localize("crcr_chunks_random_tag") .. ")", colour = G.C.FILTER, scale = 0.325 } }
                    }
                })
            else
                local tag = G.P_TAGS[args.key]
                local tag_sprite = SMODS.create_sprite(0, 0, 0.7, 0.7, tag.atlas or 'tags', copy_table(tag.pos))
                table.insert(nodes,
                {
                    n = G.UIT.C,
                    config = { align = "cm" },
                    nodes = {
                        { n = G.UIT.O, config = { object = tag_sprite } }
                    }
                })
                table.insert(nodes,
                {
                    n = G.UIT.C,
                    config = { align = "cm" },
                    nodes = {
                        { n = G.UIT.T, config = { text = localize { set = "Tag", key = args.key, type = 'name_text' }, colour = G.C.FILTER, scale = 0.325 } }
                    }
                })
            end
        end,
        payout = function(args)
            -- HACK: We love jank (this breaks when this blind is a boss blind)
            local old = G.orbital_hand
            local choice = G.GAME.orbital_choices
            choice = choice[G.GAME.round_resets.ante] or choice[G.GAME.round_resets.ante - 1] or {}
            G.orbital_hand = choice[G.GAME.blind_on_deck] or "High Card" -- In case something real screwy happens
            add_tag(Tag(args.key, false, G.GAME.blind_on_deck))
            G.orbital_hand = old
        end,
        validate = function(args)
            local tag = args.key
            if not tag then
                tag = chunks.random_tag
                chunks.random_tag = nil
            end
            if not tag then
                args.random_tag = true
                if G.GAME and G.GAME.round_resets and G.GAME.round_resets.blind_tags then
                    tag = G.GAME.round_resets.blind_tags[G.GAME.blind:get_type()]
                end
                -- Fallback for spanwed blinds
                if not tag then
                    tag = "tag_economy"
                end
            end
            args.key = tag
        end,
    },
    custom = {
        add_row = function(args)
            if not args.add_row then
                return args.row
            end
            return call(args.add_row, args)
        end,
        payout = function(args)
            return call(args.payout, args)
        end,
        add_reward_table = function(args)
            if not args.add_reward_table then
                return args.reward_table
            end
            return call(args.add_reward_table, args)
        end,
    },
}

chunks.rewards = rewards

function chunks.getAltScore(blind)
    if not blind.chunks_alt_score then return end
    local conf = blind:chunks_alt_score()
    if not conf then return end
    assert(type(conf.rewards) == "table", "Alternative Scoreing config must have a rewards table")
    for _, v in ipairs(conf.rewards) do
        assert(type(v) == "table", "Rewards must be a table")
        assert(type(v.score) == "number", "Rewards must have a number value score")
        local r = assert(rewards[v.type], "Reward has invalid type (" .. tostring(v.type) .. ")")
        call(r.validate, v)
    end
    table.sort(conf.rewards, function(a, b) return a.score < b.score end)
    conf.min = conf.rewards[1].score
    conf.max = conf.rewards[#conf.rewards].score
    return conf
end

function chunks.set_blind(reset, obj)
    if reset then return end
    chunks.random_tag = (chunks.blind_info or {}).tag
    local conf = chunks.getAltScore(obj)
    chunks.blind_info = nil
    if not conf then return end
    chunks.replaceScoring(conf)
end

function chunks.replaceScoring(conf)
    local game = G.GAME
    if game.chunks_alt_score then
        return sendWarnMessage("Tried to load alternative scoring when it's already active?",
        "CrissCross-chunks")
    end
    game.chips = 0
    game.blind.chips = math.huge
    assert(conf)
    assert(conf.max and type(conf.max) == "number")
    assert(conf.min and type(conf.min) == "number")
    conf.current = 0
    game.chunks_alt_score = conf
end

function chunks.releaseScoring()
    local game = G.GAME
    game.chunks_alt_score = nil
end

function chunks.computeCompat()
    local game = G.GAME
    local as = game.chunks_alt_score
    if not as then return end
    if as.current >= as.min then
        game.blind.chips = 0
    else
        game.blind.chips = math.huge
    end
end

function chunks.setScore(mod, add)
    G.E_MANAGER:add_event(Event({
        trigger = 'immediate',
        func = function()
            local chip_UI = G.HUD:get_UIE_by_ID('chip_UI_count')
            local as = G.GAME.chunks_alt_score
            if not as then
                sendWarnMessage("Tried to ease score when alterative scoring is not active", "CrissCross-chunks")
                return true
            end
            local before = as.current

            if add then
                as.current = as.current + mod
            else
                as.current = mod
            end
            --Popup text next to the chips in UI showing number of chips gained/lost
            chip_UI:juice_up()
            --Play a chip sound
            play_sound('chips2')

            -- send context
            SMODS.calculate_context({
                crcr_chunks_alt_blind_changed_score = true,
                crcr_chunks_did_addition = add,
                crcr_chunks_original_score = before,
                crcr_chunks_modify_number = mod,
                crcr_chunks_score_change_amount = as.current - before
            })

            chunks.computeCompat()
            return true
        end
    }))
end

function chunks.addScore(mod)
    chunks.setScore(mod, true)
end

local blind_chip_UI_scale = G.FUNCS.blind_chip_UI_scale
function G.FUNCS.blind_chip_UI_scale(e)
    local game = G.GAME
    if not game.chunks_alt_score then return blind_chip_UI_scale(e) end
    if not game.blind then return end
    local new_chips_text = number_format(game.chunks_alt_score.min)
    if game.blind.chip_text ~= new_chips_text then
        e.config.scale = math.min(0.8, scale_number(game.chunks_alt_score.min, 1.1))
        game.blind.chip_text = new_chips_text
    end
end

local chip_UI_set = G.FUNCS.chip_UI_set
function G.FUNCS.chip_UI_set(e)
    local game = G.GAME
    if not game.chunks_alt_score then return chip_UI_set(e) end
    if not game.blind or not game.blind then return end
    local new_chips_text = number_format(game.chunks_alt_score.current)
    if game.chips_text ~= new_chips_text then
        e.config.scale = math.min(0.8, scale_number(game.chunks_alt_score.current, 1.1))
        game.chips_text = new_chips_text
    end
end

local start_run = Game.start_run
function Game:start_run(args)
    local ref = start_run(self, args)
    chunks.computeCompat()
    return ref
end

function chunks.checkEndBypass()
    if not G.GAME.chunks_alt_score then return end
    if
        G.GAME.current_round.hands_left >= 1
        and G.GAME.chunks_alt_score.max > G.GAME.chunks_alt_score.current
        and (#G.hand.cards >= 1 or #G.deck.cards >= 1 or #G.play.cards >= 1)
        -- HACK: That last check is hack to fix a buggy state when running out of cards
        -- TODO: Investigate that further to either fix the root cause or to account for all
        -- other force end conditions
        -- NOTE: I looked into this and making a flag to disable this code when end_round is
        -- called isn't enough?
    then
        G.STATE = G.STATES.DRAW_TO_HAND
    end
end

function chunks.check_dollar_bonus()
    local as = G.GAME.chunks_alt_score
    if not as then return end
    local dollars = 0
    for _, v in ipairs(as.rewards) do
        if v.score > as.current then break end
        if v.type == "cashout" then
            dollars = dollars + v.dollars
        end
    end
    G.GAME.blind.dollars = dollars
end

function chunks.do_rewards(pitch)
    local as = G.GAME.chunks_alt_score
    if not as then return pitch end
    for _, v in ipairs(as.rewards) do
        if v.score > as.current then break end
        local def = rewards[v.type]
        local row = call(def.add_row, v) or def.row
        if row then
            assert(type(row) == "function")
            add_round_eval_row({ dollars = 0, name = 'chunks_custom', pitch = pitch, row = row, reward = v })
            pitch = pitch + 0.06
        end
    end
    return pitch
end

function chunks.override_shop()
    local as = G.GAME.chunks_alt_score
    if not as then return end
    for _, v in ipairs(as.rewards) do
        if v.score > as.current then break end
        if v.type == "shop" then
            return
        end
    end
    G.STATE = G.STATES.BLIND_SELECT
    return true
end

function chunks.payout()
    local as = G.GAME.chunks_alt_score
    if not as then return end
    for _, v in ipairs(as.rewards) do
        if v.score > as.current then break end
        local def = rewards[v.type]
        call(def.payout, v)
    end
end

-- DebugPlus win blind compat
local create_UIBox_debug_tools_ref = create_UIBox_debug_tools
function create_UIBox_debug_tools()
    local r = create_UIBox_debug_tools_ref()
    local DT_win_blind = G.FUNCS.DT_win_blind
    if DT_win_blind then
        function G.FUNCS.DT_win_blind()
            local as = G.GAME.chunks_alt_score
            if not as then return DT_win_blind() end
            if G.STATE ~= G.STATES.SELECTING_HAND then
                return
            end
            if as.current < as.min then
                chunks.setScore(as.max)
            end
            DT_win_blind()
        end
    end
    return r
end

G.FUNCS.chunks_generate_ui_from_rewards = function(blind_rewards, in_collection)
    local lowest = math.huge
    for index, reward in ipairs(blind_rewards) do
        if reward.score < lowest then
            lowest = math.max(0, reward.score)
        end
    end
    -- initialize UIBox
    local reward_table = {}
    if lowest > 0 then
        table.insert(reward_table, {
            n = G.UIT.R,
            config = { r = 0.1, align = "cl", padding = 0.1, colour = G.C.RED },
            nodes = {
                {
                    n = G.UIT.C,
                    config = { align = "cm" },
                    nodes = {
                        { n = G.UIT.T, config = { text = "<", colour = G.C.UI.TEXT_LIGHT, scale = 0.325 } }
                    }
                },
                {
                    n = G.UIT.C,
                    config = { align = "cm" },
                    nodes = {
                        { n = G.UIT.O, config = { object = get_stake_sprite(G.GAME.stake or 1, 0.325) } }
                    }
                },
                {
                    n = G.UIT.C,
                    config = { align = "cm" },
                    nodes = {
                        { n = G.UIT.T, config = { text = tostring(lowest) .. ": " .. localize("crcr_chunks_death"), colour = G.C.UI.TEXT_LIGHT, scale = 0.325 } }
                    }
                },
            }
        })
    end
    for index, reward in ipairs(blind_rewards) do
        local new_table = {
            {
                n = G.UIT.C,
                config = { align = "cm" },
                nodes = {
                    { n = G.UIT.O, config = { object = get_stake_sprite(G.GAME.stake or 1, 0.325) } }
                }
            },
            {
                n = G.UIT.C,
                config = { align = "cm" },
                nodes = {
                    { n = G.UIT.T, config = { text = tostring(reward.score), colour = G.C.RED, scale = 0.325 } }
                }
            },
            {
                n = G.UIT.C,
                config = { align = "cm" },
                nodes = {
                    { n = G.UIT.T, config = { text = " " .. localize("crcr_chunks_or_greater") .. ": ", colour = G.C.UI.TEXT_DARK, scale = 0.325 } }
                }
            },
        }
        -- reward localization
        local skip = false
        local def = rewards[reward.type]
        local add = call(def.add_reward_table, reward) or def.reward_table
        if add then
            assert(type(add) == "function")
            add(reward, new_table, in_collection)
        elseif not def.no_mystery then
            table.insert(new_table,
            {
                n = G.UIT.C,
                config = { align = "cm" },
                nodes = {
                    { n = G.UIT.T, config = { text = localize("crcr_chunks_surprise"), colour = G.C.DARK_EDITION, scale = 0.325 } }
                }
            })
        else
            skip = true
        end
        -- add to full table
        if not skip then
            table.insert(reward_table, {
                n = G.UIT.R,
                config = { align = "cl", colour = G.C.CLEAR },
                nodes = new_table
            })
        end
    end
    -- return UIbox
    return { n = G.UIT.C, config = { align = "cm", padding = 0.1 }, nodes = reward_table }
end

function chunks.blind_reward_ui()
    return {
        n = G.UIT.C,
        config = { align = "cm" },
        nodes = {
            {
                n = G.UIT.R,
                config = { align = "cm", padding = 0.1, r = 0.1, hover = true, colour = G.C.RED, shadow = true },
                nodes = {
                    { n = G.UIT.T, config = { text = localize("crcr_chunks_hover_to_view_rewards"), func = "chunks_reward_ui", scale = 0.35, colour = G.C.UI.TEXT_LIGHT } }
                }
            } }
        }
end

G.FUNCS.chunks_reward_ui = function(e)
    test = e
    local p = e.parent
    if not p or not p.states or not p.config then return end
    local as = G.GAME.chunks_alt_score
    if not as then
        if not p.real_children then
            p.real_children = p.children
            p.children = {}
        end
        p.states.visible = false
        p.config.on_demand_tooltip = nil
        return
    end
    if p.real_children then
        p.children = p.real_children
        p.real_children = nil
    end
    p.states.visible = true
    p.config.on_demand_tooltip = {
        filler = {
            func = function()
                return G.FUNCS.chunks_generate_ui_from_rewards(as.rewards, false)
            end
        }
    }
end

local pool
local function getPool()
    if pool then return pool end
    pool = {}
    for _, v in pairs(G.P_BLINDS) do
        if v.chunks_is_skip_blind then
            table.insert(pool, v)
        end
    end
    return pool
end

function chunks.getBlind()
    local fullPool = getPool()
    local bag = G.GAME.skip_blind_bag
    if not bag then
        bag = {}
        G.GAME.skip_blind_bag = bag
    end
    local max = bag.max or 0
    local amt = math.huge
    local em = G.GAME.crcr_enabled_mechanics or {}
    local pool = {}
    for _, v in ipairs(fullPool) do
        local a = bag[v.key] or max - 1
        if a > amt then goto continue end
        for _, m in ipairs(v.mechanics or {}) do
            if not em[m] then
                goto continue
            end
        end
        if a ~= amt then
            pool = {}
            amt = a
        end
        table.insert(pool, v)
        ::continue::
    end
    if not pool[1] then
        sendWarnMessage("Skip blind bag is empty!!! Is this being run without alt blinds mechanic enabled?", "CrissCross-chunks")
        return "bl_small"
    end

    if max == amt then max = max + 1 end
    local key = SMODS.poll_object { pool = pool }
    bag[key] = max
    bag.max = max
    return key
end

G.FUNCS.chunks_hover_tag_proxy = function(e)
    if not e.parent or not e.parent.states then return end
    if e.config.button then
        e.config.button = "chunks_skip_blind"
    end
    if (e.states.hover.is or e.parent.states.hover.is) and (e.created_on_pause == G.SETTINGS.paused) and
        not e.parent.children.alert then
        local tag_sprite = e.config.ref_table
        chunks.random_tag = tag_sprite.config.random_tag
        e.parent.children.alert = UIBox {
            definition = create_UIBox_blind_popup(tag_sprite.config.blind, true),
            config = { align = "tm", offset = { x = 0, y = -0.1 },
            major = e.parent,
            instance_type = 'POPUP' },
        }
        chunks.random_tag = nil
        tag_sprite:juice_up(0.05, 0.02)
        play_sound('chips1', math.random() * 0.1 + 0.55, 0.12)
        e.parent.children.alert.states.collide.can = false
    elseif e.parent.children.alert and
        ((not e.states.collide.is and not e.parent.states.collide.is) or (e.created_on_pause ~= G.SETTINGS.paused)) then
        e.parent.children.alert:remove()
        e.parent.children.alert = nil
    end
end

function G.FUNCS.chunks_skip_blind(e)
    local tag_sprite = e.config.ref_table
    local random_tag = tag_sprite.config.random_tag
    local blind = tag_sprite.config.blind
    chunks.blind_info = { blind = blind, tag = random_tag }
    G.FUNCS.select_blind(e)
end

function chunks.blind_select(e)
    if not chunks.blind_info then return end
    --G.GAME.round_resets.blind_states[G.GAME.blind_on_deck] = 'Skipped'
    G.GAME.round_resets.blind = chunks.blind_info.blind
    -- TODO: Calculate skip context?
end

local function ensure_blinds()
    if G.GAME.round_resets.alt_blinds and G.GAME.round_resets.alt_blinds.ante == G.GAME.round_resets.ante then
        return G.GAME.round_resets.alt_blinds
    end
    local new = {
        ante = G.GAME.round_resets.ante,
        Big = chunks.getBlind(),
        Small = chunks.getBlind(),
    }
    G.GAME.round_resets.alt_blinds = new
    return new
end

local create_UIBox_blind_tag_ref = create_UIBox_blind_tag
function create_UIBox_blind_tag(blind_choice, run_info)
    if not (G.GAME.crcr_enabled_mechanics or {}).chunks_alt_blinds then
        return create_UIBox_blind_tag_ref(blind_choice,
        run_info)
    end
    G.GAME.round_resets.blind_tags = G.GAME.round_resets.blind_tags or {}
    if not G.GAME.round_resets.blind_tags[blind_choice] then return nil end

    local blind = G.P_BLINDS[ensure_blinds()[blind_choice]]
    local tag_sprite = SMODS.create_sprite(0, 0, 0.8, 0.8, blind.atlas or 'blind_chips', copy_table(blind.pos))
    tag_sprite:define_draw_steps({
        { shader = 'dissolve', shadow_height = 0.05 },
        { shader = 'dissolve' },
    })
    tag_sprite.float = true
    tag_sprite.states.hover.can = true
    tag_sprite.states.drag.can = false
    tag_sprite.states.collide.can = true
    tag_sprite.config = { force_focus = true }
    tag_sprite.config.blind = blind
    tag_sprite.config.random_tag = G.GAME.round_resets.blind_tags[blind_choice]

    return
    {
        n = G.UIT.R,
        config = { id = 'tag_container', align = "cm" },
        nodes = {
            {
                n = G.UIT.R,
                config = { align = 'tm', minh = 0.65 },
                nodes = {
                    { n = G.UIT.T, config = { text = localize('k_or'), scale = 0.55, colour = G.C.WHITE } },
                }
            },
            {
                n = G.UIT.R,
                config = { id = 'tag_' .. blind_choice, align = "cm", r = 0.1, padding = 0.1, minw = 1, can_collide = true, ref_table = tag_sprite },
                nodes = {
                    {
                        n = G.UIT.C,
                        config = { id = 'tag_desc', align = "cm", minh = 1 },
                        nodes = {
                            {
                                n = G.UIT.C,
                                config = { align = "cm" },
                                nodes = {
                                    { n = G.UIT.O, config = { w = 0.8, h = 0.8, colour = G.C.BLUE, object = tag_sprite, focus_with_object = true } },
                                }
                            }
                        }
                    },
                    {
                        n = G.UIT.C,
                        config = { align = "cm", colour = G.C.UI.BACKGROUND_INACTIVE, minh = 0.6, minw = 2, maxw = 2, padding = 0.07, r = 0.1, shadow = true, hover = true, one_press = true, button = not run_info and 'chunks_skip_blind' or nil, ref_table = tag_sprite, func = "chunks_hover_tag_proxy" },
                        nodes = {
                            { n = G.UIT.T, config = { text = localize('crcr_chunks_alternate_blind'), scale = 0.4, colour = G.C.UI.TEXT_INACTIVE } } -- TODO: Localize me better, maybe "Face Skip Blind" or "Face Alt Blind"
                        }
                    }
                }
            }
        }
    }
end

function chunks.alt_blind_popup(ui, blind)
    local as = chunks.getAltScore(blind)
    if not as then return end
    ui.nodes[2].nodes[2].config.text = tostring(as.min)
    ui.nodes[3].nodes = {
        G.FUNCS.chunks_generate_ui_from_rewards(as.rewards, true)
    }
end
