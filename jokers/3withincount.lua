
SMODS.Joker{ --Within Count
    key = "3withincount",
    config = {
        extra = {
        }
    },
    loc_txt = {
        ['name'] = 'Within Count',
        ['text'] = {
            [1] = '{C:attention}Leftmost{} and {C:attention}rightmost{}',
            [2] = 'cards {C:attention}held in hand{}',
            [3] = 'counts in {C:attention}scoring{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
        y = 17
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 7,
    rarity = 3,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = false,
    atlas = 'Jokers',
    pools = { ["swp_swp_jokers"] = true },

    calculate = function(self, card, context)
        if context.initial_scoring_step and not card.ability.extra_scoring and G.hand and #G.hand.cards > 0 then
            card.ability.extra_scoring = true

            local leftmost = G.hand.cards[1]
            local rightmost = G.hand.cards[#G.hand.cards]
            local score_ctx = {
                cardarea = G.play,
                full_hand = context.full_hand,
                scoring_hand = context.scoring_hand,
                scoring_name = context.scoring_name,
                poker_hands = context.poker_hands
            }

            SMODS.score_card(leftmost, score_ctx)
            if rightmost ~= leftmost then
                SMODS.score_card(rightmost, score_ctx)
            end

            card.ability.extra_scoring = nil
        end
    end
}