function G.UIDEF.crcr_die_sell_button(card)
  local sell = {
    n = G.UIT.C,
    config = { align = "cr" },
    nodes = {
      {
        n = G.UIT.C,
        config = { ref_table = card, align = "cr", padding = 0.1, r = 0.08, minw = 1.25, hover = true, shadow = true, colour = G.C.UI.BACKGROUND_INACTIVE, one_press = true, button = "sell_card", func = "can_sell_card" },
        nodes = {
          { n = G.UIT.B, config = { w = 0.1, h = 0.6 } },
          {
            n = G.UIT.C,
            config = { align = "tm" },
            nodes = {
              {
                n = G.UIT.R,
                config = { align = "cm", maxw = 1.25 },
                nodes = {
                  { n = G.UIT.T, config = { text = localize("b_sell"), colour = G.C.UI.TEXT_LIGHT, scale = 0.4, shadow = true } }
                }
              },
              {
                n = G.UIT.R,
                config = { align = "cm" },
                nodes = {
                  { n = G.UIT.T, config = { text = localize("$"), colour = G.C.WHITE, scale = 0.4, shadow = true } },
                  { n = G.UIT.T, config = { ref_table = card, ref_value = "sell_cost_label", colour = G.C.WHITE, scale = 0.55, shadow = true } }
                }
              }
            }
          }
        }
      },
    }
  }

  return {
    n = G.UIT.ROOT,
    config = { padding = 0, colour = G.C.CLEAR },
    nodes = {
      {
        n = G.UIT.C,
        config = { padding = 0.15, align = "cl" },
        nodes = {
          {
            n = G.UIT.R,
            config = { align = "cl" },
            nodes = { sell }
          }
        }
      }
    }
  }
end

local check_for_buy_space_ref = G.FUNCS.check_for_buy_space
G.FUNCS.check_for_buy_space = function(card)
  if card.ability.set == "crcr_Die" then
    if #G.crcr_dice_area.cards + (1 + card.ability.extra_slots_used) <= (G.GAME.crcr_dice_area_limit or 1) + card.ability.card_limit then
      return true
    end
    alert_no_space(card, G.crcr_dice_area)
    return false
  end
  return check_for_buy_space_ref(card)
end


function G.UIDEF.crcr_die_inspect_button(card)
  local info_tile = SMODS.create_sprite(0, 0, 0.5, 0.5, "crcr_Icons", { x = 0, y = 0 })
  info_tile.states.drag.can = false

  local inspect = {
    n = G.UIT.C,
    config = { align = "cm" },
    nodes = {
      {
        n = G.UIT.C,
        config = { ref_table = card, align = "cm", maxw = 1.25, padding = 0.1, r = 0.08, hover = true, minw = 0.6, minh = 0.6, shadow = true, colour = G.C.BLUE, button = "crcr_die_inspect", func = "crcr_can_die_inspect" },
        nodes = {
          { n = G.UIT.O, config = { object = info_tile } }
        }
      }
    }
  }

  return {
    n = G.UIT.ROOT,
    config = { padding = 0, colour = G.C.CLEAR },
    nodes = {
      {
        n = G.UIT.C,
        config = { padding = 0.15, align = "tm" },
        nodes = {
          {
            n = G.UIT.R,
            config = { align = "cm" },
            nodes = {
              inspect
            }
          }
        }
      }
    }
  }
end

local sell_use_ref = G.UIDEF.use_and_sell_buttons

function G.UIDEF.use_and_sell_buttons(card)
  if not (card and card.config and card.config.center and card.config.center.key == "j_crcr_deskslam") then
    return sell_use_ref(card)
  end

  local sell = {
    n = G.UIT.C,
    config = { align = "cr" },
    nodes = {
      {
        n = G.UIT.C,
        config = { ref_table = card, align = "cr", padding = 0.1, r = 0.08, minw = 1.25, hover = true, shadow = true, colour = G.C.UI.BACKGROUND_INACTIVE, one_press = true, button = "sell_card", func = "can_sell_card" },
        nodes = {
          { n = G.UIT.B, config = { w = 0.1, h = 0.6 } },
          {
            n = G.UIT.C,
            config = { align = "tm" },
            nodes = {
              {
                n = G.UIT.R,
                config = { align = "cm", maxw = 1.25 },
                nodes = {
                  { n = G.UIT.T, config = { text = localize("b_sell"), colour = G.C.UI.TEXT_LIGHT, scale = 0.4, shadow = true } }
                }
              },
              {
                n = G.UIT.R,
                config = { align = "cm" },
                nodes = {
                  { n = G.UIT.T, config = { text = localize("$"), colour = G.C.WHITE, scale = 0.4, shadow = true } },
                  { n = G.UIT.T, config = { ref_table = card, ref_value = "sell_cost_label", colour = G.C.WHITE, scale = 0.55, shadow = true } }
                }
              }
            }
          }
        }
      },
    }
  }

  local use = {
    n = G.UIT.C,
    config = { align = "cr" },
    nodes = {
      {
        n = G.UIT.C,
        config = { ref_table = card, align = "cr", maxw = 1.25, padding = 0.1, r = 0.08, minw = 1.25, minh = (card.area and card.area.config.type == "joker") and 0 or 1, hover = true, shadow = true, colour = G.C.UI.BACKGROUND_INACTIVE, button = "crcr_use_desk_slam", func = "crcr_can_use_desk_slam" },
        nodes = {
          { n = G.UIT.B, config = { w = 0.1, h = 0.6 } },
          { n = G.UIT.T, config = { text = localize("b_use"), colour = G.C.UI.TEXT_LIGHT, scale = 0.55, shadow = true } }
        }
      }
    }
  }

  return {
    n = G.UIT.ROOT,
    config = { padding = 0, colour = G.C.CLEAR },
    nodes = {
      {
        n = G.UIT.C,
        config = { padding = 0.15, align = "cl" },
        nodes = {
          {
            n = G.UIT.R,
            config = { align = "cl" },
            nodes = { sell }
          },
          {
            n = G.UIT.R,
            config = { align = "cl" },
            nodes = { use }
          }
        }
      }
    }
  }
end





-- for Weighted

function G.UIDEF.crcr_die_weighted_select_button(card)
  local select = {
    n = G.UIT.C,
    config = { align = "cm" },
    nodes = {
      {
        n = G.UIT.C,
        config = { ref_table = card, align = "cm", maxw = 1.25, padding = 0.1, r = 0.08, hover = true, minw = 0.6, minh = 0.6, shadow = true, colour = G.C.GREEN, button = "crcr_die_weighted_select", func = "crcr_can_die_weighted_select" },
        nodes = {
          { n = G.UIT.T, config = { text = localize("b_select"), colour = G.C.UI.TEXT_LIGHT, scale = 0.55, shadow = true } }
        }
      }
    }
  }

  return {
    n = G.UIT.ROOT,
    config = { padding = 0, colour = G.C.CLEAR },
    nodes = {
      {
        n = G.UIT.C,
        config = { padding = 0.15, align = "tm" },
        nodes = {
          {
            n = G.UIT.R,
            config = { align = "cm" },
            nodes = {
              select
            }
          }
        }
      }
    }
  }
end

function G.UIDEF.crcr_die_weighted_deselect_button(card)
  local select = {
    n = G.UIT.C,
    config = { align = "cm" },
    nodes = {
      {
        n = G.UIT.C,
        config = { ref_table = card, align = "cm", maxw = 1.25, padding = 0.1, r = 0.08, hover = true, minw = 0.6, minh = 0.6, shadow = true, colour = G.C.RED, button = "crcr_die_weighted_select", func = "crcr_can_die_weighted_select" },
        nodes = {
          { n = G.UIT.T, config = { text = localize("b_deselect"), colour = G.C.UI.TEXT_LIGHT, scale = 0.55, shadow = true } }
        }
      }
    }
  }

  return {
    n = G.UIT.ROOT,
    config = { padding = 0, colour = G.C.CLEAR },
    nodes = {
      {
        n = G.UIT.C,
        config = { padding = 0.15, align = "tm" },
        nodes = {
          {
            n = G.UIT.R,
            config = { align = "cm" },
            nodes = {
              select
            }
          }
        }
      }
    }
  }
end