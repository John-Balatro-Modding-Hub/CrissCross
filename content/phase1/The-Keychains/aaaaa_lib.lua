SMODS.Atlas { key = 'keys_credits', path = 'phase1/The-Keychains/credits.png', px = 71, py = 95 }

SMODS.Gradient{
    key = "keychains_phase_one",
    colours =  {
      HEX("77269B"),
      HEX("418A83"),
      HEX("FFFFFF"),
      HEX("189BCC"),
    },
    cycle = 10,
    interpolation = 'trig'
}

SMODS.Gradient{
    key = "keychains_phase_two",
    colours =  {
      HEX("77269B"),
      HEX("418A83"),
      HEX("FFFFFF"),
      HEX("189BCC"),
      HEX("F59BAD"),
      HEX("F8EADC"),
      HEX("FFD995"),
      HEX("D66B1C"),
      HEX("F8EADC"),
      HEX("D0D0D0")
    },
    cycle = 10,
    interpolation = 'trig'
}

CrissCross.Team {
  name = "The Keychains",
  -- colour = G.C.GOLD,
  -- colour = SMODS.Gradients["crcr_keychains"],
}

-- #region Team
CrissCross.Developer {
  name = "UnusedParadox",
  colour = HEX("77269B"),
  atlas = "crcr_keys_credits",
  pos = { x = 0, y = 0 },
  team = "The Keychains",
  click = function(self)
    --stupid jank bullshit
    local thunk = G.localization.descriptions.CrissCross.dev_UnusedParadox
    G.localization.descriptions.CrissCross.dev_UnusedParadox = G.localization.descriptions.CrissCross.dev_UnusedParadox_next
    G.localization.descriptions.CrissCross.dev_UnusedParadox_next = G.localization.descriptions.CrissCross.dev_UnusedParadox_next_next
    G.localization.descriptions.CrissCross.dev_UnusedParadox_next_next = G.localization.descriptions.CrissCross.dev_UnusedParadox_next_next_next
    G.localization.descriptions.CrissCross.dev_UnusedParadox_next_next_next = thunk
  end
}

SMODS.DynaTextEffect{
	key = "keys_axygradient",
	func = function(dynatext, index, letter)
		local t = (G.TIMERS.REAL*3.75 + index) * 0.5
		letter.colour = mix_colours(HEX("46b8f8"), HEX("418A83"), math.sin(t) * math.pi/5)
    letter.r = math.sin((G.TIMERS.REAL + index)*1.9443) * math.pi / 2
	end
}

CrissCross.Developer {
  name = "Axyraandas",
  colour = HEX("418A83"),
  atlas = "crcr_keys_credits",
  pos = { x = 1, y = 0 },
  team = "The Keychains",
  click = function()
    play_sound('crcr_artrush_crank')
    love.system.openURL("https://thunderstore.io/c/balatro/p/Bwehlition/Berrys_Legendaries")
  end,
}
CrissCross.Developer {
  name = "Inkyst",
  colour = HEX("189BCC"),
  atlas = "crcr_keys_credits",
  pos = { x = 2, y = 0 },
  team = "The Keychains",
}
CrissCross.Developer {
  name = "AbelSketch",
  colour = HEX("FFFFFF"),
  atlas = "crcr_keys_credits",
  pos = { x = 3, y = 0 },
  team = "The Keychains",
  click = function(self)
    -- change sprites
    local pos = self.children.center.sprite_pos
    self.children.center:set_sprite_pos({x=pos.x,y=1-pos.y})
    if self.children.crcr_floating_sprite then
      local pos2 = self.children.crcr_floating_sprite.sprite_pos
      self.children.crcr_floating_sprite:set_sprite_pos({x=pos2.x,y=1-pos2.y})
    end

    -- change text, solution from UnusedParadox
    G.localization.descriptions.CrissCross.dev_AbelSketch, G.localization.descriptions.CrissCross.dev_AbelSketch_flipped = G.localization.descriptions.CrissCross.dev_AbelSketch_flipped, G.localization.descriptions.CrissCross.dev_AbelSketch
  end
}
-- #endregion

SMODS.Atlas { key = 'keys_mechanic', path = 'phase1/The-Keychains/mechanic.png', px = 71, py = 95 }
CrissCross.Mechanic {
  key = "keys",
  atlas = "keys_mechanic",
  colour = G.C.GOLD, -- maybe replace later? or this is good idk
  pos = { x = 0, y = 0 },
  crcr_credits = {
    art = { "Inkyst", "AbelSketch" },
    code = { "UnusedParadox", "Axyraandas" },
    team = "The Keychains"
  },
  enable = function(run_start)
    G.GAME.crcr_keys_free_pack_rounds_until = math.max(1, G.GAME.crcr_keys_number_of_rounds or CrissCross.KEYS.config.extra.number_of_rounds or 5)
  end
}
CrissCross.KEYS = {}
-- Initialize table to store keys
CrissCross.init_keys = function(game)
  game.crisscross_keys = game.crisscross_keys or {}
  game.crisscross_unique_keys = game.crisscross_unique_keys or {}
  game.crisscross_keys_consumed = game.crisscross_keys_consumed or 0
  game.crisscross_current_shop = game.crisscross_current_shop or nil -- nil when not in a shop. Otherwise is the key of the current shop.
  -- Vanilla shop is an exception and is handled with the vanilla shop logic. G.GAME.crisscross_current_shop will be nil in the vanilla shop, and the state will be G.STATES.SHOP
  game.crcr_not_reroll_cost = game.crcr_not_reroll_cost or 69420 --fallback value in case it isn't set properly by the current shop. Used for reroll effects that shouldn't count as rerolls.
  game.crcr_not_reroll_cost_b = game.crcr_not_reroll_cost_b or 42069 --same as above. used for secondary reroll effects that shouldn't count
  game.crcr_bonus_booster_picks = game.crcr_bonus_booster_picks or 0 --temporary bonus to amount of cards you can pick in pack
  game.crcr_bonus_booster_cards = game.crcr_bonus_booster_cards or 0 -- temporary bonus to amount of cards in pack

  game.crcr_thief_effects_waiting = game.crcr_thief_effects_waiting or 0 -- for thief
  game.crcr_thief_effects_executed = game.crcr_thief_effects_executed or 0
end
-- States
G.STATES.KEYS_GATEWAY_SELECT = 404914507
G.STATES.KEYS_CUSTOM_SHOP = 262174312
-- Shops automatically generate Gateways, Gateways automatically generate Keys.
-- Don't reorder these. No reason to directly create gateways or keys, but you can if you want to.

CrissCross.KEYS.Shops = {}
CrissCross.KEYS.Shop = SMODS.GameObject:extend {
  obj_table = CrissCross.KEYS.Shops,
  obj_buffer = {},
  class_prefix = "crisscrossshop",
  inject = function(self)
    --autocreate gateways. set to a table to overwrite parameters
    if self.autogen_gateway and not self.gateway_generated then
      SMODS.current_mod = CrissCross
      local gateway_args = {
        key = self.original_key,
        atlas = "keys_gateways",
        autogen_key = true,
        mechanics = self.mechanics,
        crcr_credits = self.crcr_credits,
        order = self.order
      }
      gateway_args.shop = "crisscrossshop_" .. SMODS.current_mod.prefix .. "_" .. self.original_key
      if type(self.autogen_gateway) == "table" then
        SMODS.current_mod = gateway_args.mod or SMODS.current_mod -- crossmod :)
        gateway_args = SMODS.merge_defaults(self.autogen_gateway, gateway_args)
        gateway_args.mod = nil
      end
      local autogenned_gateway = CrissCross.KEYS.Gateway:__call(gateway_args)
      if autogenned_gateway._discovered_unlocked_overwritten then
          autogenned_gateway.discovered, autogenned_gateway.unlocked = autogenned_gateway._d, autogenned_gateway._u
          autogenned_gateway._discovered_unlocked_overwritten = false
      else
          SMODS._save_d_u(autogenned_gateway)
      end
      autogenned_gateway:inject()
      autogenned_gateway:process_loc_text()
      self.gateway_generated = true
      SMODS.current_mod = nil
    end
  end,
}

SMODS.Atlas { key = 'keys_gateways', path = 'phase1/The-Keychains/gateways.png', px = 128, py = 128 }
CrissCross.KEYS.Gateways = {}
CrissCross.KEYS.Gateway = SMODS.GameObject:extend {
  obj_table = CrissCross.KEYS.Gateways,
  obj_buffer = {},
  class_prefix = "crisscrossgateway",
  inject = function(self)
    --autocreate keys. set to a table to overwrite parameters
    if self.autogen_key and not self.key_generated then
      SMODS.current_mod = CrissCross
      local key_args = {
        key = self.original_key,
        atlas = "keys_keys",
        pos = self.pos,
        crcr_gateway = self.key,
        mechanics = self.mechanics,
        crcr_credits = self.crcr_credits,
        compatible_gateways = function(self)
          return { [1] = "crisscrossgateway_" .. self.mod.prefix .. "_" .. self.original_key }
        end,
        autogen_consumable = true,
        order = self.order
      }
      if type(self.autogen_key) == "table" then
        key_args = SMODS.merge_defaults(self.autogen_key, key_args)
        SMODS.current_mod = key_args.mod or SMODS.current_mod -- crossmod :)
        key_args.mod = nil
      end
      local autogenned_key = CrissCross.KEYS.Key:__call(key_args)
      if autogenned_key._discovered_unlocked_overwritten then
          autogenned_key.discovered, autogenned_key.unlocked = autogenned_key._d, autogenned_key._u
          autogenned_key._discovered_unlocked_overwritten = false
      else
          SMODS._save_d_u(autogenned_key)
      end
      autogenned_key:inject()
      autogenned_key:process_loc_text()
      self.key_generated = true
      SMODS.current_mod = nil
    end
  end,
}

SMODS.Atlas { key = 'keys_keys', path = 'phase1/The-Keychains/keys.png', px = 71, py = 95 }
CrissCross.KEYS.Keys = {}
CrissCross.KEYS.Key = SMODS.Center:extend {
  obj_table = CrissCross.KEYS.Keys,
  obj_buffer = {},
  class_prefix = "crisscrosskey",
  usage_priority = 0,
  inject = function(self)
    --autocreate consumables. set to a table to overwrite parameters
    if self.autogen_consumable and not self.consumable_generated then
      SMODS.current_mod = CrissCross
      local consumable_args = {
        key = self.original_key,
        atlas = "keys_keys_consumables",
        pos = self.pos,
        set = "crcr_keys_consumables",
        config = {extra = {gateway_key = self.crcr_gateway, key_key = self.key, loc_desc_key = self.config and self.config.loc_desc_key}},
      	mechanics = self.mechanics or {},
        crcr_credits = self.crcr_credits,
        use = function(self, card, area, copier)
          if card.config.center.key == "c_crcr_keys_dice_key" then
            G.GAME.crcr_extra_dice_shops = (G.GAME.crcr_extra_dice_shops or 0) + 1
          end
          G.GAME.crisscross_keys = G.GAME.crisscross_keys or {}
          table.insert(G.GAME.crisscross_keys, card.ability.extra.key_key)
          table.sort(G.GAME.crisscross_keys, function(a, b)
            return CrissCross.KEYS.Keys[a].order < CrissCross.KEYS.Keys[b].order
          end)
          
          local unique = true
          for _,v in ipairs(G.GAME.crisscross_unique_keys) do
            if v == card.ability.extra.key_key then unique = false; break end
          end
          if unique then table.insert(G.GAME.crisscross_unique_keys, card.ability.extra.key_key) end
        end,
        loc_vars = function(self,info_queue,card)
        	return {vars = {localize({type = "name_text", set = "CrissCross_Keys", key = card.ability.extra.key_key}),
            localize({type = "name_text", set = "CrissCross_Gateways", key = card.ability.extra.gateway_key})}, key = card.ability.extra.loc_desc_key or "c_crcr_keys_key_consumable_generic"}
        end,
        can_use = function(self, card)
            return true
        end,
        order = self.order
      }
      if type(self.autogen_consumable) == "table" then
        consumable_args = SMODS.merge_defaults(self.autogen_consumable, consumable_args)
        SMODS.current_mod = consumable_args.mod or SMODS.current_mod -- crossmod :)
        consumable_args.mod = nil
      end
      consumable_args.mechanics[#consumable_args.mechanics+1] = "keys"
      if consumable_args.set == "Spectral" then print("Creation") end
      local autogenned_consumable = SMODS.Consumable:__call(consumable_args)
      if autogenned_consumable._discovered_unlocked_overwritten then
          autogenned_consumable.discovered, autogenned_consumable.unlocked = autogenned_consumable._d, autogenned_consumable._u
          autogenned_consumable._discovered_unlocked_overwritten = false
      else
          SMODS._save_d_u(autogenned_consumable)
      end
      if not self.no_collection == true then
        autogenned_consumable:inject()
      end
      autogenned_consumable:process_loc_text()
      self.consumable_generated = true
      SMODS.current_mod = nil
    end
  end,
  add_to_deck = function(self, card, from_debuff)
    if not from_debuff then
      G.GAME.crisscross_keys = G.GAME.crisscross_keys or {}
      table.insert(G.GAME.crisscross_keys, card.config.center_key)
      table.sort(G.GAME.crisscross_keys, function(a, b)
        return G.P_CENTERS[a].order < G.P_CENTERS[b].order
      end)

      local unique = true
      for _,v in ipairs(G.GAME.crisscross_unique_keys) do
        if v == card.ability.extra.key_key then unique = false; break end
      end
      if unique then table.insert(G.GAME.crisscross_unique_keys, card.ability.extra.key_key) end
    end
  end,
  remove_from_deck = function(self, card, from_debuff)
    if not from_debuff then
      for i, v in ipairs(G.GAME.crisscross_keys) do
        if v == self.config.center_key then
          table.remove(G.GAME.crisscross_keys, i)
          break
        end
      end

      for i,v in ipairs(G.GAME.crisscross_unique_keys) do
        if v == self.config.center_key then
          table.remove(G.GAME.crisscross_unique_keys, i)
          break
        end
      end
    end
  end,

}

SMODS.Atlas { key = 'keys_keys_consumables', path = 'phase1/The-Keychains/keys_consumable.png', px = 71, py = 95 }
SMODS.ConsumableType {
    key = 'crcr_keys_consumables',
    primary_colour = HEX('424e54'),
    secondary_colour = HEX('e4ab6d'),
    collection_rows = { 5, 5 },
    weight = 2,
    default = 'c_crcr_tarot_reading',
    get_weight = function(self, weight)
      if G.GAME.key_tycoon_redeemed then return self.weight * 2 end
      if G.GAME.key_merchant_redeemed then return self.weight end
      return 0
    end
}

--#region Gateway select
local upd = Game.update
function Game:update(dt)
  upd(self, dt)
  if self.STATE == self.STATES.KEYS_GATEWAY_SELECT then
    self:crisscross_keys_update_gateway_select(dt)
  end
  if self.STATE == self.STATES.KEYS_CUSTOM_SHOP then
    CrissCross.KEYS.Shops[G.GAME.crisscross_current_shop]:update(dt)
  end
end

function G.UIDEF.crisscross_keys_gateway_select()
  --#region shop sign
  local shop_sign = SMODS.create_sprite(0, 0, 4.4, 2.2, 'crcr_ShopSigns', {x = 0, y = 8})
  shop_sign:define_draw_steps({
    { shader = 'dissolve', shadow_height = 0.05 },
    { shader = 'dissolve' }
  })
  G.GATEWAY_SELECT_SIGN = UIBox {
    definition =
    { n = G.UIT.ROOT, config = { colour = G.C.DYN_UI.MAIN, emboss = 0.05, align = 'cm', r = 0.1, padding = 0.1 }, nodes = {
      { n = G.UIT.R, config = { align = "cm", padding = 0.1, minw = 4.72, minh = 3.1, colour = G.C.DYN_UI.DARK, r = 0.1 }, nodes = {
        { n = G.UIT.R, config = { align = "cm" }, nodes = {
          { n = G.UIT.O, config = { object = shop_sign } }
        } },
        { n = G.UIT.R, config = { align = "cm" }, nodes = {
          { n = G.UIT.O, config = { object = DynaText({ string = { localize('ph_keys_enter_gateway') }, colours = { lighten(G.C.GOLD, 0.3) }, shadow = true, rotate = true, float = true, bump = true, scale = 0.5, spacing = 1, pop_in = 1.5, maxw = 4.3 }) } }
        } },
      } },
    } },
    config = {
      align = "cm",
      offset = { x = 0, y = -15 },
      major = G.HUD:get_UIE_by_ID('row_blind'),
      bond = 'Weak'
    }
  }
  G.E_MANAGER:add_event(Event({
    trigger = 'immediate',
    func = (function()
      G.GATEWAY_SELECT_SIGN.alignment.offset.y = 0
      return true
    end)
  }))
  --#endregion

  local gateway_node = function(gateway)
    local _size = 4
    local w = gateway.atlas and _size or 71 / 95 * _size
    local sprite = SMODS.create_sprite(0, 0, w, _size, gateway.atlas, gateway.pos)

    local ret = {
      n = G.UIT.C,
      config = { align = 'tl', key = gateway.key, minh = 1.4 },
      nodes = {
        {
          n = G.UIT.R,
          config = { align = "cm", padding = 0.25 },
          nodes = {
            {
              n = G.UIT.C,
              config = { align = 'cm' },
              nodes = {
                {
                  n = G.UIT.R,
                  config = { align = 'cm', minw = _size },
                  nodes = {
                    { n = G.UIT.O, config = { object = sprite, sprite = sprite } },
                  }
                }
              }
            },
            {
              n = G.UIT.C,
              config = { align = 'bl' },
              nodes = {
                {
                  n = G.UIT.R,
                  config = { ralign = 'cl' },
                  nodes = {
                    --{n=G.UIT.O, config={object = DynaText({scalme = 0.4, maxw = 0.4, string = {{ref_table = G.GAME.fac_bait_shop_items[key], ref_value = 'amt', prefix = 'X'}}, colours = {G.C.UI.TEXT_LIGHT}, shadow = true})}},
                  }
                }
              }
            }
          }
        },
        {
          n = G.UIT.R,
          config = { align = "cm", minw = 5, minh = 0.9, maxw = 5, maxh = 0.9, r = 0.15, colour = G.C.GREEN, button = 'crisscross_keys_enter_gateway', hover = true, shadow = true, ref_table = gateway },
          nodes = {
            {
              n = G.UIT.C,
              config = { align = "cm", padding = 0.07, maxw = 3.9, maxh = 0.9, focus_args = { button = 'x', orientation = 'cr' }, func = 'set_button_pip' },
              nodes = {
                {
                  n = G.UIT.R,
                  config = { align = "cm", maxw = 3.9, maxh = 0.6 },
                  nodes = {
                    { n = G.UIT.T, config = { maxw = 3.9, maxh = 0.6, text = localize({ type = "name_text", set = "CrissCross_Gateways", key = gateway.key }), scale = 0.6, colour = G.C.WHITE, shadow = true } },
                  }
                }
              }
            }
          }
        },
      }
    }
    return ret
  end

  local gateways = {}
  for i, gateway in ipairs(CrissCross.KEYS.calc_valid_gateways()) do
    local row_node = gateways[math.ceil(i / 2)]
    if not row_node then
      gateways[math.ceil(i / 2)] = { n = G.UIT.R, config = { align = 'cl', padding = 0.1 }, nodes = {} }
      row_node = gateways[math.ceil(i / 2)]
    end
    table.insert(gateways[math.ceil(i / 2)].nodes, gateway_node(CrissCross.KEYS.Gateways[gateway]))
  end
  local t = {
    n = G.UIT.ROOT,
    config = { align = 'cl', colour = G.C.CLEAR },
    nodes = {
      {
        n = G.UIT.R,
        config = { padding = 0.1, align = "cm" },
        nodes = {
          {
            n = G.UIT.C,
            config = { id = "crcr_end_shopping_button", align = "cm", minw = 5, minh = 1, r = 0.15, colour = G.C.RED, one_press = true, button = "crcr_end_shopping", hover = true, shadow = true },
            nodes = {
              {
                n = G.UIT.R,
                config = { align = "cm", padding = 0.07, focus_args = { button = "y", orientation = "cr" }, func = "set_button_pip" },
                nodes = {
                  { n = G.UIT.T, config = { text = localize("b_next_round_whole"), scale = 0.6, colour = G.C.WHITE, shadow = true } }
                }
              }
            }
          }
        }
      },
      UIBox_dyn_container({
        {
          n = G.UIT.C,
          config = { align = "tl", padding = 0.1, emboss = 0.05, r = 0.1, minh = 7.6, colour = G.C.DYN_UI.BOSS_MAIN },
          nodes = {
            {
              n = G.UIT.R,
              config = { align = "cm", padding = 0.05 },
              nodes = {
                {
                  n = G.UIT.C,
                  config = { align = "cm", padding = 0.1 },
                  nodes = {
                    {
                      n = G.UIT.R,
                      config = { align = "cr", padding = 0.1 },
                      nodes = {
                        --things go here
                        CrissCross.KEYS.gateway_scrollbar(gateways)
                      }
                    }
                  }
                },
              }
            },
          }
        },

      }, false)
    }
  }
  return t
end

function G.FUNCS.crcr_end_shopping(e)
  stop_use()
  G.CONTROLLER.locks.crcr_end_shopping = true
  if G.gateway_select then
    crcr_leave_shops_menu()
    SMODS.calculate_context({ending_shop = true})
    G.E_MANAGER:add_event(Event({
      trigger = "immediate",
      func = function()
        G.gateway_select.alignment.offset.y = G.ROOM.T.y + 29
        G.GATEWAY_SELECT_SIGN.alignment.offset.y = -15
        return true
      end
    })) 
    G.E_MANAGER:add_event(Event({
      trigger = "after",
      delay = 0.5,
      func = function()
        G.gateway_select:remove()
        G.gateway_select = nil
        G.GATEWAY_SELECT_SIGN:remove()
        G.GATEWAY_SELECT_SIGN = nil
        G.STATE_COMPLETE = false
        G.STATE = G.STATES.BLIND_SELECT
        G.GAME.crcr_unlocked_shops = nil
        G.CONTROLLER.locks.crcr_end_shopping = nil
        return true
      end
    }))
  end
end

G.FUNCS.toggle_shop_from_gateway = function(e)
  stop_use()
  G.CONTROLLER.locks.toggle_shop_from_gateway = true
  if G.shop then
    local gateways = #CrissCross.KEYS.calc_valid_gateways()
    if gateways <= 1 then
      SMODS.calculate_context({ending_shop = true})
    end
    G.E_MANAGER:add_event(Event({
      trigger = 'immediate',
      func = function()
        G.shop.alignment.offset.y = G.ROOM.T.y + 29
        G.SHOP_SIGN.alignment.offset.y = -15
        return true
      end
    })) 
    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.5,
      func = function()
        G.shop:remove()
        G.shop = nil
        G.SHOP_SIGN:remove()
        G.SHOP_SIGN = nil
        G.STATE_COMPLETE = false
        if gateways > 1 then
          G.STATE = G.STATES.KEYS_GATEWAY_SELECT
        else
          G.STATE = G.STATES.BLIND_SELECT
          G.GAME.crcr_unlocked_shops = nil
        end
        G.CONTROLLER.locks.toggle_shop_from_gateway = nil
        return true
      end
    }))
  end
end

SMODS.Sound {
  key = "unlock_gateway",
  path = "The-Keychains/crcr_unlock_gateway.ogg"
}

function G.FUNCS.crisscross_keys_enter_gateway(self)
  G.CONTROLLER.locks.crisscross_keys_enter_gateway = true
  local unlocked_already = false
  if G.GAME.crcr_unlocked_shops then
    for _, v in ipairs(G.GAME.crcr_unlocked_shops) do
      if v == self.config.ref_table.shop then
        unlocked_already = true
        break
      end
    end
  end

  local lost_key = -1
  local removed_key
  if not unlocked_already then
    local is_thieves = false
    for i, joker in ipairs(G.jokers.cards) do
      if (joker:calculate_joker({ crcr_is_thief = true }) or {}).yes then
        is_thieves = true
        break
      end
    end
    if not G.GAME.forced_shop and not (self.config.ref_table.key == "crisscrossgateway_crcr_shop" and not is_thieves) then
      local priority = -math.huge
      for i, v in ipairs(G.GAME.crisscross_keys) do
        local key = CrissCross.KEYS.Keys[v]
        local gateways = key:compatible_gateways()
        for _, vv in ipairs(gateways) do
          if vv == self.config.ref_table.key and key.usage_priority > priority then
            lost_key = i
            priority = key.usage_priority
          end
        end
      end
      removed_key = table.remove(G.GAME.crisscross_keys, lost_key)
      local final_key = true
      for i, v in ipairs(G.GAME.crisscross_keys) do
        if v == removed_key then
          final_key = false
          break
        end
      end
      if final_key then
        for i, v in ipairs(G.GAME.crisscross_unique_keys) do
          if v == removed_key then
            table.remove(G.GAME.crisscross_unique_keys, i)
            break
          end
        end
      end
      if lost_key ~= -1 then SMODS.calculate_context({ crcr_key_consumed = true }) end
    end
    if not G.GAME.crcr_unlocked_shops then G.GAME.crcr_unlocked_shops = {} end
    if removed_key == "crisscrosskey_crcr_keys_skeleton_key" then
      G.GAME.crcr_unlocked_shops = {}
      for k, v in pairs(CrissCross.KEYS.Shops) do
        G.GAME.crcr_unlocked_shops[#G.GAME.crcr_unlocked_shops + 1] = k
      end
    else
      G.GAME.crcr_unlocked_shops[#G.GAME.crcr_unlocked_shops + 1] = self.config.ref_table.shop
    end
  end
  
  G.E_MANAGER:add_event(Event({
    trigger = "immediate",
    func = function()
      G.GAME.crisscross_current_shop = self.config.ref_table.shop
      G.gateway_select.alignment.offset.y = G.ROOM.T.y + 29
      G.GATEWAY_SELECT_SIGN.alignment.offset.y = -15
      if self.config.ref_table.prev_shop then
        self.config.ref_table.shop = self.config.ref_table.prev_shop
        self.config.ref_table.prev_shop = nil
      end
      save_run()
      return true
    end
  }))

  if removed_key then
    local removed_key_key = G.P_CENTERS[string.gsub(removed_key, "crisscrosskey", "c")].key
    local showcase_key = SMODS.create_card { key = removed_key_key, area = G.discard, skip_materialize = true }
    G.E_MANAGER:add_event(Event({
      trigger = "after",
      delay = 1,
      func = function()
        G.play:emplace(showcase_key)
        return true
      end
    }))

    G.E_MANAGER:add_event(Event({
      trigger = "after",
      delay = 0.5,
      func = function()
        showcase_key:juice_up(0.3, 0.3)
        play_sound("crcr_unlock_gateway", 1, 0.7)
        return true
      end
    }))

    G.E_MANAGER:add_event(Event({
      trigger = "after",
      delay = 0.5,
      func = function()
        SMODS.destroy_cards(showcase_key)
        return true
      end
    }))
  end

  G.E_MANAGER:add_event(Event({
    trigger = "after",
    delay = 0.5,
    func = function()
      G.gateway_select:remove()
      G.gateway_select = nil
      G.GATEWAY_SELECT_SIGN:remove()
      G.GATEWAY_SELECT_SIGN = nil
      G.STATE_COMPLETE = false
      G.STATE = G.STATES.KEYS_CUSTOM_SHOP
      G.CONTROLLER.locks.crisscross_keys_enter_gateway = nil
      return true
    end
  }))
end

function CrissCross.KEYS.calc_valid_gateways() -- return numerically indexed table of enterable gateway keys
  if not G.GAME then return 1 end
  --#region debug
  if CrissCross.KEYS.Debug.AllShopsAllowed then
    local ret = {}
    for k, _ in pairs(CrissCross.KEYS.Gateways) do
      ret[#ret + 1] = k
    end
    table.sort(ret, function(a, b) return CrissCross.KEYS.Gateways[a].order < CrissCross.KEYS.Gateways[b].order end)
    return ret
  end
  --#endregion
  local already_opened = {}
  local ret = {}
  if G.GAME.crisscross_keys then
    for _, v in ipairs(G.GAME.crisscross_keys) do
      local gateways = CrissCross.KEYS.Keys[v]:compatible_gateways()
      for __, vv in ipairs(gateways) do
        if not already_opened[vv] then
          already_opened[vv] = true
          ret[#ret + 1] = vv
        end
      end
    end
  end
  if G.GAME.crcr_unlocked_shops then
    for _, v in ipairs(G.GAME.crcr_unlocked_shops) do
      local autogen = CrissCross.KEYS.Shops[v].autogen_gateway
      if autogen then
        local k = autogen.key
        if not already_opened[k] then
          already_opened[k] = true
          ret[#ret + 1] = k
        end
      end
    end
  end
  local is_thieves = false
  if G.jokers and G.jokers.cards then
    for i, joker in ipairs(G.jokers.cards) do
      if (joker:calculate_joker({ crcr_is_thief = true }) or {}).yes then
        is_thieves = true
        break
      end
    end
  end
  -- Skeleton Key beats Window Shopping
  if (not already_opened.crisscrossgateway_crcr_shop) and not is_thieves and not G.GAME.crcr_shop_ban then ret[#ret + 1] = "crisscrossgateway_crcr_shop" end
  local new_ret = {}
  for _, v in ipairs(ret) do
    if v ~= "crisscrossgateway_crcr_shop" or not next(G.GAME.crcr_unlocked_shops or {}) then new_ret[#new_ret + 1] = v end
  end
  table.sort(new_ret, function(a, b) return CrissCross.KEYS.Gateways[a].order < CrissCross.KEYS.Gateways[b].order end)
  return new_ret
end

function CrissCross.KEYS.gateway_scrollbar(shop_rows) --mostly from fac ui
  local box = nil
  box = SMODS.UIScrollBox({
    content = {
      definition = { n = G.UIT.ROOT, config = { align = "cr", colour = G.C.CLEAR, padding = 0.1, maxw = 11.8 }, nodes = shop_rows },
      config = { align = "cm" },
    },
    overflow = { node_config = { maxh = 7.5 } },
    sync_mode = "progress",
  })
  local ret = {
    n = G.UIT.C,
    config = { colour = G.C.BLACK, r = 0.1, align = "cr"},
    nodes = {
      { n = G.UIT.O, config = { object = box, align = "cr" } }
    }
  }
  if box then
    local bar
    if #shop_rows < 2 then
      bar = {
        n = G.UIT.B,
        config = { w = 0.4, h = 7.6 }
      }
    else
      bar = SMODS.GUI.scrollbar({
        h = 7.6,
        w = 0.4,
        colour = G.C.RED,
        bg_colour = G.C.BLACK,
        scroll_collision_obj = box,
        scroll_mult = 1.6,
      })
    end
    bar.config.align = "cl"
    table.insert(ret.nodes, 1, bar)
    ret.nodes[#ret.nodes + 1] = {
      n = G.UIT.B,
      config = { w = 0.4, h = 1 }
    }
  end
  return ret
end

function Game:crisscross_keys_update_gateway_select(dt)
  if not G.STATE_COMPLETE then
    stop_use()
    ease_background_colour_blind(G.STATES.SHOP)
    G.gateway_select = G.gateway_select or UIBox {
      definition = G.UIDEF.crisscross_keys_gateway_select(),
      config = { align = 'tmi', offset = { x = 0, y = G.ROOM.T.y + 11 }, major = G.hand, bond = 'Weak' }
    }
    G.E_MANAGER:add_event(Event({
      func = function()
        G.gateway_select.alignment.offset.y = -6.1
        G.gateway_select.alignment.offset.x = 0
        G.E_MANAGER:add_event(Event({
          trigger = 'after',
          delay = 0.2,
          blockable = false,
          func = function()
            if math.abs(G.gateway_select.T.y - G.gateway_select.VT.y) < 3 then
              G.ROOM.jiggle = G.ROOM.jiggle + 3
              play_sound('cardFan2')
              G.E_MANAGER:add_event(Event({
                func = function()
                  save_run(); SMODS.calculate_context { starting_gateway_select = true }; return true
                end
              }))
              return true
            end
          end
        }))
        return true
      end
    }))
    G.STATE_COMPLETE = true
  end
  if self.buttons then
    self.buttons:remove(); self.buttons = nil
  end
end

CrissCross.KEYS.gateway_select_disappear = function()
  if G.gateway_select and not G.gateway_select.alignment.offset.py then
    G.gateway_select.alignment.offset.py = G.gateway_select.alignment.offset.y
    G.gateway_select.alignment.offset.y = G.ROOM.T.y + 29
  end
end

CrissCross.KEYS.gateway_select_reappear = function()
  if G.gateway_select and G.gateway_select.alignment.offset.py then
    G.gateway_select.alignment.offset.y = G.gateway_select.alignment.offset.py
    G.gateway_select.alignment.offset.py = nil
  end
end

--#endregion
SMODS.Atlas{
	key = 'ShopSigns',
	path = 'phase2/The-Keychains/shopsigns.png',
	px = 113,
	py = 57,
  atlas_table = 'ANIMATION_ATLAS',
  frames = 4
}
-- Basic shell for shops. Pass in one or multiple column rows, the key for the shop sign image, and the key for the flavor text below the shop sign.
function CrissCross.KEYS.shop_shell(contained_ui, shop_sign_key, flavor_text_key, shop_sign_y)
  if not G.crcr_dont_create_shop_sign then
    --#region shop sign
    local shop_sign = SMODS.create_sprite(0, 0, 4.4, 2.2, shop_sign_key or 'shop_sign', {x = 0, y = shop_sign_y or 0})
    shop_sign:define_draw_steps({
      { shader = 'dissolve', shadow_height = 0.05 },
      { shader = 'dissolve' }
    })
    G.SHOP_SIGN = UIBox {
      definition =
      { n = G.UIT.ROOT, config = { colour = G.C.DYN_UI.MAIN, emboss = 0.05, align = 'cm', r = 0.1, padding = 0.1 }, nodes = {
        { n = G.UIT.R, config = { align = "cm", padding = 0.1, minw = 4.72, minh = 3.1, colour = G.C.DYN_UI.DARK, r = 0.1 }, nodes = {
          { n = G.UIT.R, config = { align = "cm" }, nodes = {
            { n = G.UIT.O, config = { object = shop_sign } }
          } },
          { n = G.UIT.R, config = { align = "cm" }, nodes = {
            { n = G.UIT.O, config = { object = DynaText({ string = { localize(flavor_text_key or "ph_improve_run") }, colours = { lighten(G.C.GOLD, 0.3) }, shadow = true, rotate = true, float = true, bump = true, scale = 0.5, spacing = 1, pop_in = 1.5, maxw = 4.3 }) } }
          } },
        } },
      } },
      config = {
        align = "cm",
        offset = { x = 0, y = -15 },
        major = G.HUD:get_UIE_by_ID('row_blind'),
        bond = 'Weak'
      }
    }
    G.E_MANAGER:add_event(Event({
      trigger = 'immediate',
      func = (function()
        G.SHOP_SIGN.alignment.offset.y = 0
        return true
      end)
    }))
    --#endregion
  end

  local t = {
    n = G.UIT.ROOT,
    config = { align = 'tm', colour = G.C.CLEAR },
    nodes = {
      UIBox_dyn_container({
        {
          n = G.UIT.C,
          config = { align = "tm", padding = 0.1, emboss = 0.05, r = 0.1, minw = 11.8, minh = 8.6, colour = G.C.DYN_UI.BOSS_MAIN },
          nodes = {
            {
              n = G.UIT.R,
              config = { align = "cm", padding = 0.05 },
              nodes = {
                {
                  n = G.UIT.C,
                  config = { align = "cm", padding = 0.1 },
                  nodes = {
                    {
                      n = G.UIT.R,
                      config = { align = "cm", padding = 0.1 },
                      nodes = contained_ui
                    }
                  }
                },
              }
            },
          }
        },

      }, false)
    }
  }
  return t
end

function CrissCross.KEYS.create_card_for_shop(area, rates, shop, no_price, limited_choices, unselectable)
  return CrissCross.KEYS.create_card_for_shop_expanded({area = area, rates = rates, shop = shop, no_price = no_price, limited_choices = limited_choices, unselectable = unselectable})
end
function CrissCross.KEYS.create_card_for_shop_expanded(args)
    local forced_tag = nil
    for k, v in ipairs(G.GAME.tags) do
        if not forced_tag then
            forced_tag = v:apply_to_run({type = 'crcr_keys_custom_shop_create', area = args.area, shop = args.shop})
            if forced_tag then
                for kk, vv in ipairs(G.GAME.tags) do
                    if vv:apply_to_run({type = 'store_joker_modify', card = forced_tag}) then break end
                end
            return forced_tag end
        end
    end
    local total_rate = 0
    for _, v in ipairs(args.rates) do
        total_rate = total_rate + v.val
    end
    local polled_rate = pseudorandom(pseudoseed('crcr_keys_custom_shop_type_'..args.shop..G.GAME.round_resets.ante))*total_rate
    local check_rate = 0
    for _, v in ipairs(args.rates) do
        if polled_rate > check_rate and polled_rate <= check_rate + v.val then
            local card_args = v
            card_args.val = nil

            card_args.area = args.area

            local poll_object_args = card_args
            SMODS.merge_defaults(poll_object_args, {append = 'crcr_keys_custom_shop_card_'..args.shop, guaranteed = card_args.type == 'Enhanced'})
            card_args.key = SMODS.poll_object(poll_object_args)
            if card_args.key == 'INTERNAL_PLAYING_CARD' then card_args.key = nil; card_args.set = 'Base' end

            local flags = SMODS.calculate_context({create_shop_card = true, set = card_args.type, key = card_args.key, cardarea = card_args.area})

            local card
            if card_args.type == "Booster" then
              card = Card(args.area.T.x + args.area.T.w/2, args.area.T.y, G.CARD_W*1.27, G.CARD_H*1.27,
              G.P_CARDS.empty, card_args.key, {bypass_discovery_center = true, bypass_discovery_ui = true})
            else
              local temp_args = SMODS.merge_defaults(flags.shop_create_flags or {}, card_args)
              temp_args.bypass_discovery_center = true
              temp_args.bypass_discovery_ui = true
              card = SMODS.create_card(temp_args)
            end

            SMODS.calculate_context({modify_shop_card = true, card = card})
            if not args.unselectable then CrissCross.KEYS.create_shop_card_ui_expanded({card = card, no_price = args.no_price, limited_choices = args.limited_choices}) end

            -- Tag modifier check
            G.E_MANAGER:add_event(Event({
                func = (function()
                    for k, v in ipairs(G.GAME.tags) do
                        if v:apply_to_run({type = 'store_joker_modify', card = card}) then break end
                    end
                    return true
                end)
            }))

            --keeping illusion compat. for enhancements we leave it up to whoever is calling the function
            if (v.type == 'Base' or v.type == 'Enhanced') and G.GAME.used_vouchers["v_illusion"] and (not card_args.edition) and pseudorandom(pseudoseed('illusion')) > 0.8 then
                card:set_edition(SMODS.poll_edition { key = "crcr_keys_illusion_check_edition_"..args.shop, guaranteed = true, no_negative = true })
            end
            if (v.type == 'Base' or v.type == 'Enhanced') and G.GAME.used_vouchers["v_illusion"] and pseudorandom(pseudoseed('crcr_illusion_seal')) > 0.8 then
                card:set_seal(SMODS.poll_seal {key = "crcr_keys_illusion_check_seal_"..args.shop, guaranteed = true})
            end
            return card
        end
        check_rate = check_rate + v.val
    end
end

function CrissCross.KEYS.create_shop_card_ui(card, no_price, limited_choices)
  return CrissCross.KEYS.create_shop_card_ui_expanded({card = card, no_price = no_price, limited_choices = limited_choices})
end
function CrissCross.KEYS.create_shop_card_ui_expanded(args)
    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.43,
      blocking = false,
      blockable = false,
      func = (function()
        local card = args.card
        local no_price = args.no_price
        local limited_choices = args.limited_choices
        if card.opening then return true end
        local t1 = {
            n=G.UIT.ROOT, config = {minw = 0.6, align = 'tm', colour = darken(G.C.BLACK, 0.2), shadow = true, r = 0.05, padding = 0.05, minh = 1}, nodes={
                {n=G.UIT.R, config={align = "cm", colour = lighten(G.C.BLACK, 0.1), r = 0.1, minw = 1, minh = 0.55, emboss = 0.05, padding = 0.03}, nodes={
                  {n=G.UIT.O, config={object = DynaText({string = {{prefix = localize('$'), ref_table = card, ref_value = 'cost'}}, colours = {G.C.MONEY},shadow = true, silent = true, bump = true, pop_in = 0, scale = 0.5})}},
                }}
            }}
          local t2 = card.ability.set == 'Voucher' and {
            n=G.UIT.ROOT, config = {ref_table = card, no_price = no_price, limited_choices = limited_choices, minw = 1.1, maxw = 1.3, padding = 0.1, align = 'bm', colour = G.C.GREEN, shadow = true, r = 0.08, minh = 0.94, func = 'crcr_keys_can_redeem', one_press = true, button = 'redeem_from_shop', hover = true}, nodes={
                {n=G.UIT.T, config={text = localize('b_redeem'),colour = G.C.WHITE, scale = 0.4}}
            }} or card.ability.set == 'Booster' and {
            n=G.UIT.ROOT, config = {ref_table = card, no_price = no_price, limited_choices = limited_choices, minw = 1.1, maxw = 1.3, padding = 0.1, align = 'bm', colour = G.C.GREEN, shadow = true, r = 0.08, minh = 0.94, func = 'crcr_keys_can_open', one_press = true, button = 'open_booster', hover = true}, nodes={
                {n=G.UIT.T, config={text = localize('b_open'),colour = G.C.WHITE, scale = 0.5}}
            }} or {
            n=G.UIT.ROOT, config = {ref_table = card, no_price = no_price, limited_choices = limited_choices, minw = 1.1, maxw = 1.3, padding = 0.1, align = 'bm', colour = G.C.GOLD, shadow = true, r = 0.08, minh = 0.94, func = 'crcr_keys_can_buy', one_press = true, button = 'buy_from_shop', hover = true}, nodes={
                {n=G.UIT.T, config={text = no_price and localize('b_select') or localize('b_buy'),colour = G.C.WHITE, scale = 0.5}}
            }}
        local t3 = {
          n=G.UIT.ROOT, config = {id = 'buy_and_use', ref_table = card, no_price = no_price, limited_choices = limited_choices, minh = 1.1, padding = 0.1, align = 'cr', colour = G.C.RED, shadow = true, r = 0.08, minw = 1.1, func = 'crcr_keys_can_buy_and_use', one_press = true, button = 'buy_from_shop', hover = true, focus_args = {type = 'none'}}, nodes={
            {n=G.UIT.B, config = {w=0.1,h=0.6}},
            {n=G.UIT.C, config = {align = 'cm'}, nodes={
              {n=G.UIT.R, config = {align = 'cm', maxw = 1}, nodes={
                {n=G.UIT.T, config={text = no_price and localize('b_select') or localize('b_buy'),colour = G.C.WHITE, scale = 0.5}}
              }},
              {n=G.UIT.R, config = {align = 'cm', maxw = 1}, nodes={
                {n=G.UIT.T, config={text = localize('b_and_use'),colour = G.C.WHITE, scale = 0.3}}
              }},
            }}
          }}

        if not no_price then
          card.children.price = UIBox{
            definition = t1,
            config = {
              align="tm",
              offset = {x=0,y=1.5},
              major = card,
              bond = 'Weak',
              parent = card
            }
          }
        end
        card.children.buy_button = UIBox{
          definition = t2,
          config = {
            align="bm",
            offset = {x=0,y=-0.3},
            major = card,
            bond = 'Weak',
            parent = card
          }
        }
        if card.ability.consumeable then --and card:can_use_consumeable(true, true)
          card.children.buy_and_use_button = UIBox{
            definition = t3,
            config = {
              align="cr",
              offset = {x=-0.3,y=0},
              major = card,
              bond = 'Weak',
              parent = card
            }
          }
        end
        if not no_price then card.children.price.alignment.offset.y = card.ability.set == 'Booster' and 0.5 or 0.38 end
          return true
      end)
    }))
end

G.FUNCS.crcr_keys_can_buy = function(e)
    if (not e.config.no_price and ((e.config.ref_table.cost > G.GAME.dollars - G.GAME.bankrupt_at) and (e.config.ref_table.cost > 0)))
    or (e.config.limited_choices == "sqx_exhibition" and (G.GAME.crcr_sqx_exhibition_shop_choices or 0) <= 0)
    or (e.config.limited_choices == "astral_plane" and (G.GAME.crcr_shop_choices or 0) <= 0) then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        e.config.colour = G.C.ORANGE
        e.config.button = e.config.no_price and 'crcr_take_from_shop' or 'crcr_buy_from_shop'
    end
    if e.config.ref_parent and e.config.ref_parent.children.buy_and_use then
      if e.config.ref_parent.children.buy_and_use.states.visible then
        e.UIBox.alignment.offset.y = -0.6
      else
        e.UIBox.alignment.offset.y = 0
      end
    end
end

G.FUNCS.crcr_keys_can_buy_and_use = function(e)
    if (not e.config.no_price and (((e.config.ref_table.cost > G.GAME.dollars - G.GAME.bankrupt_at) and (e.config.ref_table.cost > 0)))
    or (not e.config.ref_table:can_use_consumeable()))
    or (e.config.limited_choices == "sqx_exhibition" and (G.GAME.crcr_sqx_exhibition_shop_choices or 0) <= 0)
    or (e.config.limited_choices == "astral_plane" and (G.GAME.crcr_shop_choices or 0) <= 0) then
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    else
        if e.config.ref_table.highlighted then
          e.UIBox.states.visible = true
        end
        e.config.colour = G.C.SECONDARY_SET.Voucher
        e.config.button = e.config.no_price and 'crcr_take_from_shop' or 'crcr_buy_from_shop'
    end
end

G.FUNCS.crcr_keys_can_redeem = function(e)
  if (not e.config.no_price and (e.config.ref_table.cost > G.GAME.dollars - G.GAME.bankrupt_at))
  or (e.config.limited_choices == "sqx_exhibition" and (G.GAME.crcr_sqx_exhibition_shop_choices or 0) <= 0)
  or (e.config.limited_choices == "astral_plane" and (G.GAME.crcr_shop_choices or 0) <= 0) then
      e.config.colour = G.C.UI.BACKGROUND_INACTIVE
      e.config.button = nil
  else
    e.config.colour = G.C.GREEN
    e.config.button = e.config.no_price and 'crcr_take_from_shop' or 'crcr_use_card'
  end
end

G.FUNCS.crcr_keys_can_open = function(e)
  if (not e.config.no_price and ((e.config.ref_table.cost) > 0 and (e.config.ref_table.cost > G.GAME.dollars - G.GAME.bankrupt_at)))
  or (e.config.limited_choices == "sqx_exhibition" and (G.GAME.crcr_sqx_exhibition_shop_choices or 0) <= 0)
  or (e.config.limited_choices == "astral_plane" and (G.GAME.crcr_shop_choices or 0) <= 0) then
      e.config.colour = G.C.UI.BACKGROUND_INACTIVE
      e.config.button = nil
  else
    e.config.colour = G.C.GREEN
    e.config.button = e.config.no_price and 'crcr_take_from_shop' or 'crcr_use_card'
  end
end

G.FUNCS.crcr_buy_from_shop = function(e)
  if e.config.limited_choices == "astral_plane" then
    G.GAME.crcr_shop_choices = G.GAME.crcr_shop_choices - 1
  end
  if e.config.limited_choices == "sqx_exhibition" then
    G.GAME.crcr_sqx_exhibition_shop_choices = G.GAME.crcr_sqx_exhibition_shop_choices - 1
  end
  G.FUNCS.buy_from_shop(e)
end
G.FUNCS.crcr_use_card = function(e)
  if e.config.limited_choices == "astral_plane" then
    G.GAME.crcr_shop_choices = G.GAME.crcr_shop_choices - 1
  end
  if e.config.limited_choices == "sqx_exhibition" then
    G.GAME.crcr_sqx_exhibition_shop_choices = G.GAME.crcr_sqx_exhibition_shop_choices - 1
  end
  G.FUNCS.use_card(e)
end

G.FUNCS.crcr_take_from_shop = function(e)
    local c1 = e.config.ref_table
    if c1 and c1:is(Card) then
      if e.config.id ~= 'buy_and_use' then
        if not G.FUNCS.check_for_buy_space(c1) then
          e.disable_button = nil
          return false
        end
      end
      if e.config.limited_choices == "astral_plane" then
        G.GAME.crcr_shop_choices = G.GAME.crcr_shop_choices - 1
      end
      if e.config.limited_choices == "sqx_exhibition" then
        G.GAME.crcr_sqx_exhibition_shop_choices = G.GAME.crcr_sqx_exhibition_shop_choices - 1
      end
      if c1.ability.set == "Booster" then
        c1.cost = 0
        c1:open()
        return true
      end
      if c1.ability.set == "Voucher" then
        c1.cost = 0
        c1:redeem()
        return true
      end
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          c1.from_area = c1.area
          c1.area:remove_card(c1)
          c1:add_to_deck()
          if c1.children.price then c1.children.price:remove() end
          c1.children.price = nil
          if c1.children.buy_button then c1.children.buy_button:remove() end
          c1.children.buy_button = nil
          remove_nils(c1.children)
          if c1.ability.set == 'Default' or c1.ability.set == 'Enhanced' then
            inc_career_stat('c_playing_cards_bought', 1)
            G.playing_card = (G.playing_card and G.playing_card + 1) or 1
            G.deck:emplace(c1)
            c1.playing_card = G.playing_card
            playing_card_joker_effects({c1})
            table.insert(G.playing_cards, c1)
          elseif e.config.id ~= 'buy_and_use' then
            if c1.ability.consumeable then
              G.consumeables:emplace(c1)
            else
              G.jokers:emplace(c1)
            end
            G.E_MANAGER:add_event(Event({func = function()
                local eval, post = eval_card(c1, {buying_card = true, buying_self = true, card = c1}) -- buying_card left for back compat, buying_self recommended to use
                SMODS.trigger_effects({eval, post}, c1)
                return true
                end}))
          end
          --Tallies for unlocks
          G.GAME.round_scores.cards_purchased.amt = G.GAME.round_scores.cards_purchased.amt + 1
          if c1.ability.consumeable then
            if c1.config.center.set == 'Planet' then
              inc_career_stat('c_planets_bought', 1)
            elseif c1.config.center.set == 'Tarot' then
              inc_career_stat('c_tarots_bought', 1)
            end
          elseif c1.ability.set == 'Joker' then
            G.GAME.current_round.jokers_purchased = G.GAME.current_round.jokers_purchased + 1
          end

          SMODS.calculate_context({buying_card = true, card = c1})

          play_sound('card1')
          G.CONTROLLER:save_cardarea_focus('jokers')
          G.CONTROLLER:recall_cardarea_focus('jokers')

          if e.config.id == 'buy_and_use' then
            G.FUNCS.use_card(e, true)
          end
          return true
        end
      }))
    end
end
