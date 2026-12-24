local json = require("json")

SMODS.Sound {
	key="wdg_dr_blip",
	path="gasters-pirate-crew/dialogue.ogg"
}

SMODS.Sound {
	key="ellesqueak",
	path="gasters-pirate-crew/squeak.ogg"
}

SMODS.Sound {
	key="aikobite",
	path="gasters-pirate-crew/aikobite.ogg"
}

SMODS.Sound {
	key="alexibite",
	path="gasters-pirate-crew/susie.wav"
}

SMODS.Sound {
	key="tsenbite",
	path="gasters-pirate-crew/noelle.ogg"
}

-- chips ahoyeth, landfa[[tasses]]
CrissCross.WingGaster.deltacredits = {
	kris_quad = love.graphics.newQuad(0,0,21,40,84,160),
	sprites = {},
	kris_dir = 0,
	kris_dir_buffer = 0,
	x = 160,
	y = 140,
	dark = false,
	dev_quad = love.graphics.newQuad(0,0,69,78,414,156),
	dialogue = json.decode(SMODS.NFS.newFileData(SMODS.current_mod.path .. "content/phase2/gasters-pirate-crew/dr_dialogue.json"):getString()),
	font = love.graphics.newFont(SMODS.NFS.newFileData(SMODS.current_mod.path .. "assets/fonts/phase2/gasters-pirate-crew/dt_mono.ttf"),16),
	vertical_or_horizontal = 0,
	charrate = {
		[","] = 5,
		["."] = 5,
		["!"] = 5,
		["?"] = 5
	},
	dev_dialogue_list = {
		"elle",
		"azazel",
		"alexi",
		"tsen",
		"foo",
		"aiko"
	},
	canvas = love.graphics.newCanvas(320,240),
	cutscene_blips = {
		elle = "crcr_ellesqueak", -- i make this sound irl, trust
		aiko = 'crcr_aikobite',
		alexi = 'crcr_alexibite',
		tsen = 'crcr_tsenbite',
	},
	dialogue_slice = {l=14,r=14,t=14,b=14},
	cap_fps = false,
	first_open = true
}
local game = CrissCross.WingGaster.deltacredits
game.canvas:setFilter('nearest','nearest')
for k, v in pairs({
	kris_lw = "kris_lw.png",
	kris_dw = "kris_dw.png",
	bg = "bg.png",
	fg = "fg.png",
	devs = "devs.png",
	dw_border = "dw_border.png"
}) do
	game.sprites[k] = love.graphics.newImage(SMODS.NFS.newFileData(SMODS.current_mod.path .. "assets/1x/phase2/gasters-pirate-crew/credits_deltarune/" .. v))
	game.sprites[k]:setFilter('nearest','nearest')
end

-- old nineslice code i made ages ago, expanded to support horizontal spritesheets
local slice_quad = love.graphics.newQuad(0,0,1,1,1,1)
function drawNineslice(texture,slices,x,y,w,h,sx,sy,frames,frame)
	local x2, y2 = x, y
	frames = frames or 1
	frame = frame or 0
	sx = sx or 1
	sy = sy or 1

	local tw,th = texture:getDimensions()
	local fw = tw/frames

	local posx = {0,slices.l,fw-slices.r,fw}
	local posy = {0,slices.t,th-slices.b,th}

	w=w-slices.l-slices.r
	h=h-slices.t-slices.b

	for i=1,3,1 do
		local w2 = (i==2 and w or 1) * sx
		for j=1,3,1 do
			local h2 = (j==2 and h or 1) * sy
			slice_quad:setViewport( posx[i]+fw*frame, posy[j], (posx[i+1]-posx[i]), posy[j+1]-posy[j], tw, th )
			love.graphics.draw(texture,slice_quad,x2,y2,0,w2,h2)
			y2 = y2 + h2 * (posy[j+1]-posy[j])
		end
		y2 = y
		x2 = x2 + w2 * (posx[i+1]-posx[i])
	end
end

local ctcp_hook = CrissCross.CREDITS.create_team_credit_page
function CrissCross.CREDITS.create_team_credit_page(team)
	--print(game.canvassprite)
	if team.name == 'gasters_pirate_crew' then
		game.canvassprite = SMODS.CanvasSprite{ W=10, H=7.5, canvasW=320, canvasH=240, canvasScale=4 }

		local csh = game.canvassprite.remove
		function game.canvassprite:remove(...)
			local r = csh(self, ...)
			game.canvassprite = nil
			return r -- idk if Sprite:remove usually has a return value but i'm doing this just in case
		end

		-- Most of this is copied from the og function, to make the team name and buttons at the bottom
		local team_name = {}
		localize({ type = 'name', set = 'CrissCross', key = team.loc, nodes = team_name, maxw = 7, scale = 0.9, text_colour = team.colour, stylize = true, no_shadow = true, no_pop_in = true, no_bump = true, no_silent = true, no_spacing = true})
		team_name = team_name[1] and {n=G.UIT.C, config = {}, nodes = team_name[1]} or {n=G.UIT.C, config = {}, nodes = {{n=G.UIT.T, config={scale = 0.45, colour = team.colour, text = team.name}}}}
		team_name.config.minw = 4
		team_name.config.align = 'cm'

		return {
			n = G.UIT.R,
			config = { minw = 13, colour = G.C.CLEAR, align = "cm", id = "crcr_credits_page" },
			nodes = {
				{n=G.UIT.C, config = {align = 'cm', padding = 0.1}, nodes = {
					{n=G.UIT.R, config = {align = 'cm', minh=8}, nodes = {
						{n=G.UIT.R, config = {align = 'cm', padding = 0.1,colour=G.C.L_BLACK,r=true}, nodes = {
							{n=G.UIT.R, config = {align = 'cm', padding = 0.1,colour=G.C.BLACK,r=true}, nodes = {
								{n=G.UIT.R,config={minw=10,minh=7.5,no_overflow=true,r=true},nodes={{n=G.UIT.O,config={object=game.canvassprite}}}}
					}}}}}},
					{n=G.UIT.R, config = {align = 'cm', padding = 0.1}, nodes = {
						{n=G.UIT.C, config = {minw = 0.7, minh = 0.7, align = 'cm', r = 0.1, colour = G.C.RED, hover = true, button = 'crcr_toggle_credit_page', change = -1, shadow = true}, nodes = {
							{n=G.UIT.T, config = {text = '<', scale = 0.5, colour = G.C.WHITE}}
						}},
						{n=G.UIT.C, config = {minw = 0.7, colour = G.C.CLEAR}},
						team_name,
						{n=G.UIT.C, config = {minw = 0.7, colour = G.C.CLEAR}},
						{n=G.UIT.C, config = {minw = 0.7, minh = 0.5, align = 'cm', r = 0.1, colour = G.C.RED, hover = true, button = 'crcr_toggle_credit_page', change = 1, shadow = true}, nodes = {
							{n=G.UIT.T, config = {text = '>', scale = 0.5, colour = G.C.WHITE}}
		}}}}}}}}
	else
		return ctcp_hook(team)
	end
end

function game.formatDialogue(t)
	if not t then return t end
	local formatted = {}
	for i,v in ipairs(t) do
		local t = {str=v} -- add more formatting later
		formatted[#formatted+1] = t
	end
	return formatted
end

function game.advanceCutscene()
	if not game.cutscene then return end
	game.cutscene.pos = game.cutscene.pos + 1
	game.cutscene.dialogue = game.formatDialogue(game.dialogue[game.cutscene.scene][game.cutscene.pos])
	
	if not game.cutscene.dialogue then
		game.cutscene = nil
		return
	end

	game.cutscene.char = 2
	game.cutscene.breaks = 0
	game.cutscene.rate = 1
	game.cutscene.line = 1
end

function game.advanceCutscenePress(key)
	if not game.cutscene then return end
	local linelen = game.cutscene.dialogue[game.cutscene.line].str:len()
	-- Go to next line if finished
	if (key==1 or key==3) and game.cutscene.char>=linelen+(key==3 and 2 or 0) and game.cutscene.line == #game.cutscene.dialogue then
		game.advanceCutscene()
		if not game.cutscene then return end
	end
	
	-- Skip to end of box
	if (key==2 or key==3) and game.cutscene.char<linelen then
		game.cutscene.line = #game.cutscene.dialogue
		game.cutscene.char = game.cutscene.dialogue[game.cutscene.line].str:len()+1
	end
end

function game.tickCutscene(dt)
	if not game.cutscene then return end

	if game.cutscene.dialogue[game.cutscene.line+1] and
			game.cutscene.dialogue[game.cutscene.line].str:len() <= game.cutscene.char then
		game.cutscene.char = game.cutscene.char - game.cutscene.dialogue[game.cutscene.line].str:len() + 3
		game.cutscene.line = game.cutscene.line + 1
	end
	
	local char = game.cutscene.dialogue[game.cutscene.line].str:sub(game.cutscene.char,game.cutscene.char)
	local lastpos = game.cutscene.char
	game.cutscene.char = game.cutscene.char + 1/game.cutscene.rate*dt*30/(game.charrate[char] or 1)
	if lastpos%1 > game.cutscene.char%1 and
			(char~=" " or char~="*") and
			game.cutscene.dialogue[game.cutscene.line].str:len() >= game.cutscene.char then
		play_sound(game.cutscene_blips[game.cutscene.scene] or "crcr_wdg_dr_blip", game.cutscene.scene == "tsen" and 0.8 or (game.cutscene.scene == "alexi" and 1.2))
	end
end

function game.playCutscene(cutscene)
	game.cutscene = {
		scene=cutscene,
		pos = 1,
		char = 2, -- moved slightly to account for the * prefix
		breaks = 0,
		rate = 1,
		line = 1,
		dialogue = game.formatDialogue(game.dialogue[cutscene][1])
	}
end

function game.update(dt)
	local lastxi,lastyi = game.xinput,game.yinput
	game.xinput = (love.keyboard.isDown("left","a") and -1 or (love.keyboard.isDown("right","d") and 1 or 0))
	game.yinput = (love.keyboard.isDown("up","w") and -1 or (love.keyboard.isDown("down","s") and 1 or 0))

	game.tickCutscene(dt)
	local zpresslast = game.zpressed or false
	local tabpresslast = game.tabpressed or false
	game.zpressed = love.keyboard.isDown("z","return")
	game.xpressed = love.keyboard.isDown("x","rshift")
	game.cpressed = love.keyboard.isDown("c","rctrl")
	game.tabpressed = love.keyboard.isDown("tab")
	if game.zpressed and not zpresslast then
		if game.cutscene then
			game.advanceCutscenePress(1)
		elseif game.y <= 106 and game.kris_dir == 1 then
			game.playCutscene(game.dev_dialogue_list[math.min(math.floor((game.x-48)/224*#game.dev_dialogue_list)+1,#game.dev_dialogue_list)])
		end
	end

	if game.first_open then
		game.first_open = false
		game.playCutscene("intro")
	end

	--left:48 right:272 dist:224 each:224/6

	if game.xpressed and game.cutscene then
		game.advanceCutscenePress(2)
	end
	if game.cpressed and game.cutscene then
		game.advanceCutscenePress(3)
	end
	if game.tabpressed and not tabpresslast then
		game.dark = not game.dark
	end

	if (game.xinput ~= 0 or game.yinput ~= 0) and not game.cutscene then
		if
			game.vertical_or_horizontal == 0
			or (game.vertical_or_horizontal == -1 and game.xinput == 0)
			or (game.vertical_or_horizontal == 1 and game.yinput == 0)
		then
			if game.xinput ~= 0 then
				game.vertical_or_horizontal = -1
			else
				game.vertical_or_horizontal = 1
			end
		end

		game.x = game.x and (game.x + (60*dt)*game.xinput*2)
		game.y = game.y and (game.y + (60*dt)*game.yinput*2)

		game.x = math.min(math.max(game.x,48),272)
		game.y = math.min(math.max(game.y,93),212)

		game.kris_walk_timer = game.kris_walk_timer + dt
		game.kris_dir = game.vertical_or_horizontal == -1 and game.xinput/2+2.5 or .5-game.yinput/2
	else
		game.kris_walk_timer = 0
		game.vertical_or_horizontal = 0
	end
end

local darktextc = HEX("11116f")

CrissCross.WingGaster.SpriteStepShader{
	key = "credits_depths",
	path = "gasters-pirate-crew/credits_depths.fs"
}

function game.draw()
	love.graphics.clear()
	love.graphics.setColor(1,1,1,1)
	love.graphics.setFont(game.font)

	local depths_shader = CrissCross.WingGaster.Shaders.credits_depths.shader
	depths_shader:send("time", G.TIMERS.REAL)
	depths_shader:send("depths_texture", SMODS.Atlases.crcr_wdg_depths.image)

	love.graphics.setShader(depths_shader)
	love.graphics.draw(game.sprites.bg,0,0)
	love.graphics.setShader()
	-- Position Debug
	--love.graphics.setColor(1,0,0,1)
	--love.graphics.print(game.kris_walk_timer,0,0)
	--love.graphics.print(game.kris_dir,0,16)

	-- Add devs
	for i = 0, 5 do
		game.dev_quad:setViewport(i*69, game.dark and 78 or 0,69,78,414,156)
		love.graphics.draw(game.sprites.devs,game.dev_quad,i/5*200+26,2,0)
	end

	-- Kris
	--love.graphics.rectangle("fill",game.x-8, game.y-8,16,16)
	local krisspr = game.sprites[game.dark and "kris_dw" or "kris_lw"]
	game.kris_quad:setViewport(game.kris_walk_timer > 0 and (math.floor(game.kris_walk_timer*6+1)%4)*21 or 0, game.kris_dir*40, 21, 40, 84, 160 )
	love.graphics.setColor(1,1,1,1)
	love.graphics.draw(krisspr,game.kris_quad,game.x-10,game.y-40,0,1,1,.5,1)
	love.graphics.draw(game.sprites.fg,0,0)

	-- Draw dialogue
	if game.cutscene then
		--love.graphics.print(game.cutscene.line)
		
		love.graphics.setColor(1,1,1)
		if game.dark then
			drawNineslice(game.sprites.dw_border,game.dialogue_slice,11,155,299,86,1,1,8,math.floor(G.TIMERS.REAL*2)%8)
		else
			love.graphics.rectangle('fill', 16, 160,289,76)
			love.graphics.setColor(0,0,0)
			
			love.graphics.rectangle('fill', 19, 163,283,70)
			love.graphics.setColor(1,1,1)

		end
			
		for i, v in ipairs(game.cutscene.dialogue) do
			if game.cutscene.line >= i then
				local str = game.cutscene.line == i and v.str:sub(1,game.cutscene.char) or v.str
				if game.dark then
					love.graphics.setColor(darktextc)
					love.graphics.print(str,30,153+i*18)
					love.graphics.setColor(1,1,1)
				end
				love.graphics.print(str,29,152+i*18)
			end
		end
	end
end

function game.drawCanvasSprite()
	love.graphics.clear()
	love.graphics.setColor(1,1,1,1)
	
	local mi,ma,an = love.graphics.getDefaultFilter()
	love.graphics.setDefaultFilter('nearest','nearest')
	
	love.graphics.draw(game.canvas,0,0,0,game.canvassprite.scale.x/320,game.canvassprite.scale.y/240)
	love.graphics.setDefaultFilter(mi,ma,an)
end

G.E_MANAGER:add_event(Event{func=function()
	local uh = love.update
	function love.update(dt)
		uh(dt)
		if game.canvassprite then
			game.update(dt)
		end
	end
	local dh = love.draw
	function love.draw()
		dh()
		if game.canvassprite then
			local f = love.graphics.getFont()
			love.graphics.push()
			love.graphics.origin()
			game.canvas:renderTo(game.draw)
			game.canvassprite.canvas:renderTo(game.drawCanvasSprite)
			love.graphics.pop()
			love.graphics.setFont(f)
		end
	end
return true end})