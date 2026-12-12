
SMODS.Joker{ --Mountain King
    key = "3mountainking",
    loc_txt = {
        ['name'] = 'Mountain King',
        ['text'] = {
            [1] = '{C:attention}Steel{} and {C:attention}Gold{} cards',
            [2] = 'count as each other',
            [3] = '{C:attention}Stone{} cards count as',
            [4] = 'both {C:attention}Steel{} and {C:attention}Gold{}'
            
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 8,
        y = 16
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

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
        info_queue[#info_queue + 1] = G.P_CENTERS.m_gold
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
        return { vars = {} }
    end,

    calculate = function(self, card, context)
        if context.check_enhancement then
            local other = context.other_card
            if other.config.center.key == 'm_steel' then
                return { m_gold = true }
            elseif other.config.center.key == 'm_gold' then
                return { m_steel = true }
            elseif other.config.center.key == 'm_stone' then
                return { m_steel = true, m_gold = true }
            end
        end
    end
}