SMODS.Font {
    key = "delfino",
    path = "phase1/chunks/Delfino.ttf",
    render_scale = 500,
    TEXT_HEIGHT_SCALE = 0.9,
    FONTSCALE = 0.038,
}

SMODS.Font {
    key = "chunk",
    path = "If you see this string in an error something has gone wrong",
    inject = function(self)
        local img = love.graphics.newImage((assert(SMODS.NFS.read("data",
            CrissCross.path .. "/assets/1x/phase1/chunks/star.png"))))
        local h = self.render_scale
        local s = h / img:getPixelHeight()

        local w, h = love.window.fromPixels(img:getPixelWidth() * s, h)

        local c = love.graphics.newCanvas(w + 2, h)

        love.graphics.push("all")
        love.graphics.reset()

        love.graphics.setCanvas(c)
        love.graphics.setColor(1, 0, 0, 1)
        love.graphics.rectangle("fill", 0, 0, 1, h)
        love.graphics.rectangle("fill", w + 1, 0, 1, h)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.draw(img, 1, 0, 0, s)

        love.graphics.pop()

        local imageData = c:newImageData()
        local f = love.graphics.newImageFont(imageData, "✨")

        self.FONT = f
    end,
    FONTSCALE = 0.1,
}

local wilson_colour = SMODS.Gradient {
    key = "wilson_colour",
    cycle = 60,
    colours = {
        G.C.GOLD,
        lighten(G.C.PURPLE, 0.2),
    }
}

loc_colour('red')
G.ARGS.LOC_COLOURS.j8bit_tumblr = HEX("36465d")
G.ARGS.LOC_COLOURS.j8bit_youtube = HEX("cc181e")
G.ARGS.LOC_COLOURS.j8bit_bluesky = HEX("01A5FF")
G.ARGS.LOC_COLOURS.j8bit_steam = HEX("171D25")

local j8_colors = {
    HEX("F1641F"),
    HEX("F1641F"),
    HEX("8306C1"),
    HEX("8306C1"),
}

SMODS.DynaTextEffect {
    key = "chunks_j8_text",
    func = function(dynatext, index, letter)
        local s = #j8_colors
        local o = index * -0.5
        local t = (G.TIMERS.REAL + o)
        letter.colour = mix_colours(
            j8_colors[((math.floor(t) + s + 1) % s) + 1],
            j8_colors[((math.floor(t) + s) % s) + 1],
            t % 1.0)
        letter.offset.y = math.sin(t * 2.0 + o) * 4
        letter.offset.x = math.cos(t * 1.0 + o) * 8
    end,
}

CrissCross.Team {
    name = "chunks",
    colour = G.C.WHITE,
    credit_rows = { 2 }
}

SMODS.Atlas {
    key = "chunks_credits",
    path = "phase1/chunks/credits.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "chunks_credits_star",
    path = "phase1/chunks/credits_star.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "chunks_mechanics",
    path = "phase1/chunks/mechanics.png",
    px = 71,
    py = 95,
}

for i = 1, 7 do
    SMODS.Sound {
        key = "chunks_yoshi_" .. tostring(i),
        path = "chunks/yoshi (" .. tostring(i) .. ").ogg"
    }
end

for i = 1, 6 do
    SMODS.Sound {
        key = "chunks_luma_" .. tostring(i),
        path = "chunks/luma (" .. tostring(i) .. ").wav"
    }
end

local j8_click_count = 2
CrissCross.Developer {
    name = "j8bit",
    colour = j8_colors[1],
    text_effect = "crcr_chunks_j8_text",
    team = "chunks",
    atlas = "crcr_chunks_credits",
    pos = { x = 0, y = 0 },
    soul_pos = { x = 0, y = 1 },
    click = function(self)
        j8_click_count = j8_click_count - 1
        self:juice_up()
        play_sound('crcr_chunks_yoshi_' .. tostring(math.random(1, 7)))
        if j8_click_count <= 0 then
            j8_click_count = 2
            love.system.openURL("https://bsky.app/profile/j8-bit.bsky.social")
            love.system.openURL("https://www.youtube.com/@j8-bitforager842")
            love.system.openURL("https://aforager.tumblr.com")
            love.system.openURL("https://store.steampowered.com/app/4551740/CalvinChess/")
            love.system.openURL("https://balatromods.miraheze.org/wiki/Forager_Nonessentials")
        end
    end
}

CrissCross.Developer {
    name = "wilson",
    colour = wilson_colour,
    team = "chunks",
    atlas = "crcr_chunks_credits",
    pos = { x = 1, y = 0 },
    soul_pos = { x = 1, y = 1 },
    click = function(self)
        self:juice_up()
        play_sound('crcr_chunks_luma_' .. tostring(math.random(1, 6)))
    end
}

function Game:chunks_update_power_star(dt)
    local star_cards = {}
    -- find cards
    if CrissCross.CREDITS and CrissCross.CREDITS.AREAS then
        for _, cardarea in ipairs(CrissCross.CREDITS.AREAS) do
            if cardarea.cards then
                for __, card in ipairs(cardarea.cards) do
                    if card.ppu_team and card.ppu_team.key == "chunks" then
                        table.insert(star_cards, card)
                    end
                end
            end
        end
    end
    -- check if cards exist
    if #star_cards > 0 then
        -- midpoint between cards
        local star_x_pos, star_y_pos, star_r = 0.0, 0.0, 0.0
        for star_index, star_card in ipairs(star_cards) do
            star_x_pos = star_x_pos + star_card.VT.x
            star_y_pos = star_y_pos + star_card.VT.y - star_card.VT.h / 2.0
            star_r = star_r + (star_card.VT.r or 0.0)
        end
        star_x_pos, star_y_pos, star_r = star_x_pos / #star_cards, star_y_pos / #star_cards, star_r / #star_cards
        if G.crcr_chunks_powerstar and not G.crcr_chunks_powerstar.REMOVED then
            -- move star
            G.crcr_chunks_powerstar.T.x = star_x_pos
            G.crcr_chunks_powerstar.T.y = star_y_pos
            G.crcr_chunks_powerstar.T.r = star_r
            if G.crcr_chunks_powerstar_particles then
                G.crcr_chunks_powerstar_particles:hard_set_T(G.crcr_chunks_powerstar.T.x, G.crcr_chunks_powerstar.T.y,
                    G.crcr_chunks_powerstar.T.w, G.crcr_chunks_powerstar.T.h)
                --G.crcr_chunks_powerstar_particles.T.r = -G.crcr_chunks_powerstar.T.r
            end
        else
            --print("Making star!")
            -- if star doesn't exist, make it
            G.crcr_chunks_powerstar = SMODS.create_sprite(
                star_x_pos, star_y_pos,
                G.CARD_W / 71.0 * 60.0, G.CARD_H / 71.0 * 60.0,
                "crcr_chunks_credits_star")
            G.crcr_chunks_powerstar.states.collide.can = false
            G.crcr_chunks_powerstar.states.click.can = false
            G.crcr_chunks_powerstar.states.drag.can = false
            -- sparkles
            G.crcr_chunks_powerstar_particles = Particles(0.5, 0.5, 0, 0, {
                timer = 0.02,
                scale = 0.25,
                lifespan = 1.0,
                speed = 1.5,
                padding = -2.0,
                attach = G.OVERLAY_MENU:get_UIE_by_ID("crcr_credits_page_nodes"), -- G.crcr_chunks_powerstar
                colours = { G.C.WHITE, HEX('fccd21'), HEX('f4890a') },
                world_attach = true,
            })
            G.crcr_chunks_powerstar_particles:set_alignment {
                major = G.crcr_chunks_powerstar,
                type = 'cm',
                bond = 'Weak'
            }
            G.crcr_chunks_powerstar_particles.T.w = 0.5
            G.crcr_chunks_powerstar_particles.T.h = 0.5
        end
    else
        -- remove star
        if G.crcr_chunks_powerstar and not G.crcr_chunks_powerstar.REMOVED then
            --print("Removing star since there aren't cards to get!")
            G.crcr_chunks_powerstar:remove()
            G.crcr_chunks_powerstar = nil
        end
        if G.crcr_chunks_powerstar_particles then
            G.crcr_chunks_powerstar_particles:remove()
            G.crcr_chunks_powerstar_particles = nil
        end
    end
end

CrissCross.Mechanic {
    key = "chunks_alt_blinds",
    atlas = "chunks_mechanics",
    colour = G.C.UI.TEXT_DARK,
    pos = { x = 0, y = 0 },
    pixel_size = { w = 71, h = 71 },
    display_size = { w = 71, h = 71 },
    crcr_credits = {
        art = { "wilson", "j8bit" },
        code = { "wilson", "j8bit" },
        team = { "chunks" },
    },
    config = {
        extra = {
            blind_sprites = {}
        }
    },
    enable = function()
        -- Hi this probably breaks if you enable in some weird state, sorry
        -- I was at the end of my deadline so sorry, jank go brrrr
        if G.blind_select then
            G.blind_select:remove()
            G.blind_select = nil
            G.blind_prompt_box:remove()
            G.blind_prompt_box = nil
            G.GAME.crcr_enabled_mechanics.chunks_alt_blinds = true -- It doens't load in time lmao. It also doesn't have a self reference
            G.blind_select = UIBox {
                definition = create_UIBox_blind_select(),
                config = { align = "bmi", offset = { x = 0, y = G.ROOM.T.y + 29 }, major = G.hand, bond = 'Weak' }
            }
            G.blind_select.alignment.offset.y = 0.8 - (G.hand.T.y - G.jokers.T.y) + G.blind_select.T.h
            G.ROOM.jiggle = G.ROOM.jiggle + 3
            G.blind_select.alignment.offset.x = 0
        end
    end,
    set_ability = function(self, card, initial, delay_sprites)
        --print("hello from " .. tostring(card.config.center_key))
        for blind_key, blind in pairs(G.P_BLINDS) do
            if blind.mechanics and #blind.mechanics == 1 and blind.mechanics[1] == "chunks_alt_blinds" then
                --print("adding " .. tostring(blind_key))
                local blind_sprite = AnimatedSprite(0.0, 0.0, 0.5, 0.5, G.ANIMATION_ATLAS[blind.atlas],
                    blind.pos)
                blind_sprite.role.draw_major = card
                table.insert(card.ability.extra.blind_sprites, blind_sprite)
            end
        end
    end,
    draw = function(self, card, layer)
        if card.ability.extra.blind_sprites then
            for blind_index, blind_sprite in ipairs(card.ability.extra.blind_sprites) do
                local offset = 2 * 3.1415 / #card.ability.extra.blind_sprites * blind_index
                blind_sprite:draw_shader('dissolve', nil, nil, nil, card.children.center, nil, 0.0,
                    math.cos(G.TIMERS.REAL + offset) + card.VT.w / 3.5,
                    -math.sin(G.TIMERS.REAL + offset) + card.VT.h / 3.5)
            end
        end
    end,
}

assert(SMODS.load_file("content/phase1/chunks/blinds.lua"))()
