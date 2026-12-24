SMODS.Atlas { key = 'keys_vouchers', path = 'phase1/The-Keychains/vouchers.png', px = 71, py = 95 }
SMODS.Voucher {
  key = 'keys_sparekeys',
  atlas = "keys_vouchers",
  pos = { x = 0, y = 0 },
  redeem = function(self, voucher)
    G.GAME.spare_keys_redeemed = true
  end,
  unredeem = function(self, voucher)
    G.GAME.spare_keys_redeemed = nil
  end,
	mechanics = { "keys", },
	crcr_credits = {
		art = "Inkyst",
		code = "Axyraandas",
    team = "The Keychains",
	},
}

SMODS.Voucher {
  key = 'keys_keychain',
  requires = { 'keys_sparekeys' },
  atlas = "keys_vouchers",
  pos = { x = 0, y = 1 },
  redeem = function(self, voucher)
    G.GAME.key_chain_redeemed = true
  end,
  unredeem = function(self, voucher)
    G.GAME.key_chain_redeemed = nil
  end,
	mechanics = { "keys", },
	crcr_credits = {
		art = "Inkyst",
		code = "Axyraandas",
    team = "The Keychains",
	},
}

SMODS.Voucher {
  key = 'keys_keymerchant',
  atlas = "keys_vouchers",
  pos = { x = 1, y = 0 },
  redeem = function(self, voucher)
    G.GAME.key_merchant_redeemed = true
  end,
  unredeem = function(self, voucher)
    G.GAME.key_merchant_redeemed = nil
  end,
	mechanics = { "keys", },
	crcr_credits = {
		art = "Inkyst",
		code = "Axyraandas",
    team = "The Keychains",
	},
}

SMODS.Voucher {
  key = 'keys_keytycoon',
  requires = { 'keys_keymerchant' },
  atlas = "keys_vouchers",
  pos = { x = 1, y = 1 },
  redeem = function(self, voucher)
    G.GAME.key_tycoon_redeemed = true
  end,
  unredeem = function(self, voucher)
    G.GAME.key_tycoon_redeemed = nil
  end,
	mechanics = { "keys", },
	crcr_credits = {
		art = "Inkyst",
		code = "Axyraandas",
    team = "The Keychains",
	},
}

SMODS.Voucher {
  key = 'keys_dimensionalseam',
  atlas = "keys_vouchers",
  pos = { x = 2, y = 0 },
  redeem = function(self, voucher)
    G.GAME.key_seam_redeemed = true
    G.GAME.crcr_keys_number_of_rounds = (G.GAME.crcr_keys_number_of_rounds or 5) - 1
    G.GAME.crcr_keys_free_pack_rounds_until = (G.GAME.crcr_keys_free_pack_rounds_until or 5) - 1
  end,
  unredeem = function(self, voucher)
    G.GAME.key_seam_redeemed = nil
    G.GAME.crcr_keys_number_of_rounds = (G.GAME.crcr_keys_number_of_rounds or 5) + 1
    G.GAME.crcr_keys_free_pack_rounds_until = (G.GAME.crcr_keys_free_pack_rounds_until or 5) + 1
  end,
	mechanics = { "keys", },
	crcr_credits = {
		art = "Inkyst",
		code = "Axyraandas",
    team = "The Keychains",
	},
}

SMODS.Voucher {
  key = 'keys_dimensionaltear',
  requires = { 'v_keys_dimensionalseam' },
  atlas = "keys_vouchers",
  pos = { x = 2, y = 1 },
  redeem = function(self, voucher)
    G.GAME.key_tear_redeemed = true
    G.GAME.crcr_keys_number_of_rounds = (G.GAME.crcr_keys_number_of_rounds or 4) - 1
    G.GAME.crcr_keys_free_pack_rounds_until = (G.GAME.crcr_keys_free_pack_rounds_until or 5) - 1
  end,
  unredeem = function(self, voucher)
    G.GAME.key_tear_redeemed = nil
    G.GAME.crcr_keys_number_of_rounds = (G.GAME.crcr_keys_number_of_rounds or 4) + 1
    G.GAME.crcr_keys_free_pack_rounds_until = (G.GAME.crcr_keys_free_pack_rounds_until or 5) + 1
  end,
	mechanics = { "keys", },
	crcr_credits = {
		art = "Inkyst",
		code = "Axyraandas",
    team = "The Keychains",
	},
}
