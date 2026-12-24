
local function dark_flip(card)
	local pos = card.children.center.sprite_pos
	card.children.center:set_sprite_pos({x=pos.x,y=1-pos.y})
	if card.children.crcr_floating_sprite then
		local pos2 = card.children.crcr_floating_sprite.sprite_pos
		card.children.crcr_floating_sprite:set_sprite_pos({x=pos2.x,y=1-pos2.y})
	end
end

CrissCross.Team{
	name = "gasters_pirate_crew",
	colour = HEX("00ff00"),
	click = function(self) dark_flip(self) end
}

SMODS.Sound {
	key = "music_pirate_zone",
	path = "gasters-pirate-crew/music_pirate_zone.ogg",
	pitch = 1,
	select_music_track = function(self)
		return CrissCross.WingGaster.deltacredits.canvassprite and 66666666666
	end,
	sync = false
}

CrissCross.Developer{
	name = "foo54",
	colour = HEX("E54C75"),
	team = "gasters_pirate_crew",
	atlas = "crcr_wdg_credits",
	pos = {x=6,y=0},
	soul_pos = {x=7,y=0}
}
CrissCross.Developer{
	name = "slimestuff",
	--colour = HEX("ff53a9"),
	text_effect = "crcr_wdg_slimerainbow", -- ellepink has been replaced for system inclusivity
	team = "gasters_pirate_crew",
	atlas = "crcr_wdg_credits",
	pos = {x=0,y=0},
	soul_pos = {x=1,y=0}
}
CrissCross.Developer{ -- Please add your hex codes -elle.
	name = "alexi",
	text_effect = "crcr_wdg_alexi_text",
	team = "gasters_pirate_crew",
	atlas = "crcr_wdg_credits",
	pos = {x=4,y=0},
	soul_pos = {x=5,y=0}
}
CrissCross.Developer{
	name = "aikoyori",
	colour = HEX("ff00ff"),
	team = "gasters_pirate_crew",
	atlas = "crcr_wdg_credits",
	pos = {x=8,y=0},
	soul_pos = {x=9,y=0}
}
CrissCross.Developer{
	name = "azazel",
	colour = HEX("850021"),
	team = "gasters_pirate_crew",
	atlas = "crcr_wdg_credits",
	pos = {x=2,y=0},
	soul_pos = {x=3,y=0}
}

local alexi_text_colors = {
    HEX("45FFDA"),
    HEX("2AC2FF"),
    HEX("307FFF"),
    HEX("C180FF"),
    HEX("FFC7FF"),
}

local rainbow = {
	HEX("FF5173"),
	HEX("FFA967"),
	HEX("FFF886"),
	HEX("97FF61"),
	HEX("9EEFFF"),
	HEX("7896FE"),
	HEX("CD9AFF"),
	HEX("FF72CE")
}

SMODS.DynaTextEffect{
	key = "wdg_slimerainbow",
	func = function(dynatext, index, letter)
		local t = (G.TIMERS.REAL*3.75 + index) * 0.5
		letter.colour = mix_colours(rainbow[math.ceil(t)%#rainbow+1], rainbow[math.floor(t)%#rainbow+1],t%1)
	end
}

SMODS.DynaTextEffect {
    key = "wdg_alexi_text",
    func = function(dynatext, index, letter)
        local idx = math.min(index, 5)
        letter.colour = alexi_text_colors[idx]
        letter.offset.y = math.cos(G.TIMERS.REAL * 2.95 + index) * 9
    end,
}

CrissCross.Mechanic{
	key = "wdg_status",
	atlas = "wdg_cauldron_small",
	colour = G.C.DARK_EDITION,
    pixel_size = { h = 68 },
	pos = { x = 0, y = 0 },
	crcr_credits = {
		art = {"slimestuff","alexi"},
		code = {"foo54", "slimestuff", "alexi", "aikoyori"},
		team = { "gasters_pirate_crew" }
	},
}
