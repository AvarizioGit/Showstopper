
SMODS.Joker{ --Tesla Coil
    key = "3teslacoil",
    config = {extra = {xmult = 1.25, enhancement = 'm_steel'}},
    loc_txt = {
        ['name'] = 'Tesla Coil',
        ['text'] = {
            [1] = '{C:attention}Scored{} and {C:attention}held in hand{} cards',
            [2] = 'gives {X:red,C:white}X#1#{} Mult for each',
            [3] = '{C:attention}#2#{} adjacent to itself'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
        y = 15
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 8,
    rarity = 3,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = false,
    attributes = {'enhancements'},
    atlas = 'Jokers',
    pools = { ["swp_swp_jokers"] = true },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.extra.enhancement]
        return {
            vars = {
                card.ability.extra.xmult,
                localize({set = 'Enhanced', key = card.ability.extra.enhancement, type = 'name_text'})
            }
        }
    end,

    calculate = function(self, card, context)
        if context.individual and not context.end_of_round then
            local target_list = nil

            if context.cardarea == G.hand then
                target_list = G.hand.cards
            elseif context.cardarea == G.play then
                target_list = context.scoring_hand
            end

            if target_list then
                local target_card = context.other_card
                local enh = card.ability.extra.enhancement
                local mult_val = card.ability.extra.xmult

                for i, v in ipairs(target_list) do
                    if v == target_card then
                        local left = target_list[i - 1]
                        local right = target_list[i + 1]
                        local left_steel = left and SMODS.has_enhancement(left, enh)
                        local right_steel = right and SMODS.has_enhancement(right, enh)

                        if left_steel and right_steel then
                            return {
                                xmult = mult_val,
                                extra = {
                                    xmult = mult_val
                                }
                            }
                        elseif left_steel or right_steel then
                            return {
                                xmult = mult_val
                            }
                        end
                        break
                    end
                end
            end
        end
    end
}