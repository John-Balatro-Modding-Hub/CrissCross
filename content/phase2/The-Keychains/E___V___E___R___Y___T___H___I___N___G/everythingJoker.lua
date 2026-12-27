--[[
When this Joker is Cranked, spin a Wheel with numbers 1-(amount of hats applied to held Jokers + 1)
and Imbue Floor(Minimum(HighestNumberOnAllCurrentlyFaceUpDieFaces*7/NumberSpun, 15)) random cards in full deck
The first hand each Alternate Blind where one of this Joker’s Imbued cards with a Status scores,
Inject 100% of the blind’s Score to the Cache Slots and disable the vanilla shop for this round
]]

local allMechs = function()
    local mechs = {}
    for k,v in pairs(CrissCross.Mechanics) do
        mechs[#mechs+1] = (v.mod.prefix == "crcr") and v.original_key
        if not mechs[#mechs] then mechs[#mechs] = nil end
    end
    return mechs
end

SMODS.Font{
    key = "numbers",
    path = "phase2/The-Keychains/pixel-numbers.ttf"
}

SMODS.Atlas{
    key = "prizecoin",
    path = "phase2/The-Keychains/prizecoin.png",
    px = 50,
    py = 50
}

local gc = copy_table(G.C)
local gc_fix = {}
for k,v in pairs(gc) do
    print{"v:",v,"v type",type(v),"v1 type",type(v[1])}
    if v[1] and not (type(v[1]) == "table") then
        gc_fix[#gc_fix+1] = copy_table(v)
    end
end
gc = nil


CrissCross.Prize{
    key = "number",
    atlas = "crcr_prizecoin",
    config = {extra = {number = 0}},
    loc_vars = function(self, info_queue, card)
        return{vars={card.ability.extra.number}}
    end,
    use = function(self, card, area)
        return{number = card.ability.extra.number}
    end,
    set_sprites = function(self, card, front)
        G.E_MANAGER:add_event(Event({
            blockable = false,
            func = function()
                --lowk I want this to always be centered and to resize with the main sprite but this is my first canvassprite
                card.canvas_text = SMODS.CanvasSprite {
                    text_colour = gc_fix[(card.ability.extra.number%#gc_fix)+1],
                    ref_table = card.ability.extra,
                    ref_value = "number",
                    text_font = "crcr_numbers",
                    text_h_align = "left",
                    text_transform = {37.5,37.5,0,1.65,}
                }
                return true
            end
        }))
    end
}

local cchook = SMODS.create_card
SMODS.create_card = function(args)
    local qKey = args.key and string.sub(args.key,1,14)
    local qAbility = qKey == "pz_crcr_number" and tonumber(string.sub(args.key,15))
    if qKey == "pz_crcr_number" then args.key = qKey end
    local res = cchook(args)
    if qAbility then res.ability.extra.number = qAbility end
    return res
end

SMODS.Joker{
    key = "smashbrosrevealorsomethingidk",
    display_size = {w = 71,h = 95},
    rarity = 3,
    cost = 20,

    blueprint_compat = false,
    demicoloncompat = true,

    crcr_credits = {
        art = {"CrissCross Team"},
        code = "The Proto System",
		team = "The Keychains",
    },

    config = {
        max_highlighted = 0,
        extra = {
            wheelMaxPlus = 1,
            imbueMax = 15,
            wheelRes = 0,
            souljaboytellem = 0,
            spriteLoop = {
                step = 0,
                nextChangeStep = 25
            }
        }
    },

    mechanics = allMechs(),
    attributes = {"score","shop","crcr_delrice_imbuing"},

    loc_vars =function (self, info_queue, card)
        --#1#, ty minty :3
        local hatcount = 0
        if G.jokers and G.jokers.cards then
            for _,v in ipairs(G.jokers.cards) do
                if v.ability.crcr_hats then hatcount = hatcount + #v.ability.crcr_hats end
            end
        end
        --#2#
        local highFace = 0
        if G.crcr_dice_area and G.crcr_dice_area.cards then
            for _,v in ipairs(G.crcr_dice_area.cards) do
                if v.ability.crcr_die_current_roll then
                    local face = CrissCross.Dice.AllFaces[v.ability.crcr_die_current_roll.key]
                    local num = face and face.crcr_number
                    if num and num > highFace then
                       highFace = num
                    end
                end
            end
        end
        --#4-6#
        local calcs = {}
        for i = 1, hatcount + 1 do
            calcs[#calcs+1] = highFace * 7
            calcs[#calcs] = calcs[#calcs] / i
        end
        local min = math.floor(calcs[1])
        local avg = 0
        for i=1, #calcs do
            avg = avg + calcs[i]
        end
        avg = math.floor(avg/#calcs)
        local max = math.floor(calcs[#calcs])
        return{vars = {hatcount,highFace,card.ability.extra.imbueMax,((min<15) and min) or 15,((avg<15)and avg)or 15,((max<15)and max)or 15}}
    end,
    crank = function(self,card,source)
        local sae = card.ability.extra
        sae.souljaboytellem = (sae.souljaboytellem or 0) + 1
        --ty minty :3
        local hatcount = 0
        for _,v in ipairs(G.jokers.cards) do
            if v.ability.crcr_hats then hatcount = hatcount + #v.ability.crcr_hats end
        end
        --
        local wheelChoiche = {}
        for i = 1, hatcount + sae.wheelMaxPlus do
            wheelChoiche[#wheelChoiche+1] = "pz_crcr_number"..i
        end
        local choiches = hatcount + sae.wheelMaxPlus
        CrissCross.Wheel.spin_wheel({card = card, ref_table = sae, ref_value = "wheelRes", duration = 3.5, count = choiches, forced_keys = wheelChoiche})
        local highFace = 0
        if G.crcr_dice_area.cards then
            for _,v in ipairs(G.crcr_dice_area.cards) do
                local curFace = CrissCross.Dice.AllFaces[v.ability.crcr_die_current_roll.key].crcr_number
                highFace = ((curFace > highFace) and curFace) or highFace
            end
        end
        local step4 = math.floor(math.min(((highFace * 7) / sae.wheelRes.number), sae.imbueMax))
        --[[local imbueCards = {}
        for i=1, step4 do
            local imbue = pseudorandom_element(G.playing_cards,"crcr_everythingj",{
                in_pool = function (v, args)
                    return not v.ability.cutie_mark
                end
            })
            imbue.ability.crcr_cutie_mark = "WcDonalds"
            imbueCards[#imbueCards+1] = imbue
        end
        for _,v in ipairs(G.playing_cards) do
            v.ability.crcr_cutie_mark = nil
        end
        CrissCross.Developers.cheekyrotter.imbue(self,card,nil,nil,imbueCards,false)
        couldnt remove imbue button]]
        sae.max_highlighted = step4
    end,
    calculate = function (self, card, context)
        if context.joker_main and G.GAME.current_round.hands_played == 0 and G.GAME.blind.config.blind.chunks_is_skip_blind then
            local youre_winner = false
            for _,v in ipairs(context.scoring_hand) do
                if CrissCross.Developers.cheekyrotter.is_imbued_by(card, v) and v.ability.crcr_wdg_statuses[1] then
                    youre_winner = true
                end
            end
            -- "injecting"
            if youre_winner then
                G.E_MANAGER:add_event(Event({
                    blocking = false,
                    func = function()
                        card:juice_up()
                        play_sound("crcr_sqx_p2editor_blip_1")
                        G.GAME.crcr_shop_ban = true
                        G.crcr_cache:change_size(G.GAME.chunks_alt_score.rewards[1].score)
                        if G.STATE == G.STATES.SELECTING_HAND then
                            G.GAME.chips = G.GAME.blind.chips
                            G.STATE = G.STATES.HAND_PLAYED
                            G.STATE_COMPLETE = true
                            end_round()
                            return true
                        end
                    end
                }))
            end
        end
    end,
    update = function(self,card,dt)
        local caesl = card.ability.extra.spriteLoop
        caesl.step = caesl.step+1
        caesl.nextChangeStep = caesl.nextChangeStep or 25
        if caesl.step == caesl.nextChangeStep then
            local crisscrossjokers = {}
            for k, v in pairs(SMODS.Center.obj_table) do
                if v.mod and
                v.mod.id == "criss_cross" and
                v.key ~= "j_crcr_smashbrosrevealorsomethingidk"
                and v.atlas and SMODS.Atlases[v.atlas] then
                    if SMODS.Atlases[v.atlas].px == 71 and SMODS.Atlases[v.atlas].py == 95 then
                        if SMODS.get_atlas_sprite_class(v.atlas) == Sprite then
                            crisscrossjokers[#crisscrossjokers+1] = v
                        end
                    end
                end
            end
            local joker = crisscrossjokers[math.random(#crisscrossjokers)]
            if card.children.center then card.children.center:remove() end
            card.children.center = SMODS.create_sprite(card.T.x, card.T.y, card.T.w, card.T.h, SMODS.Atlases[joker.atlas], joker.pos)
            card.children.center.states.hover = card.states.hover
            card.children.center.states.click = card.states.click
            card.children.center.states.drag = card.states.drag
            card.children.center.states.collide.can = false
            card.children.center:set_role({ major = card, role_type = 'Glued', draw_major = card })
            if joker.soul_pos and not card.children.floating_sprite then
                card.children.floating_sprite = Sprite(card.T.x, card.T.y, card.T.w, card.T.h, SMODS.Atlases[joker.soul_atlas or joker.atlas], joker.soul_pos)
                card.children.floating_sprite.role.draw_major = self
                card.children.floating_sprite.states.hover.can = false
                card.children.floating_sprite.states.click.can = false
                card.children.floating_sprite:set_role({ major = card, role_type = 'Glued', draw_major = card })
            elseif card.children.floating_sprite then
                card.children.floating_sprite:remove()
                card.children.floating_sprite = nil
            end
            caesl.nextChangeStep = pseudorandom("crcr_everythingj_nextSpriteChange",25,160)
            caesl.step = 0
        end
    end
}
