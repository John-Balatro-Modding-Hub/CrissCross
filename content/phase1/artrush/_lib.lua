CrissCross.Mechanic {
    key = "contraptions",
    atlas = "crcr_artrush_phase1",
    colour = G.C.FILTER,
    pos = { x = 3, y = 0 },
    crcr_credits = {
        code = "notmario",
        team = "Artrush",
    },
}

local function get_card_pixel_pos(card, real)
    return
        card.VT.x * (G.TILESIZE * G.TILESCALE),
        card.VT.y * (G.TILESIZE * G.TILESCALE)
end

local function get_card_w_h(card)
    return
        card.VT.w * (G.TILESIZE * G.TILESCALE),
        card.VT.h * (G.TILESIZE * G.TILESCALE)
end

SMODS.DrawStep {
    key = "contraption_gear",
    order = -35,
    func = function(self)
        if not self.ability.contraption then return nil end
        if (self.config.center.discovered or self.bypass_discovery_center) then
            local size_x, size_y = get_card_w_h(self)
            local x_pos, y_pos = get_card_pixel_pos(self)

            local gear_pos = self.config.center.gear_pos or { 0.5, 0. }

            for _, draw_stuff in ipairs({
                { 7, { 0, 0, 0, 0.3 }},
                { 0, { 1, 1, 1, 1.0 }},
            }) do
                love.graphics.push()

                love.graphics.translate(x_pos + size_x * gear_pos[1], y_pos + size_y * gear_pos[2])
                love.graphics.scale(size_y / 128., size_y / 128.)
                love.graphics.translate(0, draw_stuff[1])
                love.graphics.rotate(self.ability.crcr_contraption_current_rot or 0)
                love.graphics.setColor(draw_stuff[2])
                love.graphics.draw(G.ASSET_ATLAS[self.config.center.gear_atlas or "crcr_artrush_gear"].image, -32., -32.)
                love.graphics.pop()
            end
        end
    end,
    conditions = { vortex = false, facing = 'front' },
}

CrissCross.Teams.Artrush.contraption_update = function(self, card, dt)
    if card.ability then
        card.ability.crcr_contraption_current_rot = card.ability.crcr_contraption_current_rot or 0
        card.ability.crcr_contraption_target_rot = card.ability.crcr_contraption_target_rot or 0
        local mix_fac = 0.27 ^ dt
        card.ability.crcr_contraption_current_rot = mix_fac * card.ability.crcr_contraption_current_rot + (1 - mix_fac) * card.ability.crcr_contraption_target_rot
    end
end

SMODS.ConsumableType {
    key = "Wrench",
    mechanics = { "contraptions", },
    primary_colour = G.C.FILTER,
    secondary_colour = G.C.FILTER,
    collection_rows = { 3, 3 },
    cost = 3,
    shop_rate = 2,
    default = "c_crcr_artrush_wrench"
}

SMODS.Sound {
	key = "artrush_crank",
	path = "artrush/crank.ogg"
}

SMODS.other_calculation_keys[#SMODS.other_calculation_keys + 1] = "additional_cranks"
SMODS.silent_calculation["additional_cranks"] = true

CrissCross.Teams.Artrush.crank = function(target, source, times)
    local returns = {}
    SMODS.calculate_context ({ contraption_cranked = true, cranking_card = source, cranked_card = target, amount = times }, returns)
    for _, ret in ipairs(returns) do
        for _, ret_table in pairs(ret) do
            if ret_table.additional_cranks then
                times = times + ret_table.additional_cranks
            end
        end
    end

    if target.config.center.crank then
        for i = 1, times do
            G.E_MANAGER:add_event(Event({
                func = function()
                    if source then source:juice_up(0.2, 0.2) end
                    target.ability.crcr_contraption_target_rot = (target.ability.crcr_contraption_target_rot or 0) + math.pi * 15/7
                    play_sound("crcr_artrush_crank", (2 ^ (1/12)) ^ (i - 1))
                    return true
                end
            }))
            delay(0.1)
            target.config.center:crank(target, source)
            -- delay(0.1)
        end
    end

    if source.ability and source.ability.crcr_contraption_target_rot then
        source.ability.crcr_contraption_target_rot = (source.ability.crcr_contraption_target_rot or 0) + math.pi * 15/7
    end
end

-- if context.contraption_cranked and context.cranking_card.ability.set == "Wrench" then
-- 	return {
-- 		additional_cranks = 1
-- 	}
-- end
