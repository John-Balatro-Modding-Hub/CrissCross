## Everything you needed to know about hats and were afraid to ask

Did you know they go on cards?

You can also add [the LSP definition file](lsp_defs.lua) to your workspace to get autocompletion and stuff.

```lua
    CrissCross.Developers.minty.Hat{
        -- This is like 99% the same as a regular-ass SMODS.Sticker. 
        -- But here are some additional optional fields.
        pixy_adjustment = number, --If the default position looks off, put a number here to adjust the Y-position by that many pixels. For immediate test tweaking you can use debugplus to set card.hat_yoffset_debug.
        hat_capacity_args = { --These get passed to Card:crcr_get_hat_capacity when applying a hat.
            extra_capacity = number --Use this if your hat messes with hat capacity (like a hat that lets a joker wear two more hats or something)
        },

        -- HOPY SHIT USEABLE HATS?!?!?!
        attached_use = function(self,card)
            --Define this and the hat gives its Joker a use button!
            --Technically works on all stickers but stickers aren't a CrissCross mechanic, hats are!
        end,
        attached_can_use = function(self,card)
            --If defined, must return true for the card to be usable. If not defined, it's usable any time cards in general are usable.
        end,
        get_attached_use_text = function(self, card)
            return {
                title = string, --Default "use"
                text_colour = table, --Default G.C.WHITE. Look in G.C or use HEX() to get these.
                button_colour = table, --Default G.C.GOLD.
                button_colour_inactive = table, --Default G.C.UI.BACKGROUND_INACTIVE.
                suppress = boolean, --Hide the button conditionally. default false obviously lmao

                kind = "cost", --To format it like a sell button, i.e. pushing it costs something; otherwise it's formatted like a use button. Arguments below are useless if this isn't set to "cost".
                currency = string, --Default $, the thing that pushing this button costs.
                ref_table = table, --Table that holds the `ref_value`. Default the attached card, but you probably want to define this.
                ref_value = string, --Key in the `ref_table` that holds the cost (amount) of pushing this button. If you know Lua you technically can use a non-string value but like, come on man.
            }
        end
    }
```

```lua
    CrissCross.Developers.minty.HatCard{
        --This is an extension of SMODS.Consumable and takes 99% the same arguments, but here are some differences:
        set = "crcr_minty_hat_card", --If you needed the set key for any reason, this is it.
        compat_types = { --The kinds of cards that can wear this hat.
            Joker = true,
            Default = true,
            Enhanced = true,
        },
        compat_areas = { --The card areas that this hat can be applied to.
            "jokers", "hand"
        },
        get_count = function (self, card) --Change this if your hat card applies multiple hats.
            return 1
        end,
        hat_sticker_key = string --Set this if the card key isn't exactly "c_"..sticker_key.."_card".
    }
```

```lua
    SMODS.Joker{
        crcr_paired_hat = string --If you're making a joker that cares about a specific hat, set the hat card's key here to make it work as intended with the Milliner deck.
    }
```

To give a card extra (or no) hat capacity, set `card.ability.crcr_hat_capacity`. To give _all_ cards extra (or no) hat capacity, set `G.GAME.crcr_hat_capacity_mod`, `G.GAME.crcr_joker_hat_capacity_mod`, or `G.GAME.crcr_playing_card_hat_capacity_mod`. Applying a hat when at or above capacity will pop off the oldest hat(s), queue-style, until there's room for the new hat.

Applying or removing a hat calculates the following context immediately before application:

```lua
context.crcr_applying_hat --Boolean to flag this context, always TRUE
context.hat_type --Key of the hat sticker that's about to be added or removed
context.applying_hat --TRUE if the hat is being added
context.removing_hat --TRUE if the hat is being removed
context.other_card --The card that's about to have a hat attached to it
```

Note that if a hat card causes multiple additions or removals (e.g. adding a hat when at capacity), an individual calculation will be run for each.

Currently, no card can wear multiple of the same hat. I'm considering changing this, and the main obstacle is that it's haaaaaaaard.
