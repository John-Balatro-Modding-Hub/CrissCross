-- Heavily based on PPU developer code
-- We make some changes like making loc mandatory
-- But otherwise it is Mostly the same
-- thx

CrissCross.Teams = {}
CrissCross.Team = Object:extend()
CrissCross.Team.obj_buffer = {}
function CrissCross.Team:init(args)
    if args.name and not CrissCross.Teams[args.name] then
        for k, v in pairs(args or {}) do
            self[k] = v
        end

        self.loc = 'team_' .. args.name
        self.members = {}
        self.mod_id = SMODS.current_mod.id
        self.key = args.name

        CrissCross.Teams[self.key] = self
        table.insert(CrissCross.Team.obj_buffer, self.key)

        SMODS.Attribute {
            key = self.key
        }
    end
end

function CrissCross.get_teams_scoring_targets()
    local ret = {}
    for _, team in pairs(CrissCross.Teams) do
        if team.calculate and type(team.calculate) == "function" then
            table.insert(ret, team)
        end
    end
    return ret
end

CrissCross.Developers = {}
CrissCross.Developer = Object:extend()
CrissCross.Developer.obj_buffer = {}
function CrissCross.Developer:init(args)
    if args.name and not CrissCross.Developers[args.name] then
        for k, v in pairs(args or {}) do
            self[k] = v
        end

        self.loc = 'dev_' .. args.name
        self.mod_id = SMODS.current_mod.id
        self.key = args.name

        CrissCross.Developers[self.key] = self
        table.insert(CrissCross.Developer.obj_buffer, self.key)

        if args.team and CrissCross.Teams[args.team] then
            table.insert(CrissCross.Teams[args.team].members, self)
        end

    end
end

function CrissCross.get_developers_scoring_targets()
    local ret = {}
    for _, dev in pairs(CrissCross.Developers) do
        if dev.calculate and type(dev.calculate) == "function" then
            table.insert(ret, dev)
        end
    end
    return ret
end

local creds_bg_col = HEX "514663"

local card_h_popup_ref = G.UIDEF.card_h_popup
function G.UIDEF.card_h_popup(card)
    local ret_val = card_h_popup_ref(card)
    local AUT = card.ability_UIBox_table
    local obj = card.config.center or (card.config.tag and G.P_TAGS[card.config.tag.key])
    if card.area and card.area.config.collection and not card.config.center.discovered then return ret_val end
    if obj and obj.crcr_credits then
        local target = ret_val.nodes[1].nodes
        local wrapper = {
            n = G.UIT.R,
            config = { align = "cm", },
            nodes = { ret_val.nodes[1].nodes[1] }
        }
        ret_val.nodes[1].nodes[1] = wrapper
        local credits = obj.crcr_credits
        local strings = {}
        for _, v in ipairs({ "art", "code", "team" }) do
            if credits[v] then
                if type(credits[v]) == "string" then credits[v] = {credits[v]} end
                local loc_key = "crcr_by_"..v
                local str = {n=G.UIT.R, config={align = "cl"}, nodes={
                    {
                        n = G.UIT.T,
                        config = { text = localize(loc_key), shadow = true, colour = G.C.UI.TEXT_LIGHT, scale = 0.27 },
                    }
                }}
                for i = 1, #credits[v] do
                    if i ~= 1 then
                        str.nodes[#str.nodes + 1] =
                            {
                                n = G.UIT.T,
                                config = { text = localize("crcr_comma"..((i % 3 == 1) and "_short" or "")), shadow = true, colour = G.C.UI.TEXT_LIGHT, scale = 0.27 },
                            }
                        if i % 3 == 1 then
                            strings[#strings + 1] = {
                                n = G.UIT.R,
                                config = { colour = G.C.CLEAR, align = "cm", w = 0 },
                                nodes = {
                                    str,
                                }
                            }
                            str = {
                                n=G.UIT.R, config={align = "cl"}, nodes={}
                            }
                        end
                    end
                    local name = credits[v][i]
                    local dev = CrissCross.Developers[name] or CrissCross.Teams[name] or {}

                    local ui = {}
                    if dev.always_use_dynatext or dev.text_effect or dev.shaders or dev.colours then
              		    ui = {n=G.UIT.O, config = {object = DynaText({
              		        string = dev.loc and localize({type = 'name_text', key = dev.loc, set = 'CrissCross'}) or dev.name or 'ERROR',
              		        colours = dev.colours or { dev.colour or G.C.UI.BACKGROUND_WHITE }, scale = 0.27,
              		        text_effect = dev.text_effect or nil, shaders = dev.shaders or nil,
              		        silent = true, shadow = true, y_offset = -0.6,
              		    })}}
              		else
                        localize({ type = 'name', set = 'CrissCross', key = dev.loc, nodes = ui, scale = TEST or 0.55, maxw = 2, text_colour = dev.colour, stylize = true, no_pop_in = true, no_bump = true, no_silent = true, no_spacing = true})
                        ui = ui[1] and {n=G.UIT.C, config = {}, nodes = ui[1]} or {n=G.UIT.T, config={scale = 0.27, colour = dev.colour, text = dev.name or name}}
                    end
                    table.insert(str.nodes, ui)
                end
                strings[#strings + 1] = {
                    n = G.UIT.R,
                    config = { colour = G.C.CLEAR, align = "cm", w = 0 },
                    nodes = {
                        str,
                    }
                }
            end
        end
        local full = {
            n = G.UIT.R,
            config = { colour = G.C.CLEAR, align = "cm", w = 0, padding = 0.02 },
            nodes = {{
                n = G.UIT.C,
                config = { colour = G.C.CLEAR, align = "cm", w = 0, padding = 0.02 },
                nodes = {
                    {n=G.UIT.R, config={align = "cm", minh = 0.3, r = 0.12, padding = 0.05, colour = darken(creds_bg_col, 0.4), emboss = 0.07}, nodes={
                        {n=G.UIT.C, config={align = "cm", minh = 0.3, r = 0.1, minw = 2.5, padding = 0.12, colour = creds_bg_col }, nodes = strings, },
                    }}
                }
            }}
        }
        table.insert(target, full)
    end
    return ret_val
end

-- Credits page code   also adapted from PPU......
SMODS.draw_ignore_keys.crcr_floating_sprite = true
SMODS.DrawStep {
    key = 'crcr_floating_sprite',
    order = 60,
    func = function(self)
        if self.children.crcr_floating_sprite then
            local scale_mod = 0.07 + 0.02*math.sin(1.8*G.TIMERS.REAL) + 0.00*math.sin((G.TIMERS.REAL - math.floor(G.TIMERS.REAL))*math.pi*14)*(1 - (G.TIMERS.REAL - math.floor(G.TIMERS.REAL)))^3
            local rotate_mod = 0.05*math.sin(1.219*G.TIMERS.REAL) + 0.00*math.sin((G.TIMERS.REAL)*math.pi*5)*(1 - (G.TIMERS.REAL - math.floor(G.TIMERS.REAL)))^2

            self.children.crcr_floating_sprite:draw_shader('dissolve',0, nil, nil, self.children.center,scale_mod, rotate_mod,nil, 0.1 + 0.03*math.sin(1.8*G.TIMERS.REAL),nil, 0.6)
            self.children.crcr_floating_sprite:draw_shader('dissolve', nil, nil, nil, self.children.center, scale_mod, rotate_mod)

        end
    end,
    conditions = { vortex = false, facing = 'front' },
}

CrissCross.CREDITS = {}

function CrissCross.CREDITS.create_member_credits_card(dev, team)

    -- Create card for credit, set states
    local card = Card(G.ROOM.T.x, G.ROOM.T.y, dev.credit_overrides and dev.credit_overrides.w or (G.CARD_W / 1.25), dev.credit_overrides and dev.credit_overrides.h or (G.CARD_H / 1.25), nil, G.P_CENTERS.c_base)
    card.children.center:remove()
    card.children.center = SMODS.create_sprite(
        card.T.x,
        card.T.y,
        card.T.w,
        card.T.h,
        dev.atlas or "Joker",
        dev.pos or {x = 0, y = 0}
    )
    card.children.center.states.hover = card.states.hover
    card.children.center.states.click = card.states.click
    card.children.center.states.drag = card.states.drag
    card.children.center.states.collide.can = true
    card.children.center:set_role({major = card, role_type = 'Glued', draw_major = card})

    -- Check for card soul
    if dev.soul_pos then
        card.children.crcr_floating_sprite = SMODS.create_sprite(card.T.x, card.T.y, card.T.w, card.T.h, dev.atlas or "Joker", dev.soul_pos)
        card.children.crcr_floating_sprite.role.draw_major = card
        card.children.crcr_floating_sprite.states.hover.can = false
        card.children.crcr_floating_sprite.states.click.can = false
    end

    card.ppu_member = dev
	card.click = dev.click or (team and team.click) or card.click

	-- Create tooltip
	card.hover = function(self)
		local info_nodes = {n = G.UIT.R, config = { align = "cm", padding = 0, colour = G.C.CLEAR }, nodes = {
                {n = G.UIT.C, config = { align = "cm", padding = 0.2 }, nodes = {}},
            }}
        local text = dev.loc and (G.localization.descriptions.CrissCross[dev.loc] or {}).text_parsed or nil
		if text then
            if not text[1][1][1] then text = {text} end
            for _, box in ipairs(text) do
                local node = {n=G.UIT.R, config = {colour = G.C.L_BLACK, r=0.1, padding = 0.15, align = 'cm', shadow = true}, nodes = {}}
                for _, v in ipairs(box) do
                    table.insert(node.nodes, {n=G.UIT.R, config={align='cm'}, nodes = SMODS.localize_box(v, {text_colour = G.C.UI.TEXT_LIGHT})})
                end
                info_nodes.nodes[1].nodes[#info_nodes.nodes[1].nodes + 1] = {n=G.UIT.R, config = {align = 'cm'}, nodes = {{n=G.UIT.C, config = {align = 'cm', colour = G.C.WHITE, r=0.1, padding = 0.025}, nodes = {node}}}}
            end
		end
		self:juice_up(0.05, 0.03)
		play_sound('paper1', math.random() * 0.2 + 0.9, 0.35)
		card.config.h_popup = info_nodes
		card.config.h_popup_config = self:align_h_popup()
		Moveable.hover(self)
	end

	return card
end

function CrissCross.CREDITS.create_team_credit_page(team)
    local members = team.members
    local areas = {}
    if CrissCross.CREDITS.AREAS then
        for _, area in ipairs(CrissCross.CREDITS.AREAS) do
            area:remove()
        end
    end

    CrissCross.CREDITS.AREAS = {}
    CrissCross.CREDITS.NODES = {}

    for i, member in ipairs(members) do
        -- Create area for card credit
        CrissCross.CREDITS.AREAS[i] = CardArea(G.ROOM.T.x, G.ROOM.T.y, G.CARD_W / 1.25, G.CARD_H / 1.25, {type = 'title_2', card_limit = 1, highlight_limit = 0})

        local card = CrissCross.CREDITS.create_member_credits_card(member, team)

        -- Emplace card credit in its own area
        CrissCross.CREDITS.AREAS[i]:emplace(card)

		-- Attach member and team information to the card
		card.ppu_team = team

        local name = {}
        if member.always_use_dynatext or member.text_effect or member.shaders or member.colours then
		    name = {n=G.UIT.O, config = {object = DynaText({
		        string = member.loc and localize({type = 'name_text', key = member.loc, set = 'CrissCross'}) or dev.name or 'ERROR',
		        colours = member.colours or { member.colour or G.C.UI.BACKGROUND_WHITE }, scale = 0.47,
		        text_effect = member.text_effect or nil, shaders = member.shaders or nil,
		        silent = true, shadow = false, y_offset = -0.6,
		    })}}
		else
        	localize({ type = 'name', set = 'CrissCross', key = member.loc, nodes = name, scale = 0.8, maxw = 2, text_colour = member.colour, stylize = true, no_shadow = true, no_pop_in = true, no_bump = true, no_silent = true, no_spacing = true})

                    name = name[1] and {n=G.UIT.C, config = {}, nodes = name[1]} or {n=G.UIT.T, config={scale = 0.45, colour = member.colour, text = member.name}}
		end

        CrissCross.CREDITS.NODES[i] = {n = G.UIT.C, config = { align = "cm", id = "crcr_credit_node_" .. member.name }, nodes = {
            {n = G.UIT.C, config = {r = 0.2, align = "cm", padding = 0.125, colour = G.C.L_BLACK, minw = G.CARD_W / 1.2 + 0.2, minh = G.CARD_H * 1.2}, nodes = {
                {n = G.UIT.C, config = {r = 0.2, align = "tm", padding = 0.1, colour = G.C.BLACK, minw = G.CARD_W / 1.2, minh = G.CARD_H}, nodes = {
                    {n = G.UIT.R, config = {align = "cm"}, nodes = {name}},
                    {n = G.UIT.R, config = {align = "cm"}, nodes = {
                        {n = G.UIT.O, config = {object =  CrissCross.CREDITS.AREAS[i]}}
                    }}
                }}
            }}
        }}
    end

    local max_columns = 1
	local row_size = team.credit_rows or { 3, 3 }
	local row = 1
	local table_nodes = {}

	for i = 1, #row_size do
		table_nodes[#table_nodes + 1] = {
			n = G.UIT.R,
			config = { align = "cm", padding = 0.1 },
			nodes = {}
		}
	end

	local count = 1
	for _, node in ipairs(CrissCross.CREDITS.NODES) do
		if count > row_size[row] then
			count = 1
			row = row + 1
            if row > #row_size then break end
		end
		count = count + 1
		table_nodes[row].nodes[#table_nodes[row].nodes + 1] = node
	end

        local team_name = {}
        localize({ type = 'name', set = 'CrissCross', key = team.loc, nodes = team_name, maxw = 7, scale = 0.9, text_colour = team.colour, stylize = true, no_shadow = true, no_pop_in = true, no_bump = true, no_silent = true, no_spacing = true})
        team_name = team_name[1] and {n=G.UIT.C, config = {}, nodes = team_name[1]} or {n=G.UIT.C, config = {}, nodes = {{n=G.UIT.T, config={scale = 0.45, colour = team.colour, text = team.name}}}}
        team_name.config.minw = 4
        team_name.config.align = 'cm'


	-- create a card for this member
	return {
		n = G.UIT.R,
		config = { minw = 13, colour = G.C.CLEAR, align = "cm", id = "crcr_credits_page" },
		nodes = {
            {n=G.UIT.C, config = {align = 'cm', padding = 0.1}, nodes = {
                {n=G.UIT.R, config = {align = #row_size == 1 and 'cm' or 'tm', minh = 8, padding = 0.1}, nodes = table_nodes},
                {n=G.UIT.R, config = {align = 'cm', padding = 0.1}, nodes = {
                    {n=G.UIT.C, config = {minw = 0.7, minh = 0.7, align = 'cm', r = 0.1, colour = G.C.RED, hover = true, button = 'crcr_toggle_credit_page', change = -1, shadow = true}, nodes = {
                        {n=G.UIT.T, config = {text = '<', scale = 0.5, colour = G.C.WHITE}}
                    }},
                    {n=G.UIT.C, config = {minw = 0.7, colour = G.C.CLEAR}},
                    team_name,
                    {n=G.UIT.C, config = {minw = 0.7, colour = G.C.CLEAR}},
                    {n=G.UIT.C, config = {minw = 0.7, minh = 0.5, align = 'cm', r = 0.1, colour = G.C.RED, hover = true, button = 'crcr_toggle_credit_page', change = 1, shadow = true}, nodes = {
                        {n=G.UIT.T, config = {text = '>', scale = 0.5, colour = G.C.WHITE}}
                    }},
                }},
            }}
        }
	}
end

function CrissCross.CREDITS.create_devs_credit_page(devs, page)
    local areas = {}
    if CrissCross.CREDITS.AREAS then
        for _, area in ipairs(CrissCross.CREDITS.AREAS) do
            area:remove()
        end
    end

    CrissCross.CREDITS.AREAS = {}
    CrissCross.CREDITS.NODES = {}

    for i, dev in ipairs(devs) do
        -- Create area for card credit
        CrissCross.CREDITS.AREAS[i] = CardArea(G.ROOM.T.x, G.ROOM.T.y, dev.credit_overrides and dev.credit_overrides.w or (G.CARD_W / 1.25), dev.credit_overrides and dev.credit_overrides.h or (G.CARD_H / 1.25), {type = 'title_2', card_limit = 1, highlight_limit = 0})

        local card = CrissCross.CREDITS.create_member_credits_card(dev)
        CrissCross.CREDITS.AREAS[i]:emplace(card)

        local name = {}
        if dev.always_use_dynatext or dev.text_effect or dev.shaders or dev.colours then
		    name = {n=G.UIT.O, config = {object = DynaText({
		        string = dev.loc and localize({type = 'name_text', key = dev.loc, set = 'CrissCross'}) or dev.name or 'ERROR',
		        colours = dev.colours or { dev.colour or G.C.UI.BACKGROUND_WHITE }, scale = 0.47,
		        text_effect = dev.text_effect or nil, shaders = dev.shaders or nil,
		        silent = true, shadow = false, y_offset = -0.6,
		    })}}
		else
        	localize({ type = 'name', set = 'CrissCross', key = dev.loc, nodes = name, scale = 0.8, maxw = 2, text_colour = dev.colour, stylize = true, no_shadow = true, no_pop_in = true, no_bump = true, no_silent = true, no_spacing = true})
		    name = name[1] and name[1][1] or {n=G.UIT.T, config={scale = 0.47, colour = dev.colour, text = dev.name}}
		end

        CrissCross.CREDITS.NODES[i] = {n = G.UIT.C, config = { align = "cm", id = "crcr_credit_node_" .. dev.name }, nodes = {
            {n = G.UIT.C, config = {r = 0.2, align = "cm", padding = 0.125, colour = G.C.L_BLACK, minw = G.CARD_W / 1.2 + 0.2, minh = G.CARD_H * 1.2}, nodes = {
                {n = G.UIT.C, config = {r = 0.2, align = "tm", padding = 0.1, colour = G.C.BLACK, minw = G.CARD_W / 1.2, minh = G.CARD_H}, nodes = {
                    {n = G.UIT.R, config = {align = "cm"}, nodes = {name}},
                    {n = G.UIT.R, config = {align = "cm"}, nodes = {
                        {n = G.UIT.O, config = {object =  CrissCross.CREDITS.AREAS[i]}}
                    }}
                }}
            }}
        }}
    end

    local max_columns = 1
	local row_size = { 4, 4 }
	local row = 1
	local table_nodes = {}

	for i = 1, #row_size do
		table_nodes[#table_nodes + 1] = {
			n = G.UIT.R,
			config = { align = "cm", padding = 0.1 },
			nodes = {}
		}
	end

	local count = 1
	for _, node in ipairs(CrissCross.CREDITS.NODES) do
		if count > row_size[row] then
			count = 1
			row = row + 1
            if row > #row_size then break end
		end
		count = count + 1
		table_nodes[row].nodes[#table_nodes[row].nodes + 1] = node
	end

	local page_text = localize("k_solo_participants")
	if page and #CrissCross.CREDITS.mod_devs > 1 then
	    page_text = page_text .. " (" .. page .. "/" .. #CrissCross.CREDITS.mod_devs .. ")"
	end
	-- create a card for this dev
	local team_name = {n=G.UIT.C, config = {}, nodes = {{n=G.UIT.T, config={scale = 0.45, colour = G.C.WHITE, text = page_text }}}}
    team_name.config.minw = 4
    team_name.config.align = 'cm'

	return {
		n = G.UIT.R,
		config = { minw = 13, colour = G.C.CLEAR, align = "cm", id = "crcr_credits_page" },
		nodes = {
            {n=G.UIT.C, config = {align = 'cm', padding = 0.1}, nodes = {
                {n=G.UIT.R, config = {align = #row_size == 1 and 'cm' or 'tm', padding = 0.1}, nodes = table_nodes},
                {n=G.UIT.R, config = {align = 'cm', padding = 0.1}, nodes = {
                    {n=G.UIT.C, config = {minw = 0.7, minh = 0.7, align = 'cm', r = 0.1, colour = G.C.RED, hover = true, button = 'crcr_toggle_credit_page', change = -1, shadow = true}, nodes = {
                        {n=G.UIT.T, config = {text = '<', scale = 0.5, colour = G.C.WHITE}}
                    }},
                    {n=G.UIT.C, config = {minw = 0.7, colour = G.C.CLEAR}},
                    team_name,
                    {n=G.UIT.C, config = {minw = 0.7, colour = G.C.CLEAR}},
                    {n=G.UIT.C, config = {minw = 0.7, minh = 0.5, align = 'cm', r = 0.1, colour = G.C.RED, hover = true, button = 'crcr_toggle_credit_page', change = 1, shadow = true}, nodes = {
                        {n=G.UIT.T, config = {text = '>', scale = 0.5, colour = G.C.WHITE}}
                    }},
                }},
            }}
        }
	}
end

function CrissCross.CREDITS.create_credit_tab(mod)
    if not CrissCross.CREDITS.mod_devs then
        local mod_devs = {}
        local mod_teams = {}
        for _, team in pairs(CrissCross.Teams) do
            table.insert(mod_teams, team)
        end
        local i = 1
        for _, dev in pairs(CrissCross.Developers) do
            if not dev.team then
                if type(mod_devs[i]) ~= 'table' then
                    mod_devs[i] = {}
                end
                table.insert(mod_devs[i], dev)
                if #mod_devs[i] == 8 then
                    i = i + 1
                end
            end
        end
        CrissCross.CREDITS.mod_devs = mod_devs
        CrissCross.CREDITS.mod_teams = mod_teams
    end

    CrissCross.current_credits_page = 1
    CrissCross.max_credits_pages = #CrissCross.CREDITS.mod_devs + #CrissCross.CREDITS.mod_teams

    local page = #CrissCross.CREDITS.mod_teams >= 1 and CrissCross.CREDITS.create_team_credit_page(CrissCross.CREDITS.mod_teams[1])
    if not page and next(CrissCross.CREDITS.mod_devs) then page = CrissCross.CREDITS.create_devs_credit_page(CrissCross.CREDITS.mod_devs[1], 1) end

    return {n = G.UIT.ROOT, config = { align = "m", r = 0.1, padding = 0.05, colour = G.C.BLACK, minw = 8 }, nodes = {
        {n=G.UIT.C, config = {align = 'cm', id = 'crcr_credits_page_nodes', current_page = 1}, nodes = {
            page,
        }}
    }}
end

function G.FUNCS.crcr_toggle_credit_page(e)
	if not e then return end
	local credit_nodes = G.OVERLAY_MENU:get_UIE_by_ID("crcr_credits_page_nodes")
	if credit_nodes then
	    local target_page = (credit_nodes.config.current_page + e.config.change - 1) % (#CrissCross.CREDITS.mod_devs + #CrissCross.CREDITS.mod_teams) + 1

		CrissCross.current_credits_page = target_page
		credit_nodes:remove()

		local uibox = nil

        if target_page <= #CrissCross.CREDITS.mod_teams then
            uibox = CrissCross.CREDITS.create_team_credit_page(CrissCross.CREDITS.mod_teams[target_page])
        else
            uibox = CrissCross.CREDITS.create_devs_credit_page(CrissCross.CREDITS.mod_devs[target_page - #CrissCross.CREDITS.mod_teams], target_page - #CrissCross.CREDITS.mod_teams)
        end

        credit_nodes.UIBox:add_child(uibox, credit_nodes)
        credit_nodes.UIBox:recalculate()
        credit_nodes.config.current_page = target_page
	end
end


CrissCross.extra_tabs = function()
    return{
        tab_definition_function = function()
            return CrissCross.CREDITS.create_credit_tab(CrissCross, true)
        end,
        label = localize('k_crcr_credits_page')
    }
end
