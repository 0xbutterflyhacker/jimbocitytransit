SMODS.Atlas({
    key = "CustomJokersB2",
    path = "CustomJokers.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Joker { -- A (8th Ave Exp)
    key = 'a',
    loc_txt = {
        name = 'A',
        text = { '{C:mult}+#3#{} Mult for every {C:Clubs}Club{} card scored',
            '#1# in #2# chance to spawn a random Planet card' }
    },
    atlas = 'CustomJokersB2',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 3,
    config = { extra = { mult = 8, suit = 'Clubs', numerator = 1, denominator = 3, jbc_type = 'route' } },
    loc_vars = function(self, info_queue, card)
        local num, denom = SMODS.get_probability_vars(card, card.ability.extra.numerator, card.ability.extra.denominator)
        return { vars = { num, denom, card.ability.extra.mult, localize(card.ability.extra.suit, 'suits_singular') } }
    end,

    calculate = function(self, card, context)
        if context.individual
            and context.cardarea == G.play
            and context.other_card:is_suit(card.ability.extra.suit) then
            if #SMODS.find_card('j_jctransit_bway_junction', false) == 1 then
                return {
                    mult = card.ability.extra.mult * 2
                }
            else
                return {
                    mult = card.ability.extra.mult
                }
            end
        end
        if context.after then
            if SMODS.pseudorandom_probability(card, 'example_string', card.ability.extra.numerator, card.ability.extra.denominator) then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        play_sound('timpani')
                        SMODS.add_card({ set = 'Planet', area = G.consumeables })
                        card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
                delay(0.6)
            end
        end
    end
}
SMODS.Joker { -- C (8th Ave Lcl)
    key = 'c',
    loc_txt = {
        name = 'C',
        text = { '{C:mult}+#1#{} Mult for every {C:Clubs}Club{} card scored' }
    },
    atlas = 'CustomJokersB2',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 3,
    config = { extra = { mult = 8, suit = 'Clubs', jbc_type = 'route' } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, localize(card.ability.extra.suit, 'suits_singular') } }
    end,

    calculate = function(self, card, context)
        if context.individual
            and context.cardarea == G.play
            and context.other_card:is_suit(card.ability.extra.suit) then
            if #SMODS.find_card('j_jctransit_bway_junction', false) == 1 then
                return {
                    mult = card.ability.extra.mult * 2
                }
            else
                return {
                    mult = card.ability.extra.mult
                }
            end
        end
    end
}
