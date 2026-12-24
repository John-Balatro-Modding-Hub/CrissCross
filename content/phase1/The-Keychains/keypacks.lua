SMODS.Atlas { key = 'keys_packs', path = 'phase1/The-Keychains/packs.png', px = 71, py = 95 }
SMODS.Booster {
  key = 'keys_keypack_normal_1',
  group_key = 'crisscross_keys_keypack',
  kind = 'Key',
  atlas = "keys_packs",
	crcr_credits = {
		art = "AbelSketch",
		code = "Axyraandas",
    team = "The Keychains",
	},
	mechanics = { "keys", },
  pos = { x = 0, y = 0 },
  config = { extra = 2, choose = 1 },
  get_weight = function(self)
    if G.GAME.key_tycoon_redeemed then return self.weight * 2 end
    return self.weight
  end,
  create_card = function(self, card)
    return {
      set = "crcr_keys_consumables",
      area = G.pack_cards,
      skip_materialize = true,
      soulable = true,
      key_append =
      "unique_string_for_rng",
      edition = "e_base"
    }
  end,
}
SMODS.Booster {
  key = 'keys_keypack_normal_2',
  group_key = 'crisscross_keys_keypack',
  kind = 'Key',
  atlas = "keys_packs",
	crcr_credits = {
		art = "AbelSketch",
		code = "Axyraandas",
    team = "The Keychains",
	},
	mechanics = { "keys", },
  pos = { x = 1, y = 0 },
  config = { extra = 2, choose = 1 },
  get_weight = function(self)
    if G.GAME.key_tycoon_redeemed then return self.weight * 2 end
    return self.weight
  end,
  create_card = function(self, card)
    return {
      set = "crcr_keys_consumables",
      area = G.pack_cards,
      skip_materialize = true,
      soulable = true,
      key_append =
      "unique_string_for_rng",
      edition = "e_base"
    }
  end,
}

SMODS.Booster {
  key = 'keys_keypack_jumbo',
  group_key = 'crisscross_keys_keypack',
  kind = 'Key',
  atlas = "keys_packs",
	crcr_credits = {
		art = "AbelSketch",
		code = "Axyraandas",
    team = "The Keychains",
	},
	mechanics = { "keys", },
  pos = { x = 2, y = 0 },
  config = { extra = 4, choose = 1 },
  get_weight = function(self)
    if G.GAME.key_tycoon_redeemed then return self.weight * 2 end
    return self.weight
  end,
  create_card = function(self, card)
    return {
      set = "crcr_keys_consumables",
      area = G.pack_cards,
      skip_materialize = true,
      soulable = true,
      key_append =
      "unique_string_for_rng",
      edition = "e_base"
    }
  end,
}

SMODS.Booster {
  key = 'keys_keypack_mega',
  group_key = 'crisscross_keys_keypack',
  kind = 'Key',
  atlas = "keys_packs",
	crcr_credits = {
		art = "AbelSketch",
		code = "Axyraandas",
    team = "The Keychains",
	},
	mechanics = { "keys", },
  pos = { x = 3, y = 0 },
  config = { extra = 4, choose = 2 },
  get_weight = function(self)
    if G.GAME.key_tycoon_redeemed then return self.weight * 2 end
    return self.weight
  end,
  create_card = function(self, card)
    return {
      set = "crcr_keys_consumables",
      area = G.pack_cards,
      skip_materialize = true,
      soulable = true,
      key_append =
      "unique_string_for_rng",
      edition = "e_base"
    }
  end,
}

-- Checks for voucher redemptions, adjusts filter function accordingly
-- Returns a string
CrissCross.KEYS.free_key_pack = function(advance_rng)
  if G.GAME.key_chain_redeemed then
    return 'p_crcr_keys_keypack_mega'
  elseif G.GAME.spare_keys_redeemed then
    return 'p_crcr_keys_keypack_jumbo'
  elseif not G.GAME.spare_keys_redeemed then
    if advance_rng then return 'p_crcr_keys_keypack_normal_'..pseudorandom("crcr_keys_keypack_type", 1, 2) else return "p_crcr_keys_keypack_normal_1" end
  end

  -- fallback, random Arcana pack or basic vanilla Arcana pack
  return SMODS.poll_object({
    type = "Booster",
    guaranteed = true,
    allow_duplicates = true,
    filter = function(pool)
      local all_unavailable = true
      for i, v in ipairs(pool) do
        local center = G.P_CENTERS[v.key]
        if center.kind ~= 'Arcana' then
          v.key = 'UNAVAILABLE'
        else
          all_unavailable = false
        end
      end

      if all_unavailable then
        pool[#pool + 1] = { key = 'p_arcana_normal_1', type = 'Booster' }
      end
      return pool
    end,
  })
end
