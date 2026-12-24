CrissCross.Wheel = CrissCross.Wheel or {}

function CrissCross.Wheel.setup_wheel(t)
    t.container.crcr_wheel = {last_spun = 0, stop = 0, mult = 0, spinning = false}
end

function CrissCross.Wheel.create_wheel(t)
    t.scale = t.scale or 3.0
    t.container.wheel_sprite = Sprite(0,0,t.scale,t.scale,G.ASSET_ATLAS[t.atlas or 'crcr_wheel'],t.pos or {x=1,y=0})
    t.container.wheel_sprite:define_draw_steps({
        {shader = 'dissolve', shadow_height = 0.05},
        {shader = 'dissolve'}
    })

    if not t.casino then
        t.container.CRCR_WHEEL = UIBox{
            definition = CrissCross.Wheel.create_wheel_UI(t.container.wheel_sprite),
            config = {
                align = "cm",
                major = G.ROOM_ATTACH,
                bond = 'Weak',
                offset = {x=0, y=-18.5}
            }
        }

        local _x = t.card and (t.card.T.x - t.container.CRCR_WHEEL.T.x - t.card.T.w/2) or 0
        _x = _x + (t.offset and t.offset.x or 0)

        t.container.CRCR_WHEEL.alignment.offset.x = _x
        t.container.CRCR_WHEEL.alignment.offset.y = t.container.CRCR_WHEEL.alignment.offset.y + (t.offset and t.offset.y or 0)
        
        t.container.wheel_prizes = CardArea(0, -10, 0, 0, {card_limit = t.count or 8, type = 'title', highlight_limit = 0, crcr_wheel_prizes = true})
    else
        G.casino_prizes = CardArea(0, -10, 0, 0, {card_limit = t.count or 8, type = 'title', highlight_limit = 0, crcr_wheel_prizes = true})
    end

    local _cardarea = G.casino_prizes or t.container.wheel_prizes


    wheel_update_ref = t.container.wheel_sprite.update
    function t.container.wheel_sprite:update(dt)
        if G.TIMERS.REAL <= t.container.crcr_wheel.stop then
            t.container.crcr_wheel.spinning = true
            local _wt = G.TIMERS.REAL - t.container.crcr_wheel.last_spun
            self.T.r = (t.container.crcr_wheel.mult * math.exp((-(1/(t.duration/G.SETTINGS.GAMESPEED)))*_wt)*_wt)

            if (self.T.r - math.floor(self.T.r/(math.pi/((t.count or 8)/2)))*(math.pi/((t.count or 8)/2))) > 0.01 then
                t.container.crcr_wheel.play_sound = true
            elseif t.container.crcr_wheel.play_sound then
                t.container.crcr_wheel.play_sound = false
                G.E_MANAGER:add_event(Event({ trigger = 'immediate', blockable = false, func = function() play_sound('card1', 1.6, 0.15) return true end}))
            end
        elseif  t.container.crcr_wheel.spinning then
            local ranged = self.T.r - (math.floor(self.T.r/(2*math.pi))*2*math.pi)
            local winner = math.ceil(ranged/(math.pi/((t.count or 8)/2)))
            G.E_MANAGER:add_event(Event({ trigger = 'immediate', blockable = false, func = function() play_sound('timpani', 1.0, 0.4) return true end}))
            if _cardarea.cards[winner] then
                t.container.winning_card = _cardarea.cards[winner]
                G.E_MANAGER:add_event(Event({ trigger = 'immediate', blockable = false, func = function() t.container.winning_card:juice_up() return true end}))
            end
            t.container.crcr_wheel.spinning = false
        end

        for k, v in ipairs(_cardarea.cards) do
            v.T.x = -((t.scale/3.0)*1.4)*math.sin(self.T.r - ((((2*k)-1)*math.pi)/(t.count or 8))) + self.T.x + self.T.w/2 - v.T.w/2
            v.T.y = ((t.scale/3.0)*1.4)*math.cos(self.T.r - ((((2*k)-1)*math.pi)/(t.count or 8))) + self.T.y + self.T.h/2 - v.T.h/2
        end

        t.container.wheel_sprite.crcr_wheel_extra.T.x = t.container.wheel_sprite.T.x
        t.container.wheel_sprite.crcr_wheel_extra.T.y = t.container.wheel_sprite.T.y
        return wheel_update_ref(self, dt)
    end

    t.container.wheel_sprite.crcr_wheel_extra = Sprite(t.container.wheel_sprite.T.x,t.container.wheel_sprite.T.y,t.container.wheel_sprite.T.w,t.container.wheel_sprite.T.h,G.ASSET_ATLAS['crcr_wheel'],{x=0,y=0})
    t.container.wheel_sprite.crcr_wheel_extra:define_draw_steps({
        {shader = 'dissolve', shadow_height = 0.05},
        {shader = 'dissolve'}
    })

    t.container.wheel_sprite.crcr_wheel_extra.role.major = t.container.wheel_sprite
    t.container.wheel_sprite.crcr_wheel_extra.role.bond = "Strong"
    t.container.wheel_sprite.crcr_wheel_extra.T.x = t.container.wheel_sprite.T.x
    t.container.wheel_sprite.crcr_wheel_extra.T.y = t.container.wheel_sprite.T.y
end

function CrissCross.Wheel.spin_wheel(t)
    local ret = {}
    t = t or {}
    t.container = t.container or t.card or nil

    if (G.GAME.crcr_enabled_mechanics or {})['wheel'] and t.container then
        if t.card then t.card:juice_up() end
        t.container.crcr_wheel = t.container.crcr_wheel or {last_spun = 0, stop = 0, mult = 0, spinning = false}
        t.duration = t.duration or 5
        CrissCross.Wheel.create_wheel(t)
        CrissCross.Wheel.populate_wheel(t)

        local _x = t.card and t.card.T.x or 0
        _x = _x + (t.offset and t.offset.x or 0)

        t.container.crcr_wheel.mult = t.forced_mult or (18 + 2*(pseudorandom('crcr_wheel')*(17.1/(1/(2/t.duration)))))
        
        local winner = (t.container.crcr_wheel.mult * math.exp((-(1/(t.duration/G.SETTINGS.GAMESPEED)))*t.duration/G.SETTINGS.GAMESPEED)*t.duration/G.SETTINGS.GAMESPEED)
        winner = winner - (math.floor(winner/(2*math.pi))*2*math.pi)
        winner = math.ceil(winner/(math.pi/((t.count or 8)/2)))

        t.container.winning_card = t.container.wheel_prizes.cards[winner]

        if t.container.winning_card.config.center.set == 'crcr_Prize' then
            if t.ret_value and t.ret_value == 'name' then
                ret = t.container.winning_card.config.center.name
            else
                ret = t.container.winning_card.config.center:use(t.container.winning_card, nil)
            end
        end

        if t.ret and t.ret == 'add' then
            t.ref_table[t.ref_value][#t.ref_table[t.ref_value]+1] = ret
        elseif t.ref_table and t.ref_value then
            t.ref_table[t.ref_value] = ret
        end
        
    G.E_MANAGER:add_event(Event({trigger = 'before', delay = 5, blockable = false, blocking = true, func = function()
        G.E_MANAGER:add_event(Event({ trigger = 'immediate', func = function()
            t.container.wheel_sprite.crcr_wheel_extra:remove()
            t.container.CRCR_WHEEL:remove()
            t.container.wheel_prizes:remove()
            return true end}), nil, true)
        G.E_MANAGER:add_event(Event({ trigger = 'immediate', func = function() play_sound('holo1', 1.2 + math.random()*0.1, 0.4) return true end}), nil, true)
        
        G.E_MANAGER:add_event(Event({ trigger = 'before', func = function()
            t.container.CRCR_WHEEL.alignment.offset.y = -18.5 + (t.offset and t.offset.y or 0)
            t.container.winning_card.T.w = t.container.winning_card.T.w/0.475
            t.container.winning_card.T.h = t.container.winning_card.T.h/0.475
            t.container.wheel_prizes:remove_card(t.container.winning_card)
            if t.container.winning_card.config.center.set == 'crcr_Prize' then
                SMODS.destroy_cards({t.container.winning_card}, {colours = {G.C.RED, G.C.BLUE}, silent = true})
            else
                SMODS.add_to_deck(t.container.winning_card, {area = t.area or nil})
            end

            t.container.winning_card = nil
            return true end}), nil, true)

        G.E_MANAGER:add_event(Event({
            trigger = 'before',
            delay = (t.duration + 1)/G.SETTINGS.GAMESPEED,
            timer = 'REAL',
            func = function()
                t.container.crcr_wheel.last_spun = G.TIMERS.REAL
                t.container.crcr_wheel.stop = t.container.crcr_wheel.last_spun+(t.duration/G.SETTINGS.GAMESPEED)
                t.container.wheel_sprite.T.r = 0
                return true end}), nil, true)

        G.E_MANAGER:add_event(Event({ trigger = 'before', delay = 0.5, timer = 'REAL', func = function() t.container.CRCR_WHEEL.alignment.offset.y = -8.5 + (t.offset and t.offset.y or 0) return true end}), nil, true)
        --G.E_MANAGER:add_event(Event({ trigger = 'before', delay = 0.5, func = function() ; return true end}), nil, true)
    return true end}), nil, true)
    end
end

local draw_ref = Sprite.draw
function Sprite:draw(overlay)
    local k = draw_ref(self, overlay)
    if self.crcr_wheel_extra then
        self.crcr_wheel_extra:draw(overlay)
    end
    return k
end

function CrissCross.Wheel.populate_wheel(t)
    if t.container.wheel_prizes then
        if G.P_CENTER_POOLS[t.set or 'crcr_Prize'] then
            for i=1, t.container.wheel_prizes.config.card_limit do
                local _card = SMODS.create_card({set = t.set or 'crcr_Prize', attributes = t.attributes or nil, silent = true, immediate = true, scale = {w = 0.475, h = 0.475}, no_edition = true, key = t.forced_keys and t.forced_keys[i] or nil})

                t.container.wheel_prizes:emplace(_card)
            end
        end
    end
end