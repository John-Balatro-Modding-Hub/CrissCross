this is probably quite messy but i genuinely am so braindead that i'm struggling to even write this sentence out properly
if you have any questions message me (hi, i'm `cheekyrotter`)

# IMPORTANT UPDATE
- `CrissCross.Developers.cheekyrotter.imbue` has a new argument, `scalar` - this allows for stacking imbues
- added contexts:
    - `context.crcr_imbue_added` - context.other_card is the Imbued card and context.imbuer is the Imbuing card, triggered when an Imbue for a specific card is added
    - `context.crcr_imbue_removed` - same params as above, triggered when an Imbue for a specific card is removed
    - `context.crcr_imbue_fully_removed` - context.other_card is the Imbued card, triggered when a card becomes no longer Imbued
- added `CrissCross.Developers.cheekyrotter.remove_imbue(card, imbuer)`
- fixed some bugs, and inadvertendly made it so theoretically any type of card and imbue or be imbued
    - this has not been tested
    - `CrissCross.Developers.cheekyrotter.localise_imbue_stacks(card, count)` now handles localising the "Imbued by" label and would absolutely need to be patched to handle anything other than jokers


## SUMMARY

the mechanic we made is Imbuing:
- certain Jokers can (once only) "Imbue" playing cards, becoming tethered to those playing cards
- the Jokers can then have various effects related to these cards (e.g., "every Nth scoring card Imbued by this Joker gives X3 mult", "gives +5 chips for every card Imbued by this joker")
- Imbued status can be copied between playing cards (e.g. with Death)
- unlike traditional effects/enhancements, Imbued effects can stack (including multiple of the same Imbuing Joker)
- removing an Imbuing Joker removes the corresponding effects from their playing cards, as the effect stems from the Joker itself


## TECHNICAL SUMMARY

- Imbuing Jokers **must** have the attribute "crcr_delrice_imbuing" and have `max_highlighted` in the config (`card.ability.max_highlighted`)
- you can check if a Joker is capable of Imbuing with CrissCross.Developers.cheekyrotter.can_imbue(card)
    - this only checks if a Joker is both capable of Imbuing and *hasn't* already Imbued cards
    - card.ability.delrice_imbued is a boolean that denotes if the Joker has Imbued cards
    - this check relies on the Joker having the "crcr_delrice_imbuing" attribute
- the Imbued effects for playing cards are stored inside them as card.crcr_delrice_imbues
    - the table takes the form of `{ [id] = true }`, where `id` is an ID for an Imbuing Joker (the first is 1, the second is 2, etc)
    - it is stored in `card.ability.delrice_id` and is used in `CrissCross.Developers.cheekyrotter.get_joker_by_imbue_id(id)`
- you can force Imbues with `CrissCross.Developers.cheekyrotter.imbue = function(self, card, area, copier, cards, silent)`
    - `card` is the Joker, `cards` are the playing cards to Imbue (defaults to the highlighted cards in hand)
    - `silent` suppresses the "Imbued!" message
    - the other arguments are unused (I think I did this as the function replaces the `use` method as part of some jank to get the "IMBUE" button to work)
- you can get all the playing cards imbued by a Joker with `CrissCross.Developers.cheekyrotter.get_imbued_cards(card)`, where `card` is an imbuing Joker
    - you can get the number of Imbued cards by checking the length of the output (this is the method I used internally instead of making a helper function)
- there is functionality for Imbued Jokers to work in Booster Packs in the same way that consumeable packs work
- `CrissCross.Developers.cheekyrotter.is_imbued_by(joker, card)` checks if


## OTHER RANDOM NOTES

- there is a single "Imbuing" booster pack that lets you pick 1 of 2 Imbuing jokers, as that is all that we had time to make. it would be nice if more packs were made
- similarly there is only one consumable card related to this mechanic (a spectral that Imbues an entire hand with a random Imbuing joker)
- some cards related to Imbuing that don't actually Imbue any playing cards could be interesting (e.g. based on the total number of Imbued cards)
- there is very little here in terms of content or visible stuff as the mechanic in essence is very basic but i think there is a lot of potential