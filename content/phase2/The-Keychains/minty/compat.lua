-- Hats!

SMODS.Atlas{
    key = "keys_hat_compat",
    path = "phase2/The-Keychains/winduphat.png",
    px = 71, py = 95,
}

CrissCross.Developers.minty.Hat{
    key = "keys_windup_hat",
    atlas = "crcr_keys_hat_compat",
    pos = {x=0,y=0},
    mechanics = { "hats", "keys" },
    pixy_adjustment = 0, --If the default position looks off, put a number here to adjust the Y-position by that many pixels.
    hat_capacity_args = { --These get passed to Card:crcr_get_hat_capacity when applying a hat.
        extra_capacity = 0 --Use this if your hat messes with hat capacity (like a hat that lets a joker wear two more hats or something)
    },
    crcr_credits = {
        art = "Axyraandas",
        code = "Axyraandas",
        team = "The Keychains",
    },
    config = {
        extra = {
            initial_hands = 4,
            hands_left = 0
        }
    },
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                self.config.extra.hands_left,
                self.config.extra.initial_hands,
                self.config.extra.hands_left == 1 and "hand" or "hands"
            }
        }
    end,
    calculate = function (self, card, context)
        if context.crcr_key_consumed then
            SMODS.scale_card(card, {
                ref_table = self.config.extra,
                ref_value = "hands_left",
                operation = "+",
                scalar_value = "initial_hands",
                scaling_message = {
                    message = "+" .. self.config.extra.initial_hands .. " hands",
                    color = G.C.SECONDARY_SET.crcr_keys_consumables
                }
            })
        end

        if context.repetition and context.cardarea == G.play and self.config.extra.hands_left > 0 then
            return {
                repetitions = 1
            }
        end

        if context.joker_main and self.config.extra.hands_left > 0 then
            SMODS.scale_card(card, {
                ref_table = self.config.extra,
                ref_value = "hands_left",
                operation = '-',
                no_message = true
            })
            return {
                message = self.config.extra.hands_left .. (self.config.extra.hands_left == 1 and " hand" or " hands") .. " left",
                color = G.C.SECONDARY_SET.crcr_keys_consumables
            }
        end
    end
}

CrissCross.Developers.minty.HatCard{
    key = "keys_windup_hat_card",
    atlas = "crcr_keys_hat_compat",
    pos = {x=0,y=0},
    mechanics = {"hats"},
    compat_areas = {"jokers", "hand"},
    crcr_credits = {
        art = "Axyraandas",
        code = "Axyraandas",
        team = "The Keychains",
    },
    compat_types = {
        Joker = true,
        Default = true,
        Enhanced = true
    },
    config = {
        extra = {
            initial_hands = 4,
            hands_left = 0
        }
    },
    loc_vars = function (self, info_queue, card)
        return {
            vars = {
                card.ability.extra.hands_left,
                card.ability.extra.initial_hands,
                card.ability.extra.hands_left == 1 and "hand" or "hands"
            }
        }
    end,
}