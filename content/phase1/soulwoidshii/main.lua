soulwoid = soulwoid or {}

SMODS.Atlas {
    key = "atypical",
    path = "phase1/soulwoidshii/assets.png",
    px = 71,
    py = 95,
}
SMODS.Atlas {
    key = "gon",
    path = "phase1/soulwoidshii/gon.png",
    px = 71,
    py = 95,
}
to_big = to_big or function(x)
    return tonumber(x)
end
to_number = to_number or function(x)
    return tonumber(x)
end

loc_colour()
G.ARGS.LOC_COLOURS.soulware_green = HEX "00FF00"
G.ARGS.LOC_COLOURS.marshii_lilac = HEX "bca1f7"
G.ARGS.LOC_COLOURS.atypical_cyan = HEX "53def8"

CrissCross.Team {
    name = "Soulwoidshii"
}

CrissCross.Developer {
    name = "Soulware",
    colour = HEX "00FF00",
    team = "Soulwoidshii",
    atlas = "crcr_atypical",
    pos = { x = 0, y = 3 },
}

CrissCross.Developer {
    name = "Marshii",
    colour = HEX "bca1f7",
    team = "Soulwoidshii",
    atlas = "crcr_atypical",
    pos = { x = 1, y = 3 },
}

CrissCross.Mechanic {
    key = "atypical_operation",
    atlas = "atypical",
    colour = HEX("53DEF8"),
    pos = { x = 2, y = 2 },
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
        team = { "Soulwoidshii" },
    },
}

function normalize_character_count_of_decimal_numbers(n, alt)
    if n < 10 then
        return string.format("%.2f", n)
    else
        return string.format("%.1f", n)
    end
end

SMODS.Back {
    key = "odd",
    atlas = "atypical",
    pos = { x = 3, y = 2 },
    config = {
        extra = { howmany = 1 },
    },
    mechanics = { "atypical_operation", },
    attributes = { "generation" }, -- "wunkus" attribute is added automatically (TRUE!)
    loc_vars = function(self, info_queue, back)
        return {
            vars = { self.config.extra.howmany, }
        }
    end,
    crcr_credits = {
        art = "Soulware",
        code = "Soulware",
    },
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                for i = 1, self.config.extra.howmany do
                    SMODS.add_card({ type = "Joker", attributes = { "atypical_operation" }})
                end
                return true
            end
        }))
    end,
}

--[[
function reverseIndices(t)
    local n = #t
    local result = {}

    for i = 0, n-1 do
        result[n - i] = t[i+1]
    end

    return result
end
-- inn is index number, rn is radix number
function digit_arrays_to_bignumber(inn, rn)
    local inn_size = #inn-1
    inn = reverseIndices(inn)
    local endresult = to_big(0)
    for i = 0, inn_size do
        endresult = endresult+to_big(inn[i])*(to_big(10)^to_big(i))
    end
    for i = 1, #rn do
        endresult = endresult+to_big(rn[i])*(to_big(10)^to_big(-i))
    end
    return endresult
end
]]--

local big_ass_number = to_big(10)^1000
local limit = to_big(10)^307
-- k assumed to be 10 unless b is larger then k, then k becomes b and b becomes 10
BaseB_to_Base10 = BaseB_to_Base10 or function(n, b)
    local decimal = n-math.floor(n)
	if n > limit then
		return  n*(b/10)^math.log(n, 10)
	end
	n = math.floor(n)
    -- big decimal doesn't want you to know this one easy trick!
    decimal = tonumber(string.reverse(string.sub(tostring(decimal), 3)))
    local result = to_big(0)
    local place = to_big(0)
    while n > 0 do
        local digit = n % 10
        result = result + (digit * (b^place))
        place = place+1
        n = math.floor(n / 10)
    end
    if decimal then
        place = to_big(-1)
        while decimal > 0 do
            local digit = decimal % 10
            result = result + (digit * (b^place))
            place = place-1
            decimal = math.floor(decimal / 10)
        end
    end
	return result
end
Base10_to_BaseB = Base10_to_BaseB or function(n, b, precision)
    local isnegative = n < 0
    n = math.abs(n)
	if not precision then
		precision = 11
	end
    if n == to_big(0) then return to_big(0) end
	-- silly goose
    if b == to_big(10) then
		return n
	elseif b == to_big(1) then
		-- 1 ninth of 10^n = a number with N amount of digits, all of them being one
        result = 1/9*((to_big(10)^n)-1)
        return to_big(result)
	elseif 10 < b then
		return BaseB_to_Base10(n, b)
    end
    if n > 1e305 then
        return n^math.log(to_big(10), b)
    else
        n = to_number(n)
    end
	local digit = n
    local digitLog = math.floor(math.log(digit,b)) + 1
    digit = to_big(digit)
    n = to_big(n)
    if digitLog < 0 then
        digitLog = 0
    end
    local digits = {}
    local toAdd = {}
    for i = digitLog - 1, -precision - 1, -1 do
        local number = math.floor(digit/(b^i)%b);
        digit = digit - number * b^i
        local digitStr = tostring(number)
        if(digitStr ~= "0" or #digits < digitLog) then
            for d = 1, #toAdd do
                digits[#digits + 1] = toAdd[d]
            end
            digits[#digits+1] = digitStr
            toAdd = {}
        else
            toAdd[#toAdd+1] = "0"
        end
    end
    while #digits < digitLog do
        table.insert(digits, 1, "0")
    end
    if #digits > digitLog then
        table.insert(digits, digitLog + 1, ".")
    end
    result = #digits > 0 and table.concat(digits) or "0"
    if (tonumber(result) ~= tonumber(result)) or (tonumber(result) == math.huge) then
        --[[
        local radix = {}
        local integer = {}
        table.move(digits, 1, digitLog + 1 - 1, 1, integer)
        table.move(digits, digitLog + 1, #digits, 1, radix)
        digit_arrays_to_bignumber(integer, radix)
        ]]--
        result = (isnegative and -1 or 1)*to_big(result)
    else
        result = to_big((isnegative and -1 or 1)*tonumber(result))
    end
    return result
end

function soulwoid.card_eval_status_text_eq(card, eval_type, amt, percent, dir, extra, pref, col, sound, vol, ta)
    if card.area == G.butterfly_jokers and G.deck.cards[1] then
        soulwoid.card_eval_status_text_eq(G.deck.cards[1], eval_type, amt, percent, dir, extra, pref, col, sound, vol, true)
        return
    end
    percent = percent or (0.9 + 0.2*math.random())
    if dir == 'down' then
        percent = 1-percent
    end

    if extra and extra.focus then card = extra.focus end

    local text = ''
    local volume = vol or 1
    local card_aligned = 'bm'
    local y_off = 0.15*G.CARD_H
    if card.area == G.jokers or card.area == G.consumeables then
        y_off = 0.05*card.T.h
    elseif card.area == G.hand or ta then
        y_off = -0.05*G.CARD_H
        card_aligned = 'tm'
    elseif card.area == G.play then
        y_off = -0.05*G.CARD_H
        card_aligned = 'tm'
    elseif card.jimbo then
        y_off = -0.05*G.CARD_H
        card_aligned = 'tm'
    end
    local config = {}
    local delay = 0.65
    local colour = config.colour or (extra and extra.colour) or ( G.C.FILTER )
    local extrafunc = nil
    sound = sound or 'multhit1'--'other1'
    amt = amt
    text = (pref) or ("Mult = "..amt)
    colour = col or G.C.MULT
    config.type = 'fade'
    config.scale = 0.7
    delay = delay*1.25
    if to_big(amt) > to_big(0) or to_big(amt) < to_big(0) then
        if extra and extra.instant then
            if extrafunc then extrafunc() end
            attention_text({
                text = text,
                scale = config.scale or 1,
                hold = delay - 0.2,
                backdrop_colour = colour,
                align = card_aligned,
                major = card,
                offset = {x = 0, y = y_off}
            })
            play_sound(sound, 0.8+percent*0.2, volume)
            if not extra or not extra.no_juice then
                card:juice_up(0.6, 0.1)
                G.ROOM.jiggle = G.ROOM.jiggle + 0.7
            end
        else
            G.E_MANAGER:add_event(Event({ --Add bonus chips from this card
                    trigger = 'before',
                    delay = delay,
                    func = function()
                    if extrafunc then extrafunc() end
                    attention_text({
                        text = text,
                        scale = config.scale or 1,
                        hold = delay - 0.2,
                        backdrop_colour = colour,
                        align = card_aligned,
                        major = card,
                        offset = {x = 0, y = y_off}
                    })
                    play_sound(sound, 0.8+percent*0.2, volume)
                    if not extra or not extra.no_juice then
                        card:juice_up(0.6, 0.1)
                        G.ROOM.jiggle = G.ROOM.jiggle + 0.7
                    end
                    return true
                    end
            }))
        end
    end
    if extra and extra.playing_cards_created then
        playing_card_joker_effects(extra.playing_cards_created)
    end
end

if not (SMODS.Mods["MyDreamJournal"] and SMODS.Mods["MyDreamJournal"].can_load) then
	for _, v in ipairs({'base_mult', 'base_chips'}) do
		table.insert(SMODS.scoring_parameter_keys or SMODS.calculation_keys or {}, v)
	end
end
if not (SMODS.Mods["entr"] and SMODS.Mods["entr"].can_load) and not (SMODS.Mods["MyDreamJournal"] and SMODS.Mods["MyDreamJournal"].can_load) then
    for _, v in ipairs({'eq_mult', 'Eqmult_mod', 'eq_chips', 'Eqchips_mod'}) do
        table.insert(SMODS.scoring_parameter_keys or SMODS.calculation_keys or {}, v)
    end
end

for _, v in ipairs({'divide_mult', 'divide_chips', 'subtract_mult', 'subtract_chips'}) do
    table.insert(SMODS.scoring_parameter_keys or SMODS.calculation_keys or {}, v)
end

local keyhook = SMODS.calculate_individual_effect
SMODS.calculate_individual_effect = function(effect, scored_card, key, amount, from_edition)
	if not (SMODS.Mods["entr"] and SMODS.Mods["entr"].can_load) then
		if (key == 'eq_mult' or key == 'Eqmult_mod') then
			mult = mod_mult(amount)
			if not Talisman or not Talisman.config_file.disable_anims then
				soulwoid.card_eval_status_text_eq(scored_card or effect.card or effect.focus, 'mult', amount, percent, nil, nil, "Mult = "..amount, G.C.RED)
			end
			return true
		end
		if (key == 'eq_chips' or key == 'Eqchips_mod') then
			hand_chips = mod_chips(amount)
			if not Talisman or not Talisman.config_file.disable_anims then
				soulwoid.card_eval_status_text_eq(scored_card or effect.card or effect.focus, 'chips', amount, percent, nil, nil, "Chips = "..amount, G.C.BLUE)
			end
			return true
		end
	end
	if not (SMODS.Mods["MyDreamJournal"] and SMODS.Mods["MyDreamJournal"].can_load) then
        if key == 'base_mult' then
            local mults = SMODS.Scoring_Parameters["mult"]
            local formeramount = amount
            if amount ~= 10 then
                amount = Base10_to_BaseB(mults.current, amount)
                mult = mod_mult(amount)
            end
            if not Talisman or not Talisman.config_file.disable_anims then
                soulwoid.card_eval_status_text_eq(scored_card or effect.card or effect.focus, 'mult', amount, percent, nil, nil, "Mult = Base "..formeramount, G.C.RED)
            end
            return true
        end
        if key == 'base_chips' then
            local chips = SMODS.Scoring_Parameters["chips"]
            local formeramount = amount
            if amount ~= 10 then
                amount = Base10_to_BaseB(chips.current, amount)
                hand_chips = mod_chips(amount)
            end
            if not Talisman or not Talisman.config_file.disable_anims then
                soulwoid.card_eval_status_text_eq(scored_card or effect.card or effect.focus, 'chips', amount, percent, nil, nil, "Chips = Base "..formeramount, G.C.BLUE)
            end
            return true
        end
	end
    if (key == 'divide_mult') then
        if amount == 0 or amount == to_big(0) then
            mult = mod_mult(0)
        else
            mult = mod_mult(mult/amount)
        end
        if not Talisman or not Talisman.config_file.disable_anims then
            soulwoid.card_eval_status_text_eq(scored_card or effect.card or effect.focus, 'mult', amount, percent, nil, nil, "÷"..amount.." Mult", G.C.RED)
        end
        return true
    end
    if (key == 'divide_chips') then
        if amount == 0 or amount == to_big(0) then
            hand_chips = mod_chips(0)
        else
            hand_chips = mod_chips(mult/amount)
        end
        if not Talisman or not Talisman.config_file.disable_anims then
            soulwoid.card_eval_status_text_eq(scored_card or effect.card or effect.focus, 'chips', amount, percent, nil, nil, "÷"..amount.." Chips", G.C.BLUE)
        end
        return true
    end
    if (key == 'subtract_mult') then
        mult = mod_mult(mult-amount)
        if not Talisman or not Talisman.config_file.disable_anims then
            soulwoid.card_eval_status_text_eq(scored_card or effect.card or effect.focus, 'mult', amount, percent, nil, nil, "-"..amount.." Mult", G.C.RED)
        end
        return true
    end
    if (key == 'subtract_chips') then
        hand_chips = mod_chips(hand_chips-amount)
        if not Talisman or not Talisman.config_file.disable_anims then
            soulwoid.card_eval_status_text_eq(scored_card or effect.card or effect.focus, 'chips', amount, percent, nil, nil, "-"..amount.." Chips", G.C.BLUE)
        end
        return true
    end
	local ret = keyhook(effect, scored_card, key, amount, from_edition)
	if ret then return ret end
end
for _, v in ipairs({'divide_mult', 'divide_chips', 'subtract_mult', 'subtract_chips', 'eq_mult', 'eq_chips', 'base_mult', 'base_chips', 'division', 'subtraction', 'random', 'round_up', 'function'}) do
    SMODS.Attribute {
        key = v
    }
end

SMODS.Joker {
    key = "goldenratio",
    pos = { x = 0, y = 0 },
    atlas = "crcr_atypical",
    pronouns = 'it_its',
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 4,
    config = { extra = { goldenratio = (1+math.sqrt(5))/2 }, },
    mechanics = { "atypical_operation", },
    attributes = { "division", "eq_mult" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.goldenratio, ((card.ability.extra.goldenratio ~= 0 or card.ability.extra.goldenratio ~= to_big(0)) and ((G.GAME.current_round and G.GAME.current_round.current_hand and G.GAME.current_round.current_hand.chips and (to_big(G.GAME.current_round.current_hand.chips) or tonumber(G.GAME.current_round.current_hand.chips))) or 0)/card.ability.extra.goldenratio) or 0 } }
    end,
    calculate = function(self, card, context)
        if context.initial_scoring_step then
            return {
                eq_mult = ((card.ability.extra.goldenratio ~= 0 or card.ability.extra.goldenratio ~= to_big(0)) and hand_chips/card.ability.extra.goldenratio) or 0
            }
        end
    end
}

-- reference to https://www.tumblr.com/jennamoran/767737410170847232/numerical-alert-the-number-137-has
SMODS.Joker {
    key = "numerical_alert",
    pos = { x = 1, y = 1 },
    atlas = "crcr_atypical",
    pronouns = 'she_her',
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 3,
    config = { extra = { base = (math.sqrt(581)-7)/2 }, },
    mechanics = { "atypical_operation", },
    attributes = { "base_chips" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { tostring(card.ability.extra.base) } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                base_chips = card.ability.extra.base
            }
        end
    end
}

SMODS.Joker {
    key = "swagman",
    pos = { x = 0, y = 1 },
    atlas = "crcr_atypical",
    pronouns = 'they_them',
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 8,
    config = { extra = { base = 2, reciprocal = 1 }, },
    mechanics = { "atypical_operation", },
    attributes = { "xmult", "division" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.base, card.ability.extra.reciprocal, card.ability.extra.base+(card.ability.extra.reciprocal/((G.GAME.dollars ~= 0 and G.GAME.dollars ~= to_big(0) and G.GAME.dollars) or 1)) } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                xmult = card.ability.extra.base+(card.ability.extra.reciprocal/((G.GAME.dollars ~= 0 and G.GAME.dollars ~= to_big(0) and G.GAME.dollars) or 1))
            }
        end
    end
}

function ordinal_numbers(n)
  local ordinal, digit = {"st", "nd", "rd"}, string.sub(n, -1)
  if tonumber(digit) > 0 and tonumber(digit) <= 3 and string.sub(n,-2) ~= 11 and string.sub(n,-2) ~= 12 and string.sub(n,-2) ~= 13 then
    return n .. ordinal[tonumber(digit)]
  else
    return n .. "th"
  end
end

SMODS.Joker {
    key = "onion",
    pos = { x = 1, y = 0 },
    atlas = "crcr_atypical",
    pronouns = 'it_its',
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 5,
    config = { extra = { base = 2, reciprocal = 1, nroot = 9, nroot_loss = 1 }, },
    mechanics = { "atypical_operation", },
    attributes = { "food", "xchips", "division" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.base, card.ability.extra.reciprocal, ordinal_numbers(card.ability.extra.nroot), card.ability.extra.nroot_loss, card.ability.extra.base+(card.ability.extra.reciprocal/((G.GAME.dollars ~= 0 and G.GAME.dollars ~= to_big(0) and G.GAME.dollars) or 1)^(1/card.ability.extra.nroot)),
        colours = {
            G.C.CHIPS
        }
    } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            if card.ability.extra.nroot - card.ability.extra.nroot_loss <= 0 then
                SMODS.destroy_cards(card, nil, nil, true)
                return {
                    message = localize('k_eaten_ex'),
                    colour = G.C.RED
                }
            else
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra, -- the table that has the value you are changing in
                    ref_value = "nroot", -- the key to the value in the ref_table
                    scalar_value = "nroot_loss", -- the key to the value to scale by, in the ref_table by default
                    operation = "-",
                    scaling_message = {
                        message = localize("k_downgrade_ex"),
                        colour = G.C.RED
                    }
                })
            end
        end
        if context.joker_main then
            -- STOP POSTING ABOUT DIVISIONS BY ZERO IM TIRED OF SEEING IT
            if card.ability.extra.nroot - card.ability.extra.nroot_loss <= 0 then
                SMODS.destroy_cards(card, nil, nil, true)
                return {
                    message = localize('k_eaten_ex'),
                    colour = G.C.RED
                }
            else
                return {
                    xchips = card.ability.extra.base+(card.ability.extra.reciprocal/((G.GAME.dollars ~= 0 and G.GAME.dollars ~= to_big(0) and G.GAME.dollars) or 1)^(1/card.ability.extra.nroot))
                }
            end
        end
    end
}

-- waves below act like math.sin, but for their respective wave type

function squareWave(x)
    x = math.sin(x)
    if x > 0 then
        return 1
    elseif x < 0 then
        return -1
    else
        return 0
    end
end

function sawWave(x)
    return x % (2*math.pi) * 1/math.pi - 1
end

function triangleWave(x)
    return 2 * math.abs((x-math.pi/2) % (2*math.pi) * 1/math.pi - 1) - 1
end

local validwaves = {
    "sin",
    "sqr",
    "saw",
    "tri"
}
local scoreParams = {
    "Mult",
    "Chips"
}

-- scoreop1 is what this joker uses to input into the wave function, scoreop2 is which scoreparam it actually affects
SMODS.Joker {
    key = "waveform",
    pos = { x = 2, y = 0 },
    atlas = "crcr_atypical",
    pronouns = 'they_them',
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 6,
    config = { extra = { wave = "sin", add = 2, scoreop1 = "Mult", scoreop2 = "Mult" }, },
    mechanics = { "atypical_operation", },
    attributes = { "xmult", "xchips", "function", "random" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        local color
        if card.ability.extra.scoreop2 == "Mult" then
            color = G.C.MULT
        elseif card.ability.extra.scoreop2 == "Chips" then
            color = G.C.CHIPS
        end
        return { vars = { card.ability.extra.wave, card.ability.extra.add, card.ability.extra.scoreop1, card.ability.extra.scoreop2,
        colours = {
            color
        }
        } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            card.ability.extra.wave = validwaves[pseudorandom("sin", 1, #validwaves)]
            card.ability.extra.scoreop1 = scoreParams[pseudorandom("sqr", 1, #scoreParams)]
            card.ability.extra.scoreop2 = scoreParams[pseudorandom("tri", 1, #scoreParams)]
            card:juice_up(0.8, 0.8)
        end
        if context.joker_main then
            local baseNumber = 0
            local waveFunc = math.sin
            if card.ability.extra.wave == "sin" then
                waveFunc = math.sin
            elseif card.ability.extra.wave == "sqr" then
                waveFunc = squareWave
            elseif card.ability.extra.wave == "saw" then
                waveFunc = sawWave
            elseif card.ability.extra.wave == "tri" then
                waveFunc = triangleWave
            end
            -- ughhhh i hate variables!!!
            if card.ability.extra.scoreop1 == "Mult" then
                baseNumber = mult
            elseif card.ability.extra.scoreop1 == "Chips" then
                baseNumber = hand_chips
            end
            if card.ability.extra.scoreop2 == "Mult" then
                return {
                    xmult = waveFunc(baseNumber)+card.ability.extra.add
                }
            elseif card.ability.extra.scoreop2 == "Chips" then
                return {
                    xchips = waveFunc(baseNumber)+card.ability.extra.add
                }
            end
        end
    end
}

SMODS.Joker {
    key = "euclid",
    pos = { x = 3, y = 0 },
    soul_pos = { x = 3, y = 1 },
    atlas = "crcr_atypical",
    pronouns = 'he_him',
    rarity = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 20,
    config = { extra = { base_min = 5, base_max = 9.99, selection = {5.01}, selected_base = "5.01" }, },
    mechanics = { "atypical_operation", },
    attributes = { "base_mult", "random" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        local mulch = {n = G.UIT.T, config = {colour = G.C.MULT, scale = 0.32, ref_table = card.ability.extra, ref_value = "selected_base"}}
        return { vars = { card.ability.extra.base_min, card.ability.extra.base_max, elements = {mulch} } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                base_mult = card.ability.extra.base_min + pseudorandom("SCP") * (card.ability.extra.base_max - card.ability.extra.base_min)
            }
        end
    end,
    update = function (self, card, dt)
		local secret = math.floor(9.99*(G.TIMERS.REAL - dt))%8
        local selection_table = card.ability.extra.selection
        local mini = card.ability.extra.base_min
        local maxi = card.ability.extra.base_max
        if selection_table[1] ~= mini or selection_table[#selection_table] ~= maxi then
            card.ability.extra.selection = {}
            selection_table = card.ability.extra.selection
            for i = mini*100, maxi*100 do
                selection_table[#selection_table + 1] = normalize_character_count_of_decimal_numbers(i/100)
            end
        end
		if card.ability.secret ~= secret then
			card.ability.secret = secret
            card.ability.extra.selected_base = selection_table[math.random(1, #selection_table)]
		end
	end
}

local function split(str)
    local returnTable = {}
    for i = 1, #str do
        returnTable[#returnTable + 1] = str:sub(i, i)
    end
    return returnTable
end

function SumOfAllVisibleDigits(n)
    n = split(string.gsub(number_format(n), "[^0-9]+", ""))
    local returnal = 0
    for i, v in ipairs(n) do
        returnal = returnal+tonumber(v)
    end
    return returnal
end

SMODS.Joker {
    key = "wunker",
    pos = { x = 0, y = 2 },
    atlas = "crcr_atypical",
    pronouns = 'it_its',
    rarity = 1,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 5,
    config = { extra = { }, },
    mechanics = { "atypical_operation" },
    attributes = { "mult", "function" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                mult = SumOfAllVisibleDigits(mult)
            }
        end
    end
}
-- https://www.youtube.com/watch?v=8FcVuETJos0
SMODS.Joker {
    key = "loggeir",
    pos = { x = 1, y = 2 },
    atlas = "crcr_atypical",
    pronouns = 'he_him',
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 5,
    config = { extra = { divisor = 2, stored = 0 }, },
    mechanics = { "atypical_operation", },
    attributes = { "mult", "boss_blind", "divide_mult", "division" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.divisor, card.ability.extra.stored, } }
    end,
    calculate = function(self, card, context)
        if context.joker_main and G.GAME.blind then
            if not G.GAME.blind.boss then
                if card.ability.extra.divisor == 0 then
                    card.ability.extra.stored = 0
                else
                    card.ability.extra.stored = card.ability.extra.stored+(mult-(mult/card.ability.extra.divisor))
                end
                return {
                    divide_mult = card.ability.extra.divisor
                }
            else
                local old_stored = card.ability.extra.stored
                card.ability.extra.stored = 0
                 return {
                    mult = old_stored
                }
            end
        end
    end
}
-- https://www.youtube.com/watch?v=DdBpVhJ_XvU
SMODS.Joker {
    key = "bambi_nostalgic",
    pos = { x = 2, y = 1 },
    atlas = "crcr_atypical",
    pronouns = 'she_her',
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 5,
    config = { extra = { min_mult = 0, max_mult = 26, stored = 0, selection = {}, selected_number = "26.0" }, },
    mechanics = { "atypical_operation", },
    attributes = { "mult", "boss_blind", "subtract_mult", "division" }, -- how do you do attributes help
    crcr_credits = {
        art = "Marshii",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        local mulch = {n = G.UIT.T, config = {colour = G.C.MULT, scale = 0.32, ref_table = card.ability.extra, ref_value = "selected_number"}}
        return { vars = { card.ability.extra.min_mult, card.ability.extra.max_mult, card.ability.extra.stored, elements = {mulch} } }
    end,
    calculate = function(self, card, context)
        if context.joker_main and G.GAME.blind then
            if not G.GAME.blind.boss then
                local rng = pseudorandom("https://www.youtube.com/watch?v=DdBpVhJ_XvU", card.ability.extra.min_mult, card.ability.extra.max_mult)
                card.ability.extra.stored = card.ability.extra.stored+rng
                return {
                    subtract_mult = rng
                }
            else
                local old_stored = card.ability.extra.stored
                card.ability.extra.stored = 0
                 return {
                    mult = old_stored
                }
            end
        end
    end,
    update = function (self, card, dt)
		local secret = math.floor(9.99*(G.TIMERS.REAL - dt))%8
        local selection_table = card.ability.extra.selection
        local mini = card.ability.extra.min_mult
        local maxi = card.ability.extra.max_mult
        if selection_table[1] ~= mini or selection_table[#selection_table] ~= maxi then
            card.ability.extra.selection = {}
            selection_table = card.ability.extra.selection
            for i = mini*100, maxi*100 do
                selection_table[#selection_table + 1] = normalize_character_count_of_decimal_numbers(i/100)
            end
        end
		if card.ability.secret ~= secret then
			card.ability.secret = secret
            card.ability.extra.selected_number = selection_table[math.random(1, #selection_table)]
		end
	end
}

SMODS.Joker {
    key = "nonagon",
    pos = { x = 3, y = 3 },
    atlas = "crcr_atypical",
    pronouns = 'it_its',
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pixel_size = { w = 71, h = 69 },
    cost = 9,
    config = { extra = { power_round = 3 }, },
    mechanics = { "atypical_operation", },
    attributes = { "eq_mult", "eq_chips", "round_up" }, -- how do you do attributes help
    crcr_credits = {
        art = "Soulware",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.power_round } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                eq_mult = (mult >= 1) and card.ability.extra.power_round^math.ceil(math.log(mult, card.ability.extra.power_round)) or 0,
                eq_chips = (hand_chips >= 1) and card.ability.extra.power_round^math.ceil(math.log(hand_chips, card.ability.extra.power_round)) or 0
            }
        end
    end
}

SMODS.Joker {
    key = "modulo",
    pos = { x = 2, y = 3 },
    atlas = "crcr_atypical",
    pronouns = 'it_its',
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { modulo_by_and_times = 3, }, },
    cost = 4,
    mechanics = { "atypical_operation", },
    attributes = { "xmult", "xchips" }, -- how do you do attributes help
    crcr_credits = {
        art = "Soulware",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { math.floor(card.ability.extra.modulo_by_and_times+0.5), math.floor(card.ability.extra.modulo_by_and_times-0.5) } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local multmult = 1
            local chipschips = 1
            if mult%math.floor(card.ability.extra.modulo_by_and_times+0.5) == math.floor(card.ability.extra.modulo_by_and_times-0.5) then
                multmult = math.floor(card.ability.extra.modulo_by_and_times+0.5)
            end
            if hand_chips%math.floor(card.ability.extra.modulo_by_and_times+0.5) == math.floor(card.ability.extra.modulo_by_and_times-0.5) then
                chipschips = math.floor(card.ability.extra.modulo_by_and_times+0.5)
            end
            return {
                xmult = multmult,
                xchips = chipschips
            }
        end
    end
}

SMODS.Joker {
    key = "noyouarentgettingaofficalnamehaha",
    pos = { x = 0, y = 0 },
    atlas = "crcr_gon",
    pronouns = 'it_its',
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    cost = 7,
    pixel_size = { w = 71, h = 71 },
    config = { extra = { power_round_min = 1.25, power_round_max = 3.11, woke_table = { 1,26 }, selected_number = 1.25, name_table = { "Oligo", "Pauci", "Multi", "Pluri" }, selected_name = "LOSTMEDIA" }, },
    mechanics = { "atypical_operation", },
    attributes = { "eq_mult", "eq_chips", "round_up", "random" }, -- how do you do attributes help
    crcr_credits = {
        art = "Soulware",
        code = "Soulware",
    },
    loc_vars = function(self, info_queue, card)
        local chips = {n = G.UIT.T, config = {colour = G.C.CHIPS, scale = 0.32, ref_table = card.ability.extra, ref_value = "selected_number"}}
        local mulch = {n = G.UIT.T, config = {colour = G.C.MULT, scale = 0.32, ref_table = card.ability.extra, ref_value = "selected_number"}}
        --[[local itsallinaname = {
                n = G.UIT.O,
                config = {
                    object = DynaText({
                        string = {
                            { string = 'Oligo', colour = G.C.WHITE }, { string = 'Pauci', colour = G.C.BLACK }, { string = "Multi", colour = G.C.BLACK }, { string = 'Pluri', colour = G.C.BLACK }, },
                        colours = { G.C.UI.TEXT_DARK },
                        pop_in_rate = 9999999,
                        silent = true,
                        random_element = true,
                        pop_delay = 0,
                        shadow = false,
                        scale = 0.59,
                        min_cycle_time = 0
                    })
                }
            }]]--
        local itsallinaname = {n = G.UIT.T, config = {colour = G.C.WHITE, scale = 0.59, ref_table = card.ability.extra, ref_value = "selected_name", shadow = true}}
        return { vars = { card.ability.extra.power_round_min, card.ability.extra.power_round_max, elements = {chips, mulch, itsallinaname} } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local rng = card.ability.extra.power_round_min + pseudorandom("U+1F480") * (card.ability.extra.power_round_max - card.ability.extra.power_round_min)
            return {
                eq_mult = (mult >= 1) and rng^math.ceil(math.log(mult, rng)) or 0,
                eq_chips = (hand_chips >= 1) and rng^math.ceil(math.log(hand_chips, rng)) or 0
            }
        end
    end,
    update = function (self, card, dt)
        if self.discovered or card.params.bypass_discovery_center then
            local secret = math.floor(9.99*(G.TIMERS.REAL - dt))%8
            if card.ability.extra.woke_table[1] ~= card.ability.extra.power_round_min or card.ability.extra.woke_table[#card.ability.extra.woke_table] ~= card.ability.extra.power_round_max then
                card.ability.extra.woke_table = {}
                for i = card.ability.extra.power_round_min*100, card.ability.extra.power_round_max*100 do
                    card.ability.extra.woke_table[#card.ability.extra.woke_table + 1] = normalize_character_count_of_decimal_numbers(i/100)
                end
            end
            if card.ability.secret ~= secret then
                card.children.center:set_sprite_pos({ x = math.random(0, 7), y = 0})
                card.ability.secret = secret
                card.ability.extra.selected_number = card.ability.extra.woke_table[math.random(1, #card.ability.extra.woke_table)]
                card.ability.extra.selected_name = card.ability.extra.name_table[math.random(1, #card.ability.extra.name_table)]
            end
        end
	end
}
