---@diagnostic disable: undefined-field

-- BUTTONS/DISPLAY

local delrice_buttons_ref = G.UIDEF.use_and_sell_buttons

---@param card Card
---@return table
function G.UIDEF.use_and_sell_buttons(card)
    local ret
    local can_imbue = CrissCross.Developers.cheekyrotter.can_imbue(card)
    local in_booster = card.area and card.area == G.pack_cards and booster_obj      -- check if the current state is in a booster pack

    if (not can_imbue) or (in_booster and not booster_obj.draw_hand) then
        -- if a card cannot be imbued or it's a pack without playing cards (e.g., joker pack) then there shouldn't be an IMBUE button
        ret = delrice_buttons_ref(card)
        return ret
    end

    card.ability.crcr_delrice_old_consumeable = card.ability.consumeable
    card.ability.consumeable = card.config.center     -- TODO: find a better place to set this
    card.config.center.keep_on_use = function(self, card) return true end
    -- card.config.center.select_button_text = "b_delrice_imbue"

    ret = delrice_buttons_ref(card)
    local text_index = 2    -- if the joker is selected normally, the USE/IMBUE buttons come after a sell button, in a booster back it's the only button
    local use_node

    if in_booster then
        -- the USE button is stored in a different location depending on if it's in a booster pack or not
        use_node = ret.nodes[2]
        text_index = 1
    else
        use_node = ret.nodes[1].nodes[2].nodes[1].nodes[1]
    end


    use_node.nodes[text_index].config.text = localize("b_delrice_imbue")
    use_node.config.func = "delrice_can_imbue"
    -- change the text and the function that checks if it can be used

    return ret
end


G.FUNCS.delrice_can_imbue = function(e)
    -- copied from the vanilla function for checking if a consumable is usable
    local card = e.config.ref_table
    local can_use = G.hand and #G.hand.highlighted > 0 and #G.hand.highlighted <= card.ability.max_highlighted
    if CrissCross.Developers.cheekyrotter.can_imbue(card) and can_use then
        e.config.colour = G.C.PURPLE
        e.config.button = 'delrice_imbue'
    else
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    end
end

G.FUNCS.delrice_imbue = function(e)
    -- basically a hook for G.FUNCS.use_card that temporarily sets the use method of the joker
    -- with the function that imbues the playing cards
    -- this allows me to utilise the existing system for using consumeables with only a small patch
    -- to make sure it gets put into the Jokers cardarea if it's being used from a pack

    local card = e.config.ref_table
    local old_use = card.config.center.use
    card.config.center.use = CrissCross.Developers.cheekyrotter.imbue
    G.FUNCS.use_card(e)
    card.config.center.use = old_use
end


-- FUNCTIONS

CrissCross.Developers.cheekyrotter.imbue = function(self, card, area, copier, cards, silent, scalar)
    cards = cards or G.hand.highlighted
    local _id
    local stacking = false
    if card and card.ability and card.ability.delrice_imbue_id then
        _id = card.ability.delrice_imbue_id
        local stacking = true
    else
        G.GAME.crcr_delrice_imbue_counter = (G.GAME.crcr_delrice_imbue_counter or 0) + 1
        local _counter = G.GAME.crcr_delrice_imbue_counter
        _id = _counter
        card.ability.delrice_imbue_id = _counter
        card.ability.delrice_imbued = true
        card.ability.consumeable = card.ability.crcr_delrice_old_consumeable
        card.delrice_hovers = 0
        G.GAME.delrice_imbuing_cards = G.GAME.delrice_imbuing_cards or {}
        G.GAME.delrice_imbuing_cards[_counter] = card
    end
    scalar = scalar or 1
    for i, v in ipairs(cards) do
        v.crcr_delrice_imbues = v.crcr_delrice_imbues or {}
        v.crcr_delrice_imbues[_id] = v.crcr_delrice_imbues[_id] and v.crcr_delrice_imbues[_id] + scalar or scalar
        SMODS.calculate_context({crcr_card_imbued = true, other_card = v, imbuer = card})
        if v.crcr_delrice_imbues[_id] <= 0 then
            CrissCross.Developers.cheekyrotter.remove_imbue(v, card)
        else
            v:add_sticker("crcr_delrice_imbued_sticker", true)
            G.E_MANAGER:add_event(Event({trigger = 'immediate', func = function() v:juice_up(0.3, 0.3); return true end }))
        end
    end
    if not silent then
        G.E_MANAGER:add_event(Event({trigger = 'immediate', func = function()
            play_sound("holo1") -- TODO: find better sound
            attention_text({
                text = "Imbued!",
                scale = 1,
                hold = 1,
                colour = G.C.WHITE,
                backdrop_colour = G.C.PURPLE,
                major = card,
                offset = {x = 0, y = 2}
            })
            return true
        end }))
    end

end

CrissCross.Developers.cheekyrotter.is_imbued_by = function(joker, card)
    return joker and joker.ability and joker.ability.delrice_imbue_id
    and card and card.crcr_delrice_imbues and card.crcr_delrice_imbues[joker.ability.delrice_imbue_id] and card.crcr_delrice_imbues[joker.ability.delrice_imbue_id] > 0
end

CrissCross.Developers.cheekyrotter.can_imbue = function(card)   -- check if a joker can imbue (and hasn't already imbued)
    return card and card:has_attribute("crcr_delrice_imbuing") and (not card.ability.delrice_imbued)
end

CrissCross.Developers.cheekyrotter.get_imbued_cards = function(card) -- Gets a list of all the playing cards imbued by `card`
    if not G.playing_cards then return {} end
    local cards = {}
    for i, v in ipairs(G.playing_cards) do
        if CrissCross.Developers.cheekyrotter.is_imbued_by(card, v) then
            table.insert(cards, v)
        end
    end
    return cards
end

CrissCross.Developers.cheekyrotter.get_joker_by_imbue_id = function(id)
    G.GAME.delrice_imbuing_cards = G.GAME.delrice_imbuing_cards or {}
    for i, v in pairs(G.GAME.delrice_imbuing_cards) do
        if v.ability and v.ability.delrice_imbue_id and v.ability.delrice_imbue_id == id then return v end
    end
end

CrissCross.Developers.cheekyrotter.remove_imbue = function(card, imbuer)
    if not (card and card.crcr_delrice_imbues) then return nil end
    local should_remove = false
    if card and card.crcr_delrice_imbues and not imbuer then
        card.crcr_delrice_imbues = nil
        should_remove = true
    end
    if card and card.crcr_delrice_imbues and imbuer and imbuer.ability and imbuer.ability.delrice_imbue_id then
        card.crcr_delrice_imbues[imbuer.ability.delrice_imbue_id] = nil
        SMODS.calculate_context({crcr_imbue_removed = true, other_card = card, imbuer = imbuer})
    end
    if card.crcr_delrice_imbues == nil or next(card.crcr_delrice_imbues) == nil then
        should_remove = true
    end
    if should_remove == true then
        card:remove_sticker("crcr_delrice_imbued_sticker")
        SMODS.calculate_context({crcr_imbue_fully_removed = true, other_card = card})
    end
end


CrissCross.Developers.cheekyrotter.can_stack = function(joker, card, scalar)
    if not (joker and card) then return false end
    local j_id = joker.ability and joker.ability.delrice_imbue_id
    if not j_id then return false end
    local max_stacks = j_id and joker.ability.max_stacks
    if max_stacks then
        local imbues = card.crcr_delrice_imbues
        if imbues and imbues[j_id] then
            return imbues[j_id] + (scalar or 1) <= max_stacks
        else return true end
    end
    return false
end

-- REMOVING IMBUE JOKERS

local remove_ref = Card.remove
function Card:remove()
    if self.ability and self.ability.delrice_imbued then
        local cards = CrissCross.Developers.cheekyrotter.get_imbued_cards(self)
        for i, v in ipairs(cards) do
            v.crcr_delrice_imbues[self.ability.delrice_imbue_id] = nil
            if next(v.crcr_delrice_imbues) == nil then
                v:remove_sticker("crcr_delrice_imbued_sticker")
            end
        end
    end
    local ret = remove_ref(self)
    return ret
end


-- COPYING CARDS

local copy_ref = copy_card
function copy_card(other, new_card, card_scale, playing_card, strip_edition)
    local ret = copy_ref(other, new_card, card_scale, playing_card, strip_edition)
    if other and other.crcr_delrice_imbues then
        ret.crcr_delrice_imbues = {}
        for k, v in pairs(other.crcr_delrice_imbues) do
            ret.crcr_delrice_imbues[k] = v
        end
    end
    if ret.crcr_delrice_imbues and other and not other.crcr_delrice_imbues then
        ret:remove_sticker("crcr_delrice_imbued_sticker")
        ret.crcr_delrice_imbues = nil
    end
    if other and other.ability and other.ability.delrice_imbued then
        ret.ability.delrice_imbue_id = nil
        local cards = {}
        for i, v in ipairs(G.playing_cards) do
            if CrissCross.Developers.cheekyrotter.is_imbued_by(other, v) then
                table.insert(cards, v)
            end
        end
        ---@diagnostic disable-next-line: param-type-mismatch
        CrissCross.Developers.cheekyrotter.imbue(nil, ret, nil, nil, cards, true)
    end
    return ret
end



-- HOVERING

local hover_ref = Card.hover
function Card:hover()
    local ret = hover_ref(self)
    if self.facing == "back" then return ret end
    local cards = {}
    if self.crcr_delrice_imbues then
        for i, v in pairs(self.crcr_delrice_imbues) do
            local c = CrissCross.Developers.cheekyrotter.get_joker_by_imbue_id(i)
            table.insert(cards, c)
        end
    elseif self.ability and self.ability.delrice_imbued then
        cards = CrissCross.Developers.cheekyrotter.get_imbued_cards(self)
    end
    if next(cards) ~= nil then
        for i, c in ipairs(cards) do
            if c.facing == "front" then
                c.delrice_hovers = c.delrice_hovers or 0
                c.delrice_hovers = (c.delrice_hovers >= 0 and c.delrice_hovers or 0) + 1
                if c.delrice_hovers == 1 then
                    c.delrice_old_scale = c.T.scale
                    c.T.scale = 1.1
                end
            end
        end
    end
    return ret
end


local stop_hover_ref = Card.stop_hover
function Card:stop_hover()
    local cards = {}
    if self.crcr_delrice_imbues then
        for i, v in pairs(self.crcr_delrice_imbues) do
            local c = CrissCross.Developers.cheekyrotter.get_joker_by_imbue_id(i)
            table.insert(cards, c)
        end
    elseif self.ability and self.ability.delrice_imbued then
        cards = CrissCross.Developers.cheekyrotter.get_imbued_cards(self)
    end
    if next(cards) ~= nil then
        for i, c in ipairs(cards) do
            c.delrice_hovers = (c.delrice_hovers or 0) - 1
            if c.delrice_hovers == 0 then c.T.scale = c.delrice_old_scale end
        end
    end
    local ret = stop_hover_ref(self)
    return ret
end


-- the thing that localizes/localises the joker names on the imbue sticker, would need to be hooked
CrissCross.Developers.cheekyrotter.localise_imbue_stacks = function(card, count)
    local text = localize({type = "name_text", set = "Joker", key = card.config.center.key})
    if count ~= 1 then text = text.." X"..count end
    return text
end

-- STICKER FOR PLAYING CARDS

SMODS.Sticker {
    key = "delrice_imbued_sticker",
    atlas = "crcr_delrice_cards",
    pos = {x = 1, y = 0},
    rate = 0,
    badge_colour = G.C.PURPLE,
    loc_vars = function (self, info_queue, card)
        local names = localize({type = "name_text", set = "Joker", key = "j_crcr_delrice_qsr"})..""
        if card and card.crcr_delrice_imbues then
            names = ""
            local _cards = {}
            local counts = {}
            for i, v in pairs(card.crcr_delrice_imbues) do
                local c = CrissCross.Developers.cheekyrotter.get_joker_by_imbue_id(i)
                _cards[#_cards + 1] = c
                counts[#counts + 1] = v
            end

            local len = #_cards
            local name
            if len == 0 or len == nil then
                names = localize({type = "name_text", set = "Joker", key = "j_crcr_delrice_qsr"})..""
            elseif len == 1 then
                names = CrissCross.Developers.cheekyrotter.localise_imbue_stacks(_cards[1], counts[1])..""
            else
                for i, v in ipairs(_cards) do
                    name = CrissCross.Developers.cheekyrotter.localise_imbue_stacks(v, counts[i])
                    names = names..name..(i ~= #_cards and ", " or "")
                end
            end
        end
        return {vars = {names}}
    end
}


-- ATTRIBUTE
SMODS.Attribute {
    key = "crcr_delrice_imbuing"
}

SMODS.Attribute {
    key = "crcr_imbue_stackable"
}

-- SAVING/LOADING
local card_save_ref = Card.save
function Card:save()
    local ret = card_save_ref(self)
    if self.crcr_delrice_imbues then ret.crcr_delrice_imbues = self.crcr_delrice_imbues end
    return ret
end

local card_load_ref = Card.load
function Card:load(cardTable, other_card)
    local ret = card_load_ref(self, cardTable, other_card)
    if cardTable.crcr_delrice_imbues then self.crcr_delrice_imbues = cardTable.crcr_delrice_imbues end
    if cardTable.ability.delrice_imbue_id then
        G.GAME.delrice_imbuing_cards = G.GAME.delrice_imbuing_cards or {}
        G.GAME.delrice_imbuing_cards[cardTable.ability.delrice_imbue_id] = self
    end
    return ret
end
