
SMODS.Joker{ --Luckier Cards
    key = "3luckiercards",
    config = {
        extra = {
            odds = 10,
            odds2 = 20
        }
    },
    loc_txt = {
        ['name'] = 'Luckier Cards',
        ['text'] = {
            [1] = '{C:attention}Lucky{} cards has a {C:green}#1# in #2#{}',
            [2] = 'chance to create a {C:attention}Charm Tag{}',
            [3] = 'and a {C:green}#3# in #4#{} chance to',
            [4] = 'create an {C:attention}Ethereal Tag{} when scored'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
        y = 14
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = false,
    atlas = 'Jokers',
    pools = { ["swp_swp_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'j_swp_3luckiercards')
        local new_numerator2, new_denominator2 = SMODS.get_probability_vars(card, 1, card.ability.extra.odds2, 'j_swp_3luckiercards')
        return {vars = {new_numerator, new_denominator, new_numerator2, new_denominator2}}
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if SMODS.get_enhancements(context.other_card)["m_lucky"] == true then
                if SMODS.pseudorandom_probability(card, 'group_0_dc210bb6', 1, card.ability.extra.odds, 'j_swp_3luckiercards', false) then
                    swp_uti.add_tag('tag_charm', nil, false)
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Created Tag!", colour = G.C.GREEN})
                end
                if SMODS.pseudorandom_probability(card, 'group_1_73366a27', 1, card.ability.extra.odds2, 'j_swp_3luckiercards', false) then
                    swp_uti.add_tag('tag_ethereal', nil, false)
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Created Tag!", colour = G.C.GREEN})
                end
            end
        end
    end
}