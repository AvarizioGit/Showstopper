
SMODS.Joker{ --Omnicard
    key = "3omnicard",
    loc_txt = {
        ['name'] = 'Omnicard',
        ['text'] = {
            [1] = '{C:attention}Wild{} cards counts as {C:attention}Mult{},',
            [2] = '{C:attention}Bonus{}, and {C:attention}Steel{} cards',
            [3] = 'and cannot be {C:red}Debuffed{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 9,
        y = 14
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
        info_queue[#info_queue + 1] = G.P_CENTERS.m_mult
        info_queue[#info_queue + 1] = G.P_CENTERS.m_bonus
        info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
        return { vars = {} }
    end,

    calculate = function(self, card, context)
        if context.check_enhancement then
            local other = context.other_card
            if other.config.center.key == 'm_wild' then
                return { m_mult = true, m_bonus = true, m_steel = true }
            end
        end

        if context.individual and context.cardarea == G.hand and not context.end_of_round then
            local other = context.other_card
            if not other.debuff and other.config.center.key == 'm_wild' then
                return {
                    x_mult = 1.5,
                    card = other
                }
            end
        end
    end
}
    SMODS.current_mod.set_debuff = function(card)
        if next(SMODS.find_card("j_swp_3omnicard")) and card.playing_card and SMODS.has_enhancement(card, "m_wild") then
            return "prevent_debuff"
        end
    end