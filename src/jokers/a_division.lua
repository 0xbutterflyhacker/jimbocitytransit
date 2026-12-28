SMODS.Atlas({
    key = "CustomJokersA",
    path = "CustomJokers.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Joker { --1 (Broadway-7th Ave Lcl)
    key = 'one',
    loc_txt = {
        name = '1',
        text = { '{C:mult}+#3# {}Mult for every {C:Hearts}Heart {}card scored',
            '{C:green}#1# {}in {C:green}#2# {}chance to start skip-stop service' }
    },
    atlas = 'CustomJokersA',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 3,
    config = { extra = { mult = 7, suit = 'Hearts', numerator = 1, denominator = 9, jbc_type = 'route' } },
    loc_vars = function(self, info_queue, card)
        local num, denom = SMODS.get_probability_vars(card, card.ability.extra.numerator, card.ability.extra.denominator)
        return { vars = { num, denom, card.ability.extra.mult, localize(card.ability.extra.suit, 'suits_singular') } }
    end,

    calculate = function(self, card, context)
        if context.individual
            and context.cardarea == G.play
            and context.other_card:is_suit(card.ability.extra.suit) then
            return {
                mult = card.ability.extra.mult
            }
        end
        if context.end_of_round and context.main_eval then
            if SMODS.pseudorandom_probability(card, 'example_string', card.ability.extra.numerator, card.ability.extra.denominator) then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        play_sound('timpani')
                        SMODS.add_card({ set = 'Joker', area = G.jokers, key = 'jctransit_nine' })
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                delay(0.6)
            end
        end
    end
}
SMODS.Joker { --2 (Broadway-7th Ave Exp)
    key = 'two',
    loc_txt = {
        name = '2',
        text = { '{C:mult}+#1# {}Mult for every {C:Hearts}Heart {}card scored',
            '{C:chips}+#2# {}Chips for every 2 or 5 played' }
    },
    atlas = 'CustomJokersA',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 3,
    config = { extra = { mult = 7, chips = 18, suit = 'Hearts', jbc_type = 'route' } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.chips, localize(card.ability.extra.suit, 'suits_singular') } }
    end,

    calculate = function(self, card, context)
        local ret = {}
        if context.individual
            and context.cardarea == G.play then
            if context.other_card:is_suit(card.ability.extra.suit) then
                ret['mult'] = card.ability.extra.mult
            end
            if context.other_card:get_id() == 2 or context.other_card:get_id() == 5 then
                ret['chips'] = card.ability.extra.chips
            end
        end
        return ret
    end
}
SMODS.Joker { --3 (Broadway-7th Ave Exp)
    key = 'three',
    loc_txt = {
        name = '3',
        text = { '{C:mult}+#1# {}Mult for every {C:Hearts}Heart {}card scored', '{X:mult,C:white}x#2#{} Mult if played had has', 'at most 3 cards' }
    },
    atlas = 'CustomJokersA',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 3,
    config = { extra = { mult = 7, Xmult = 1.48, suit = 'Hearts', jbc_type = 'route' } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.Xmult, localize(card.ability.extra.suit, 'suits_singular') } }
    end,

    calculate = function(self, card, context)
        if context.individual
            and context.cardarea == G.play
            and context.other_card:is_suit(card.ability.extra.suit) then
            return {
                mult = card.ability.extra.mult
            }
        end
        if context.joker_main
            and context.cardarea == G.play
            and #context.full_hand <= 3 then
            return {
                xmult = card.ability.extra.Xmult
            }
        end
    end
}

SMODS.Joker { --4 (Lexington Ave Exp)
    key = 'four',
    loc_txt = {
        name = '4'
    },
    atlas = 'CustomJokersA',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 3
}
SMODS.Joker { --5 (Lexington Ave Exp)
    key = 'five',
    loc_txt = {
        name = '5',
        text = { '{C:chips}+#1#{} Chips for every 2 or 5 scored' }
    },
    atlas = 'CustomJokersA',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 3,
    config = { extra = { chips = 18, jbc_type = 'route' } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips } }
    end,

    calculate = function(self, card, context)
        if context.individual
            and context.cardarea == G.play then
            if context.other_card:get_id() == 2 or context.other_card:get_id() == 5 then
                return { chips = card.ability.extra.chips }
            end
        end
    end
}
