-- Atypical Operations

--#region Vouchers
SMODS.Voucher {
  key = 'keys_discount_code',
  atlas = "keys_vouchers",
  pos = { x = 3, y = 0 },
  redeem = function(self, voucher)
    G.GAME.key_discount_code = true
  end,
  unredeem = function(self, voucher)
    G.GAME.key_discount_code = nil
  end,
  mechanics = { "keys", "atypical_operation" },
  crcr_credits = {
    art = "Inkyst",
    code = "Axyraandas",
    team = "The Keychains",
  },
}

SMODS.Voucher {
  key = 'keys_employee_discount_code',
  requires = { 'keys_discount_code' },
  atlas = "keys_vouchers",
  pos = { x = 3, y = 1 },
  redeem = function(self, voucher)
    G.GAME.key_employee_discount_code = true
  end,
  unredeem = function(self, voucher)
    G.GAME.key_employee_discount_code = nil
  end,
  mechanics = { "keys", "atypical_operation" },
  crcr_credits = {
    art = "Inkyst",
    code = "Axyraandas",
    team = "The Keychains",
  },
}

local orig_ease_dollars = ease_dollars
function ease_dollars(mod, instant)
  local in_custom_shop = G.GAME.crisscross_current_shop and G.GAME.crisscross_current_shop ~= "crisscross_crcr_exit_shop" or nil
  if in_custom_shop and mod < 0 then
    local discount_code_redeemed = G.GAME.key_discount_code
    local employee_discount_code_redeemed = G.GAME.key_employee_discount_code
    -- print("In custom shop, ", G.GAME.crisscross_current_shop)
    if employee_discount_code_redeemed then
      -- print("old cost, sqrt:", mod)
      mod = -mod
      mod = -math.floor(math.sqrt(mod))
      -- print("new cost:", mod)
    elseif discount_code_redeemed then
      local function cuberoot(x)
        return (x > 0) and math.pow(x, (1 / 3)) or -math.pow(math.abs(x), (1 / 3))
      end
      
      -- print("old cost, cbrt:", mod)
      mod = -mod
      mod = -math.floor(bit.lshift(cuberoot(mod), 1) )
      -- print("new cost:", mod)
    end
  end
  
  orig_ease_dollars(mod, instant)
end
--#endregion

SMODS.Atlas {
    key = "crcr_keychain_Numeric_Core",
    path = "phase2/The-Keychains/Numeric_Core.png",
    px = 71,
    py = 95,
}

SMODS.Joker({
	key = "keys_numeric_core",
	atlas = "crcr_keychain_Numeric_Core",
	pos = { x = 0, y = 0 },
  pixel_size = { h = 71 },
  pronouns = "it_its",
	cost = 3,
	rarity = 1,
  blueprint_compat = true,
  eternal_compat = true,
  perishable_compat = true,
	config = {
		extra = {
      input = "",
      max_numeric_core = 0,
    },
	},
	mechanics = { "keys", "atypical_operation" },
	attributes = { "eq_mult", "eq_chips", "round_up" },
	crcr_credits = {
		art = "Incognito",
		code = { "Axyraandas" },
    team = "The Keychains",
	},
	loc_vars = function(self, info_queue, card)
    local result = {}
    local ranks = ""
    if G.hand and #G.hand.highlighted > 0 then
      ranks = ranks .. (G.GAME and G.GAME.crisscross_keys_consumed)
      local sumofranks = 0
      for _,v in ipairs(G.hand.highlighted) do
        sumofranks = sumofranks + math.max(0, v:get_id())
      end
      ranks = ranks .. sumofranks
      ranks = ranks .. G.GAME.dollars
      ranks = ranks .. G.GAME.hands[G.FUNCS.get_poker_hand_info(G.hand.highlighted)].played + 1
      
      local bestSplit = (string.len(CrissCross.KEYS.OnlyDigits(ranks)) >= 4) and CrissCross.KEYS.getSplit(ranks) or nil
      result = (bestSplit and CrissCross.KEYS.evaluateAllExpressions(bestSplit)) or {}
    end

    local default_ranks = "86455"
    local default_bestSplit = CrissCross.KEYS.getSplit(default_ranks)
    local default_result = CrissCross.KEYS.evaluateAllExpressions(default_bestSplit)
    local default_split_display = ""
    for v in string.gmatch(default_result.expression, "%d+") do
      default_split_display = default_split_display .. " " .. v
    end
    local the_vars = {
      default_ranks,
      default_split_display,
      default_result.expression,
      default_result.result
    }

    if result.result then
      local split_display = ""
      for v in string.gmatch(result.expression, "%d+") do
        split_display = split_display .. " " .. v
      end
      the_vars = {
        ranks,
        split_display,
        result.expression,
        result.result
      }
    end

    info_queue[#info_queue + 1] = {set = "Other", key = "crcr_keys_numeric_core", vars = the_vars}
		return {
			vars = {
        card.ability.extra.max_numeric_core,
        colours = {
          lighten(G.C.BLUE, 0.33),
          G.C.PALE_GREEN,
          G.C.MONEY,
          G.C.MULT
        }
      },
		}
	end,
	blueprint_compat = false,
	calculate = function(self, card, context)
    if context.before then
      -- concat(keysused, sumofranks, money, times hand played)
      card.ability.extra.input = ""
      -- ante instead of keys used?
      -- card.ability.extra.input = card.ability.extra.input .. G.GAME.round_resets.ante
      card.ability.extra.input = card.ability.extra.input .. (G.GAME and G.GAME.crisscross_keys_consumed)

      -- sum of ranks
      local sumofranks = 0
      for _,v in ipairs(context.full_hand) do
        sumofranks = sumofranks + math.max(0, v:get_id())
      end
      card.ability.extra.input = card.ability.extra.input .. sumofranks
      -- money
      card.ability.extra.input = card.ability.extra.input .. G.GAME.dollars
      -- times hand played
      card.ability.extra.input = card.ability.extra.input .. G.GAME.hands[context.scoring_name].played
    end

    if context.joker_main then
      local result = (string.len(CrissCross.KEYS.OnlyDigits(card.ability.extra.input)) >= 4)
        and ((#{CrissCross.KEYS.NumericCore(card.ability.extra.input)} == 3)
        and CrissCross.KEYS.NumericCore(card.ability.extra.input))
        or 0
      -- print(card.ability.extra.input, result)
      if result and result > card.ability.extra.max_numeric_core then
        card.ability.extra.max_numeric_core = result
      end
      return {
        message = "" .. result,
        colour = lighten(G.C.BLUE, 0.33)
      }
    end

    if context.modify_final_cashout and context.main_eval and G.GAME.blind.boss then
      local result = card.ability.extra.max_numeric_core
      -- card.ability.extra.max_numeric_core = 0
      SMODS.reset_card(card,{ref_table = card.ability.extra, ref_value = 'max_numeric_core', reset_value = 0})
      return {
        modify = result,
        cashout_row = {name = 'custom_crcr_keys_numeric_core', text = 'Numeric Core', text_colour = lighten(G.C.BLUE, 0.6)}
      }
    end
	end,
})

function CrissCross.KEYS.OnlyDigits(n)
  n = string.gsub(number_format(n), "[^0-9]+", "")
  return n
end

--#region Numeric Core calc

-- Adapted from https://github.com/ez-af/Numeric-Core-Solver/blob/main/Core.html
-- Further fixed using https://github.com/blhylton/blue-prince-numeric-core-solver/blob/main/utility/solve.js
function CrissCross.KEYS.getSplit(str)
  local len = string.len(str)
  local parts = {}

  for i=1,(len-2) do
    for j=(i+1),(len-1) do
      for k=(j+1),len do
        local part1 = tonumber(str:sub(0,i))
        local part2 = tonumber(str:sub(i+1,j))
        local part3 = tonumber(str:sub(j+1,k))
        local part4 = tonumber(str:sub(k+1))

        if part1 and part2 and part3 and part4 then
          parts[#parts+1] = {part1, part2, part3, part4}
        end
      end
    end
  end

  return parts
end

function CrissCross.KEYS.permgen(a, n)
  if n == 0 then
    coroutine.yield(a)
  else
    for i=1,n do
      -- put i-th element as the last one
      a[n], a[i] = a[i], a[n]
      -- generate all permutations of the other elements
      CrissCross.KEYS.permgen(a, n - 1)
      -- restore i-th element
      a[n], a[i] = a[i], a[n]
    end
  end
end

function CrissCross.KEYS.perm(a)
  local n = table.getn(a)
  return coroutine.wrap(function () CrissCross.KEYS.permgen(a, n) end)
end

function CrissCross.KEYS.evalLefttoRight(nums, ops)
  local result = nums[1]

  for i=1,#ops do
    local op = ops[i]
    local next = nums[i+1]

    if op == '+' then result = result + next
    elseif op == '-' then result = result - next
    elseif op == 'x' then result = result * next
    elseif op == '/' then result = result / next end
  end

  return result
end

function CrissCross.KEYS.evaluateAllExpressions(parts)
  local ops = {'-', 'x', '/'}
  
  local minResult = math.huge;
  local bestExpr = ""
  local allExprs = {}
  
  for _,seq in ipairs(parts) do
    for i in CrissCross.KEYS.perm(ops) do
      local expr = "+ " .. seq[1] .. ' ' .. i[1] .. ' ' .. seq[2] .. ' ' .. i[2] .. ' ' .. seq[3] .. ' ' .. i[3] .. ' ' .. seq[4]
      local result = CrissCross.KEYS.evalLefttoRight(seq,i)
      allExprs[#allExprs+1] = expr .. " = "
      if type(result) == 'number' then
        allExprs[#allExprs] = allExprs[#allExprs] .. result
      else
        allExprs[#allExprs] = allExprs[#allExprs] .. 'NaN'
      end

      if type(result) == 'number' and result >= 0 and math.floor(result) == result and result < minResult then
        minResult = result
        bestExpr = expr
      end
    end
  end

  table.sort(allExprs, function(a,b)
    return #a > #b
  end)
  
  if minResult == math.huge then
    return { expression = nil, result = nil, all_expressions = allExprs }
  end

  return { expression = bestExpr, result = minResult, all_expressions = allExprs }
end

function CrissCross.KEYS.NumericCore(n)
  local input = CrissCross.KEYS.OnlyDigits(n)
  if string.len(input) < 4 then return n end

  local parts = CrissCross.KEYS.getSplit(input)
  if not next(parts) then return n end

  local res = CrissCross.KEYS.evaluateAllExpressions(parts)
  if not res.expression or not res.result then return n end

  return res.result, res.expression, res.all_expressions
end
--#endregion

-- function calcAll()
--   local antelist = {1,2,3,4,5,6,7,8,9,10}
--   local ranklist = {0,2,3,4,5,6,7,8,9,10,11,12,13,14}
--   local moneylist = {-20,67}
--   local handlist = {0,30}
--   local result = {}
--   local core = -1
--   local sums = ""
--   for a = 1,10,1 do
--     for b = 0,70,1 do
--       for c = 0,67,10 do
--         for d = 0,30,10 do
--           sums = "" .. a .. b .. c .. d
--           core = (#{CrissCross.KEYS.NumericCore(sums)} == 3) and CrissCross.KEYS.NumericCore(sums) or -1
--           if core > -1 then
--             result[core] = (result[core] and (result[core] + 1)) or 1
--           end
--         end
--       end
--     end
--   end

--   print(result)
-- end

--#region Numeric Core colors
local popup_hook = G.UIDEF.card_h_popup
function G.UIDEF.card_h_popup(card)
    -- Needed if we used specific_vars instead of vars, in the info_queue tooltip
    -- if card.config and card.config.center and card.config.center.key == 'j_blurb_ado' then
    --     for k,v in ipairs(card.ability_UIBox_table.info) do
    --         v.name_styled = nil
    --     end
    -- end
    local ret = popup_hook(card)
    if card.area and card.area.config.collection and not card.config.center.discovered then return ret end

    if card.config and card.config.center and card.config.center.key == 'j_crcr_keys_numeric_core' then
        local colors = {G.C.BLUE, G.C.UI.BACKGROUND_WHITE}
        -- Main box background colour
        ret.nodes[1].nodes[1].nodes[1].config.colour = colors[1]

        -- Tooltip 1 background colour
        ret.nodes[1].config.ref_table[1].nodes[1].nodes[1].nodes[1].config.colour = colors[1]
        ret.nodes[1].config.ref_table[1].nodes[1].nodes[1].nodes[1].nodes[1].config.colour = adjust_alpha(darken(colors[1], 0.6), 0.7)
        ret.nodes[1].config.ref_table[1].nodes[1].nodes[1].nodes[1].nodes[1].nodes[2].config.colour = adjust_alpha(lighten(colors[2], 0.67), 0.8)
    end
	return ret
end
--#endregion