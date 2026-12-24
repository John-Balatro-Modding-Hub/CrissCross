function CrissCross.KEYS.create_UIBox_used_keys()
  local keys_redeemed = false
  local keys_used = {}
  local area_count = 0
  local voucher_areas = {}
  local voucher_tables = {}
  local voucher_table_rows = {}
  for k, v in ipairs(G.GAME.crisscross_keys) do
    local key = 1 + math.floor((k-0.1)/2)
    keys_used[key] = keys_used[key] or {}
    if (CrissCross.KEYS.Keys or {})[v] then 
      keys_used[key][#keys_used[key]+1] = v
    end
  end
  for k, v in ipairs(keys_used) do 
    if next(v) then
      area_count = area_count + 1
    end
  end
  for k, v in ipairs(keys_used) do 
    if next(v) then
      if #voucher_areas == 5 or #voucher_areas == 10 then 
        table.insert(voucher_table_rows, 
        {n=G.UIT.R, config={align = "cm", padding = 0, no_fill = true}, nodes=voucher_tables}
        )
        voucher_tables = {}
      end
      voucher_areas[#voucher_areas + 1] = CardArea(
      G.ROOM.T.x + 0.2*G.ROOM.T.w/2,G.ROOM.T.h,
      (#v == 1 and 1 or 1.33)*G.CARD_W,
      (area_count >=10 and 0.75 or 1.07)*G.CARD_H, 
      {card_limit = 2, type = 'voucher', highlight_limit = 0})
      for kk, vv in ipairs(v) do 
        local center = G.P_CENTERS[string.gsub(vv, "crisscrosskey", "c")]
        local card = Card(voucher_areas[#voucher_areas].T.x + voucher_areas[#voucher_areas].T.w/2, voucher_areas[#voucher_areas].T.y, G.CARD_W, G.CARD_H, nil, center, {bypass_discovery_center=true,bypass_discovery_ui=true,bypass_lock=true})
        card.ability.order = center.order
        card:start_materialize(nil, silent)
        keys_redeemed = true
        voucher_areas[#voucher_areas]:emplace(card)
      end
      table.insert(voucher_tables, 
      {n=G.UIT.C, config={align = "cm", padding = 0, no_fill = true}, nodes={
        {n=G.UIT.O, config={object = voucher_areas[#voucher_areas]}}
      }}
      )
    end
  end
  table.insert(voucher_table_rows,
          {n=G.UIT.R, config={align = "cm", padding = 0, no_fill = true}, nodes=voucher_tables}
        )

		local number_of_rounds =
			math.max(1, G.GAME.crcr_keys_number_of_rounds or CrissCross.KEYS.config.extra.number_of_rounds or 5)
  local t = keys_redeemed and {n=G.UIT.ROOT, config={align = "cm", colour = G.C.CLEAR}, nodes={
    {n=G.UIT.C, config={align="cm"}, nodes = {
      {n=G.UIT.R, config={align = "cm"}, nodes={
        {n=G.UIT.O, config={object = DynaText({
          string = {localize('ph_crcr_obtain_key_pack_in_1')..localize({type = "name_text", set = "Other", key = CrissCross.KEYS.free_key_pack(false)})..
          localize('ph_crcr_obtain_key_pack_in_2')..(math.max(0, G.GAME.crcr_keys_free_pack_rounds_until))..
          localize('ph_crcr_obtain_key_pack_in_3')..number_of_rounds..
          localize('ph_crcr_obtain_key_pack_in_4')},
          colours = {G.C.UI.TEXT_LIGHT}, bump = true, scale = 0.6
        })}}
      }},
      {n=G.UIT.R, config={align = "cm"}, nodes={
        {n=G.UIT.O, config={object = DynaText({string = {localize('ph_crcr_keys_redeemed')}, colours = {G.C.UI.TEXT_LIGHT}, bump = true, scale = 0.6})}}
      }},
      {n=G.UIT.R, config={align = "cm", minh = 0.5}, nodes={
      }},
      {n=G.UIT.R, config={align = "cm", colour = G.C.BLACK, r = 1, padding = 0.15, emboss = 0.05}, nodes={
        {n=G.UIT.R, config={align = "cm"}, nodes=voucher_table_rows},
      }}
    }}
  }} or 
  {n=G.UIT.ROOT, config={align = "cm", colour = G.C.CLEAR}, nodes={
    {n=G.UIT.C, config={align="cm"}, nodes = {
      {n=G.UIT.R, config={align = "cm"}, nodes={
        {n=G.UIT.O, config={object = DynaText({
          string = {localize('ph_crcr_obtain_key_pack_in_1')..localize({type = "name_text", set = "Other", key = CrissCross.KEYS.free_key_pack(false)})..
          localize('ph_crcr_obtain_key_pack_in_2')..(math.max(0, G.GAME.crcr_keys_free_pack_rounds_until))..
          localize('ph_crcr_obtain_key_pack_in_3')..number_of_rounds..
          localize('ph_crcr_obtain_key_pack_in_4')},
          colours = {G.C.UI.TEXT_LIGHT}, bump = true, scale = 0.6
        })}}
      }},
      {n=G.UIT.R, config={align = "cm"}, nodes={
        {n=G.UIT.O, config={object = DynaText({string = {localize('ph_crcr_no_keys')}, colours = {G.C.UI.TEXT_LIGHT}, bump = true, scale = 0.6})}}
      }}
    }},
  }}
  return t
end

-- remove tab in run_info if mechanic isn't enabled
local orig_create_tabs = create_tabs
function create_tabs(args)
  local keys_index = 0
  for i,v in ipairs(args.tabs) do
    if v.crcr_keys_dont_appear then keys_index = i end
  end
  table.remove(args.tabs, keys_index)
  return orig_create_tabs(args)
end