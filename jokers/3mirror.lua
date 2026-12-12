
SMODS.Joker{ --Mirror
    key = "3mirror",
    config = { extra = { req = 2 } },
    loc_txt = {
        ['name'] = 'Mirror',
        ['text'] = {
            [1] = 'Retrigger {C:attention}scored{} cards',
            [2] = 'once for every {C:attention}2 Glass{}',
            [3] = 'cards {C:attention}held in hand{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
        y = 23
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 7,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = false,
    atlas = 'Jokers',
    pools = { ["swp_swp_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        return {
            vars = {
                card.ability.extra.req,
                localize({ set = 'Enhanced', key = 'm_glass', type = 'name_text' })
            }
        }
    end,

    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play then
            local glass_count = 0
            for _, hand_card in ipairs(G.hand.cards) do
                if not hand_card.debuff and SMODS.has_enhancement(hand_card, 'm_glass') then
                    glass_count = glass_count + 1
                end
            end

            local reps = math.floor(glass_count / card.ability.extra.req)
            if reps > 0 then
                return {
                    message = localize('k_again_ex'),
                    repetitions = reps,
                    card = card
                }
            end
        end
    end
}