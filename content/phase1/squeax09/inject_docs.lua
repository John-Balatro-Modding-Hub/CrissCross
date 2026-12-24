--[[

I don't know how to write an LSP so here we gooooooo ;w;

For starters, if you want a parameter of yours to actually be affected, be sure to put it in CrissCross.squeax09.modded_inject_param_list [a table] on game startup/as part of your lua

ie, just as part of your code
CrissCross.squeax09.modded_inject_param_list[#CrissCross.squeax09.modded_inject_param_list+1] = {'dollars', func = function() <do things here> end}
id use a function here just for the same functionality as vanilla + more customization with mechanics

if you want something specific to happen visually, be sure to also add it to CrissCross.squeax09.modded_inject_visuals with a respective Function
as in
CrissCross.squeax09.modded_inject_visuals = {'dollars', func = function() <add stuff here> end}

i posted an exmaple in the comments in inject_calc.lua

or similar


in terms of calling it as an effect, it's much like in my jokers:

return {
    crcr_sqx_inject = card.ability.extra.inject_perc,
    from = {
        'sqx_example',
        G.GAME.dollars,
        func = function(oldval, newval)
            ease_dollars(newval - oldval)
        end
    },
    to = {'hand_chips', hand_chips}
}

for your reference, the vanilla ones I already accounted for are as follows:

    {'hand_chips', hand_chips},
    {'mult', mult},

    {'dollars', G.GAME.dollars},

    {'hands', G.GAME.current_round.hands_left},
    {'discards', G.GAME.current_round.discards_left},

    {'hand_size', G.hand.config.card_limits.base},
    {'consumeable_slots', G.jokers.config.card_limits.base},
    {'joker_slots', G.consumeables.config.card_limits.base},

    {'blind_chips', G.GAME.blind.chips},
    {'chips', G.GAME.chips},

    {'ante', G.GAME.round_resets.ante},
    {'round', G.GAME.round},

]]