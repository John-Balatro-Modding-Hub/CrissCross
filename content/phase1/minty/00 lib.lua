local once = true
CrissCross.Developer{
    name = "minty",
    colour = HEX"ca7ca7",
    atlas = "crcr_minty's face",
    pos = {x=0, y=0},
    click = function (self)
        local pct = (80 + math.random(40))/100
        play_sound("crcr_minty_meow", pct)
        if once then
            once = false
            love.system.openURL("https://github.com/wingedcatgirl/")
        end
        local hatus --[[hat status]] = not self.ability.crcr_minty_wizard_hat
        self.ability.crcr_hats = {
            [1] = hatus and "crcr_minty_wizard_hat" or nil,
            crcr_minty_wizard_hat = hatus and 1 or nil
        }
        self.ability.crcr_minty_wizard_hat = hatus
    end
}

SMODS.Atlas{
    key = "minty's face",
    path = "phase1/minty/minty (draft).png", --TODO redraw and replace this later in the jam
    px = 71, py = 95,
}

SMODS.Atlas{
    key = "minty_hats_ph1",
    path = "phase1/minty/hats.png",
    px = 71, py = 95,
}

SMODS.Atlas{
    key = "minty_steampunk_hat",
    path = "phase1/minty/steampunk hat.png",
    px = 142, py = 95,
}

SMODS.Sound{
    key = "minty_crit_1",
    path = "minty/critical.wav"
}

SMODS.Sound{
    key = "minty_crit_2",
    path = "minty/Critical Hit 1.wav"
}

SMODS.Sound{
    key = "minty_crit_3",
    path = "minty/Critical Hit 2.wav"
}

SMODS.Sound{
    key = "minty_meow",
    path = "minty/meow.ogg"
}

SMODS.Sound{
    key = "minty_nope",
    path = "minty/fuckass manually recreated nope because i am not figuring out the timing on ts.ogg"
}

SMODS.Sound{
    key = "minty_tf2_achievement",
    path = "minty/tf2 achievement.wav"
}

SMODS.Achievement{
    key = "unusual",
    bypass_all_unlocked = true,
    unlock_condition = function (self, args)
        if args and args.type == "unusual_hat" then
            if not self.earned then
                play_sound("crcr_minty_tf2_achievement")
            end
            return true
        end
    end,
    hidden_name = true,
    hidden_text = true,
    reset_on_startup = true -- set to false once mod is released
}

--#region functions

---... from target areas, excluding self
---@param card Card|table The object that's looking at highlighted things (it won't see itself)
---@param areas string[] List of keys of `CardArea`s in `G`
---@return table cards List of highlighted cards
function CrissCross.Developers.minty.get_all_highlighted(card, areas)
    local cards = {}

    for _, area in ipairs(areas) do
        for _, v in ipairs(G[area].highlighted or {}) do
            if v ~= card then cards[#cards + 1] = v end
        end
    end

    return cards
end

function CrissCross.Developers.minty.count_hats(args)
    local function dprint(...)
        if args.debug then
            print(...)
        end
    end

    args = args or {}
    local hats_seen = {}
    local unique_count = 0
    local total_count = 0
    for k,v in pairs(SMODS.Stickers) do
        if v.crcr_is_hat then
            dprint(k.." is a hat")
            for i,area in ipairs(args.areas or {"deck", "discard", "hand", "jokers", "consumeables"}) do
                if G[area] then
                    dprint("searching G."..area.." for this hat")
                    for ii,vv in ipairs(G[area].cards) do
                        if vv.ability[k] then
                            dprint"found one!"
                            if not hats_seen[k] then
                                hats_seen[k] = true
                                unique_count = unique_count + 1
                            end
                            total_count = total_count + 1
                        end
                    end
                end
            end
        end
    end

    return {
        hats_seen = hats_seen,
        unique_count = unique_count,
        total_count = total_count,
    }
end

G.FUNCS["crcr_can_use_via_sticker"] = function(e)
    local sticker = e.config.ref_sticker
    local card = e.config.ref_table

    if not card.ability[sticker.key] then
        card:highlight(false)
        return
    end

    if
        (not sticker.attached_can_use or sticker:attached_can_use(e.config.ref_table)) and not e.config.ref_table.debuff
        and G.STATE ~= G.STATES.HAND_PLAYED and G.STATE ~= G.STATES.DRAW_TO_HAND and G.STATE ~= G.STATES.PLAY_TAROT
        and not (((G.play and #G.play.cards > 0) or (G.CONTROLLER.locked) or (G.GAME.STOP_USE and G.GAME.STOP_USE > 0)))
    then
        e.config.colour = e.config.bg_colour or G.C.GOLD
        e.config.button = "crcr_use_via_sticker"
    else
        e.config.colour = e.config.bg_colour_inactive or G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    end
end
G.FUNCS["crcr_use_via_sticker"] = function(e)
    local int = G.TAROT_INTERRUPT
    G.TAROT_INTERRUPT = true
    local sticker = e.config.ref_sticker
    if sticker.attached_use then
        sticker:attached_use(e.config.ref_table)
    end
    e.config.ref_table:juice_up()
    G.TAROT_INTERRUPT = int
end
--#endregion

--#region hooks

--just cloned ts right out of fujo if i'm tbh. and then hacked the shit out of it to function totally different
local use_and_sell_buttonsref = G.UIDEF.use_and_sell_buttons
function G.UIDEF.use_and_sell_buttons(card)
	local retval = use_and_sell_buttonsref(card)

    if card.area and card.area.config.type == 'joker' and card.ability.set == 'Joker' then
        for k, v in pairs(SMODS.Stickers) do
            if card.ability[k] and v.attached_use then
                local label_args = v.get_attached_use_text and v:get_attached_use_text(card) or {}

                if label_args.suppress then return retval end

                local button_text_nodes = {
                    { n = G.UIT.B, config = { w = 0.1, h = 0.6 } },
                    { n = G.UIT.T, config = { text = label_args.title or localize("b_use"), colour = label_args.text_colour or G.C.UI.TEXT_LIGHT, scale = 0.55, shadow = true } }
                }

                if label_args.kind == "cost" then
                    button_text_nodes = {
                        {
                            n = G.UIT.R,
                            config = { align = "cm", maxw = 1.25 },
                            nodes = {
                                { n = G.UIT.T, config = { text = label_args.title or localize("b_use"), colour = label_args.text_colour or G.C.UI.TEXT_LIGHT, scale = 0.4, shadow = true } }
                            }
                        },
                        {
                            n = G.UIT.R,
                            config = { align = "cm" },
                            nodes = {
                                { n = G.UIT.T, config = { text = label_args.currency or localize('$'), colour = G.C.WHITE, scale = 0.4, shadow = true } },
                                { n = G.UIT.T, config = { ref_table = label_args.ref_table or card, ref_value = label_args.ref_value or 'sell_cost_label', colour = G.C.WHITE, scale = 0.55, shadow = true } }
                            }
                        }
                    }
                end

                local sticker_use =
                {
                    n = G.UIT.C,
                    config = { align = "cr" },
                    nodes = {

                        {
                            n = G.UIT.C,
                            config = { ref_table = card, align = "cr", maxw = 1.25, padding = 0.1, r = 0.08, minw = 1.25, hover = true, shadow = true, colour = label_args.button_colour or G.C.GOLD, bg_colour = label_args.button_colour or G.C.GOLD, bg_colour_inactive = label_args.button_colour_inactive or G.C.UI.BACKGROUND_INACTIVE, one_press = true, button = 'crcr_use_via_sticker', func = 'crcr_can_use_via_sticker', ref_sticker = v },
                            nodes = button_text_nodes
                        }
                    }
                }
                retval.nodes[1].nodes[2].nodes = retval.nodes[1].nodes[2].nodes or {}
                table.insert(retval.nodes[1].nodes[2].nodes, sticker_use)
            end
        end
	end

	return retval
end
--#endregion
