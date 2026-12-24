CrissCross.KEYS.Shop{
    key = "shop",
    order = -math.huge, --always show up first
    autogen_gateway = {autogen_key = false, pos = {x = 0, y = 0}},
    update = function(self, dt)
        G.E_MANAGER:add_event(Event({
            trigger = "immediate",
            blockable = true,
            blocking = true,
            func = function()
                G.STATE = G.STATES.SHOP
                G.GAME.crisscross_current_shop = nil
                return true
            end,
        }))
    end
}