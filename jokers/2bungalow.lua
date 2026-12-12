
SMODS.Joker{ --Bungalow
    key = "2bungalow",
    config = {
        extra = {
            chips0 = 10,
            mult0 = 5
        }
    },
    loc_txt = {
        ['name'] = 'Bungalow',
        ['text'] = {
            [1] = 'Playing a {C:attention}Full House{}',
            [2] = 'adds the {C:blue}Chips{} and {C:red}Mult{}',
            [3] = 'of {C:attention}Flush{} and {C:attention}Straight{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
        y = 8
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
    
    calculate = function(self, card, context)
        if context.joker_main and context.scoring_name == 'Full House' then
            local flush = G.GAME.hands['Flush']
            local straight = G.GAME.hands['Straight']

            return {
                chips = flush.chips + straight.chips,
                mult = flush.mult + straight.mult
            }
        end
    end
}