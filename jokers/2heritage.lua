
SMODS.Joker{ --Heritage
    key = "2heritage",
    config = { extra = { odds = 2 } },
    loc_txt = {
        ['name'] = 'Heritage',
        ['text'] = {
            [1] = '{C:attention}Selling{} an {C:dark_edition}Editioned{} Joker has',
            [2] = 'a {C:green}#1# in #2#{} chance to {C:attention}transfer{} its',
            [3] = '{C:dark_edition}Edition{} to a non-{C:dark_edition}Editioned{} Joker'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 9,
        y = 25
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 2,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = false,
    atlas = 'Jokers',
    pools = { ["swp_swp_jokers"] = true },

    loc_vars = function(self, info_queue, card)
        local num, denom = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'heritage')
        return { vars = { num, denom } }
    end,

    calculate = function(self, card, context)
        if context.selling_card and context.card ~= card and context.card.ability.set == 'Joker' and context.card.edition then
            -- Gather all owned Jokers without an edition (excluding the one currently being sold)
            local eligible_jokers = {}
            for _, joker in ipairs(G.jokers.cards) do
                if joker ~= context.card and not joker.edition then
                    eligible_jokers[#eligible_jokers + 1] = joker
                end
            end

            if #eligible_jokers > 0 and SMODS.pseudorandom_probability(card, 'heritage', 1, card.ability.extra.odds) then
                local target = pseudorandom_element(eligible_jokers, pseudoseed('heritage_target'))
                local edition_key = context.card.edition.key

                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.2,
                    func = function()
                        target:set_edition(edition_key, true)
                        return true
                    end
                }))

                return {
                    message = "Inherited!",
                    colour = G.C.DARK_EDITION
                }
            end
        end
    end
}