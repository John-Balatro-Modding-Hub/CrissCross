local removecardarea = CardArea.remove
function CardArea:remove()
    if #CrissCross.KEYS.calc_valid_gateways() > 1 then
    for k, v in pairs(G) do
           if v == self then
               if string.sub(k, 1, 5) == "shop_" then
                   local cardAreaSer = v:save()
                   if cardAreaSer then
                       G["load_"..k] = cardAreaSer
                   end
               end
               break
           end
       end
    end
    return removecardarea(self)
end

local entergateway = G.FUNCS.crisscross_keys_enter_gateway
function G.FUNCS.crisscross_keys_enter_gateway(self)
    if (G.GAME.forced_shop == self.config.ref_table.key)
    and G.GAME.crcr_enabled_mechanics.hats
    and not G.GAME.forgotten_man_encountered
    and (G.consumeables.config.card_limit > #G.consumeables.cards)
    and pseudorandom("Well, there is a CrissCross here.") <= 0.05 then
        self.config.ref_table.prev_shop = self.config.ref_table.shop
        self.config.ref_table.shop = "crisscrossshop_crcr_forgotten"
        G.GAME.forgotten_man_encountered = true
    end
    entergateway(self)
end

function crcr_leave_shops_menu()
    for k, v in pairs(G) do
        if string.sub(k, 1, 10) == "load_shop_" then
            G[k] = nil
        end
    end
    for i, v in ipairs(G.deck.cards) do
        v.ability.crcr_should_be_drawn = false
    end
    G.GAME.crcr_unlocked_shops = nil
    G.GAME.crcr_bonus_booster_cards = G.GAME.crcr_bonus_booster_cards or 0
    G.GAME.crcr_bonus_booster_picks = G.GAME.crcr_bonus_booster_picks or 0
    G.GAME.modifiers.booster_choice_mod = (G.GAME.modifiers.booster_choice_mod or 0) - G.GAME.crcr_bonus_booster_picks
    G.GAME.modifiers.booster_size_mod = (G.GAME.modifiers.booster_size_mod or 0) - G.GAME.crcr_bonus_booster_cards
    G.GAME.crcr_bonus_booster_picks = 0
    G.GAME.crcr_bonus_booster_cards = 0
end

local aligncards = CardArea.align_cards
function CardArea:align_cards()
    if type(self.cards) ~= "table" then return end
    return aligncards(self)
end