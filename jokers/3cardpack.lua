
SMODS.Joker{ --Card Pack
    key = "3cardpack",
    config = { extra = { x_mult = 1.1 } },
    loc_txt = {
        ['name'] = 'Card Pack',
        ['text'] = {
            [1] = 'Each {C:attention}Face{} card remaining in',
            [2] = '{C:attention}deck{} gives {X:red,C:white}X#1#{} Mult',
            [3] = '{C:inactive}(Currently{} {X:red,C:white}X#2#{} {C:inactive}Mult){}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
        y = 17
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
        local face_count = 0
        if G.deck and G.deck.cards then
            for _, deck_card in ipairs(G.deck.cards) do
                if deck_card:is_face() then
                    face_count = face_count + 1
                end
            end
        else
            face_count = 12
        end

        local total_xmult = card.ability.extra.x_mult ^ face_count
        return {
            vars = {
                card.ability.extra.x_mult,
                string.format("%.2f", total_xmult)
            }
        }
    end,

    calculate = function(self, card, context)
        if context.joker_main and G.deck and #G.deck.cards > 0 then
            for _, deck_card in ipairs(G.deck.cards) do
                if deck_card:is_face() then
                    SMODS.calculate_effect({
                        x_mult = card.ability.extra.x_mult,
                        card = deck_card
                    }, card)
                end
            end
        end
    end
}