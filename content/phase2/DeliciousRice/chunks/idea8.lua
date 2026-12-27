SMODS.Joker {
    key = 'delrice_idea8',
    atlas = 'delrice_cards_phase2',
    pos = { x = 1, y = 1 },
      crcr_credits = {
        art = "EDriGO",
        code = "cheekyrotter",
        team = { "Delicious Rice" }
    },

    mechanics = {'delrice_imbue', 'chunks_alt_blinds'},
    attributes = {"crcr_delrice_imbuing", "mult", "xmult", "economy"},
    config = {max_highlighted = 5, extra = {mult = 3, mult2 = 6, xmult = 1.5, dollars = 3, ret = {}}},
    rarity = 1,
    cost = 3,
    blueprint_compat = false,
    loc_vars = function(self, info_queue, card)
        local ex = card.ability.extra

        local x = 0.2
        local scale = 0.3
        return { 
            vars = {
                ex.mult, ex.mult2, ex.xmult, ex.dollars,
                elements = {
                    SMODS.create_sprite(x, 0, scale, scale, "blind_chips", {x = 0, y = 0}),
                    SMODS.create_sprite(x, 0, scale, scale, "blind_chips", {x = 0, y = 1}),
                    SMODS.create_sprite(x, 0, scale, scale, "blind_chips", {x = 0, y = math.random(2, 24)}),
                    SMODS.create_sprite(x, 0, scale, scale, "crcr_chunks_alt_blinds", {x = 0, y = math.random(0, 6)})
                }
            }
        }
    end,
    calculate = function(self, card, context)
        local ex = card.ability.extra
        local game = G.GAME
        if context.setting_blind then
            print(game.blind.config.blind.key)
            if game.chunks_alt_score then
                ex.ret = {dollars = ex.dollars}
            elseif game.blind.boss then
                ex.ret = {xmult = ex.xmult}
            elseif game.blind.config.blind.key == "bl_big" then
                ex.ret = {mult = ex.mult2}
            else
                ex.ret = {mult = ex.mult}
            end
        end
        if context.individual and context.cardarea == G.play and CrissCross.Developers.cheekyrotter.is_imbued_by(card, context.other_card) then
            return copy_table(ex.ret)
        end
    end
}