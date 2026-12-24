CrissCross.Mechanic{
    key = "hats",
    atlas = "minty_hats_ph1",
    colour = HEX"ca7ca7",
    crcr_credits = {
        art = "minty",
        code = "minty",
    }
}

function Card:crcr_get_hat_capacity(args)
    args = args or {}

    self.ability.crcr_hat_capacity = self.ability.crcr_hat_capacity or 1
    local full_capacity = self.ability.crcr_hat_capacity
        + (G.GAME.crcr_hat_capacity_mod or 0)
        + (G.GAME.crcr_joker_hat_capacity_mod or 0)
        + (G.GAME.crcr_playing_card_hat_capacity_mod or 0)
    full_capacity = full_capacity + (args.extra_capacity or 0)
    full_capacity = math.max(full_capacity, 0)
    return full_capacity
end

---@type SMODS.Sticker
CrissCross.Developers.minty.Hat = SMODS.Sticker:extend{
    badge_colour = HEX("CA7CA7"),
    crcr_is_hat = true,
    should_apply = function (self, card, center, area, bypass_roll)
        return bypass_roll or false
    end,
    draw = function(self, card)
        local hat_height = self.display_size and self.display_size.h or 95
        local hat_width = self.display_size and self.display_size.w or 71

        local card_height = 95
        local card_width = 71 --todo, check if we also need to do anything about unusual-sized jokers

        local base_y_offset = -50 + (self.pixy_adjustment or 0)
        if type(card.hat_yoffset_debug) == "number" then
            base_y_offset = card.hat_yoffset_debug
        end
        local final_y_offset = (card.T.h / card_height) * base_y_offset * card.T.scale

        local number_of_hats = #card.ability.crcr_hats
        local base_x_offset = 0
        local rotate_amt = 0
        if number_of_hats ~= 1 then
            local leftmost_hat_offset = -20 + (-4*number_of_hats)
            local rightmost_hat_offset = 20 + (4*number_of_hats)
            if type(card.hat_xoffset_debug) == "number" then
                leftmost_hat_offset = -card.hat_xoffset_debug
                rightmost_hat_offset = -card.hat_xoffset_debug
            end
            local rotate_scale = 0.015
            if type(card.hat_rotate_debug) == "number" then
                rotate_scale = card.hat_rotate_debug
            end
            local this_hat_abs_pos = card.ability.crcr_hats[self.key]
            local this_hat_rel_pos = (this_hat_abs_pos-1)/(number_of_hats-1)
            base_x_offset = leftmost_hat_offset + ((rightmost_hat_offset-leftmost_hat_offset) * this_hat_rel_pos)
            rotate_amt = rotate_scale * ((leftmost_hat_offset + ((rightmost_hat_offset-leftmost_hat_offset)) * this_hat_rel_pos))
            final_y_offset = final_y_offset + math.abs(rotate_amt * (hat_width/card_width) * ((card_width - hat_width)/card_width)) --this math is so dumb but it seems to work
        end
        local final_x_offset = (card.T.w / card_width) * base_x_offset * card.T.scale
        final_x_offset = final_x_offset + (card_width - hat_width)/card_width

        G.shared_stickers[self.key].role.draw_major = card
        G.shared_stickers[self.key]:draw_shader('dissolve', nil, nil, nil, card.children.center, nil, rotate_amt, final_x_offset, final_y_offset)
    end,
    apply = function (self, card, val)
        local full_capacity = card:crcr_get_hat_capacity(self.hat_capacity_args)
        card.ability.crcr_hats = card.ability.crcr_hats or {}
        while (#card.ability.crcr_hats > full_capacity) do
            local last_hat = table.remove(card.ability.crcr_hats, 1)
            SMODS.calculate_context { crcr_applying_hat = true, hat_type = last_hat, other_card = card, removing_hat = true }
            card.ability.crcr_hats[last_hat] = nil
            card.ability[last_hat] = nil
        end
        if full_capacity <= 0 then card:juice_up() return end

        if val then
            if full_capacity == #card.ability.crcr_hats then
                local last_hat = table.remove(card.ability.crcr_hats, 1)
                SMODS.calculate_context { crcr_applying_hat = true, hat_type = last_hat, other_card = card, removing_hat = true }
                card.ability.crcr_hats[last_hat] = nil
                card.ability[last_hat] = nil
            end
            SMODS.calculate_context { crcr_applying_hat = true, hat_type = self.key, other_card = card, applying_hat = true }
            card.ability.crcr_hats[#card.ability.crcr_hats+1] = self.key
            card.ability[self.key] = true
        else
            local hat_index = card.ability.crcr_hats[self.key]
            table.remove(card.ability.crcr_hats, hat_index)
            card.ability.crcr_hats[self.key] = nil
            card.ability[self.key] = nil
        end
        for i,v in ipairs(card.ability.crcr_hats) do
            card.ability.crcr_hats[v] = i
        end
        card:juice_up()
    end
}

SMODS.ConsumableType{
    key = "crcr_minty_hat_card", --Manually included prefix cos object types don't do that automatically
    primary_colour = HEX"ca7ca7",
    secondary_colour = G.C.SECONDARY_SET.Spectral,
    default = "c_crcr_minty_mystery_hat",
    mechanics = {"hats"},
    shop_rate = 6, --1.5x as common as tarots by default, since mechanics are opt-in
    cost = 3,
    select_card = function (self, card, pack)
        return "consumeables", true
    end
}

---@type SMODS.Consumable
CrissCross.Developers.minty.HatCard = SMODS.Consumable:extend{
    set = "crcr_minty_hat_card",
    atlas = "crcr_minty_hats_ph1",
    pos = {x=0,y=0},
    compat_types = {
        Joker = true,
        Default = true,
        Enhanced = true,
    },
    compat_areas = {
        "jokers", "hand"
    },
    get_count = function (self, card)
        return 1
    end,
    can_use = function (self, card)
        local cards = CrissCross.Developers.minty.get_all_highlighted(card, self.compat_areas)
        if #cards > self:get_count(card) or #cards == 0 then return false end
        for i,v in ipairs(cards) do
            if not self.compat_types[v.config.center.set] then
                return false
            end
            local hat_sticker_key = self.hat_sticker_key or self.key:gsub("c_", ""):gsub("_card", "")
            if v.ability[hat_sticker_key] then return false end
        end
        return true
    end,
    use = function(self, card, area, copier)
        local cards = CrissCross.Developers.minty.get_all_highlighted(card, self.compat_areas)
        local hat_sticker_key = self.hat_sticker_key or self.key:gsub("c_", ""):gsub("_card", "")
        local hat_sticker = SMODS.Stickers[hat_sticker_key]
        assert(hat_sticker, "Unable to find hat sticker " .. hat_sticker_key .. " for hat card " .. self.key .. "!")
        for i, v in ipairs(cards) do
            hat_sticker:apply(v, true)
        end
        for i, v in ipairs(self.compat_areas) do
            G[v]:unhighlight_all()
        end
    end
}

SMODS.UndiscoveredSprite{
    key = "crcr_minty_hat_card",
    atlas = "minty_hats_ph1",
    pos = {x=0,y=0},
    no_overlay = true
}
