SMODS.Atlas({
    key = "CustomJokers",
    path = "CustomJokers.png",
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Joker { --MetroCard
    key = 'metrocard',
    loc_txt = {
        name = 'MetroCard',
        text = { '{C:mult}+#1# {}Mult for each Station Card owned' }
    },
    atlas = 'CustomJokers',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 3,
    config = { extra = { mult = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,
    calculate = function(self, card, context)
        if context.other_joker
            and context.card_area == G.jokers
            and isStation(context.other_joker) then
            return {
                message = 'Swiped!',
                message_card = context.other_joker,
                mult = card.ability.extra.mult
            }
        end
    end
}

SMODS.Joker { --Unlimited MetroCard
    key = 'unlim_metrocard',
    loc_txt = {
        name = 'Unlimited MetroCard',
        text = { 'Gains {X:mult, C:white}+#1#{} mult each time a Route card is triggered',
            '{C:inactive}Currently {X:mult, C:white}#2#{} mult{}' }
    },
    atlas = 'CustomJokers',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 3,
    config = { extra = { change = 0.3, Xmult = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = card.ability.extra.change, card.ability.extra.Xmult }
    end
}

SMODS.Joker {
    key = 'omny',
    loc_txt = {
        name = 'OMNY Card',
        text = { 'If deck has at most 35 cards, {C:chips}+#1# {}Chips and {C:mult}+#2# {}Mult',
            'per Station Card owned' }
    },
    atlas = 'CustomJokers',
    pos = { x = 0, y = 0 },
    rarity = 2,
    cost = 4,
    config = { extra = { chips = 30, mult = 5 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips, card.ability.extra.mult } }
    end,
    calculate = function(self, card, context)
        if #G.playing_cards <= 35 and context.other_joker and isStation(other_joker) then
            return {
                message = 'Fare Capped!',
                chips = card.ability.extra.chips,
                mult = card.ability.extra.mult
            }
        end
    end
}
