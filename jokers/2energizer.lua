
local energizer = SMODS.Joker{ --Energizer
    key = "2energizer",
    config = { extra = { bonus = 0.05, scale = 0.05, odds = 3 } },  
    loc_txt = {
        ['name'] = 'Energizer',
        ['text'] = {
            [1] = 'All {X:red,C:white}XMult{} sources gives {X:red,C:white}X#1#{} more',
            [2] = '{C:green}#2# in #3#{} chance to {C:attention}increase{} this value by {X:red,C:white}X#4#{}',
            [3] = 'when a {C:attention}Three of a Kind{} of {C:attention}Aces{} is played'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 8,
        y = 7
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 5,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = false,
    atlas = 'Jokers',
    pools = { ["swp_swp_jokers"] = true },

    loc_vars = function(self, info_queue, card)
        local num, denom = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'energizer')
        return {
            vars = {
                card.ability.extra.bonus,
                num,
                denom,
                card.ability.extra.scale
            }
        }
    end,

    calculate = function(self, card, context)
        if context.before and not context.blueprint and next(context.poker_hands['Three of a Kind']) then
            local ace_count = 0
            for _, c in ipairs(context.scoring_hand) do
                if c:get_id() == 14 then
                    ace_count = ace_count + 1
                end
            end

            if ace_count >= 3 and SMODS.pseudorandom_probability(card, 'energizer', 1, card.ability.extra.odds) then
                card.ability.extra.bonus = card.ability.extra.bonus + card.ability.extra.scale
                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.MULT,
                    card = card
                }
            end
        end
    end
}

local xmult_group = {
    x_mult = true,
    xmult = true,
    Xmult = true,
    x_mult_mod = true,
    Xmult_mod = true,
    h_x_mult = true
}

local orig_calc_effect = SMODS.calculate_individual_effect
function SMODS.calculate_individual_effect(effect, scored_card, key, amount, from_edition)
    if xmult_group[key] and type(amount) == 'number' and amount > 1 and G.jokers then
        local total_bonus = 0
        for _, j in ipairs(SMODS.find_card(energizer.key)) do
            total_bonus = total_bonus + (j.ability.extra.bonus or 0.1)
        end
        if total_bonus > 0 then
            amount = amount + total_bonus
            if effect[key] then
                effect[key] = amount
            end
        end
    end
    return orig_calc_effect(effect, scored_card, key, amount, from_edition)
end
