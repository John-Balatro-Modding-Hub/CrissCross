-- to whoever is in this file:
--
-- DONT EDIT IT !!
--
-- unless like. ur adding the sprite

-- > oh lol i edited it :3 soz (ghostsalt)

function CrissCross.KEYS.get_gateway_state()
    local valid_gateways = CrissCross.KEYS.calc_valid_gateways()
    if #valid_gateways > 1 then return G.STATES.KEYS_GATEWAY_SELECT
    elseif valid_gateways[1] == "crisscrossgateway_crcr_shop" then return G.STATES.SHOP
    elseif #valid_gateways == 0 then return G.STATES.BLIND_SELECT
    else return G.STATES.KEYS_GATEWAY_SELECT end
end