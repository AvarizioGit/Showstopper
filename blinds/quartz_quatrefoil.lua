SMODS.Blind({
    key = "quartz_quatrefoil",
    loc_txt = {
        name = "Quartz Quatrefoil",
        text = {
            "Scored cards have a",
            "#1# in #2# chance to be",
            "destroyed before scoring"
        }
    },
    boss = { showdown = true },
    boss_colour = HEX("a1b6c0"),
    atlas = 'Blinds',
    pos = { x = 0, y = 0 },

    loc_vars = function(self)
        local numerator, denominator = SMODS.get_probability_vars(self, 1, 2, "quartz_quatrefoil")
        return { vars = { numerator, denominator } }
    end,

    collection_loc_vars = function(self)
        return { vars = { 1, 2 } }
    end,

    calculate = function(self, blind, context)
        if not blind.disabled and context.before and context.scoring_hand then
            local cards_to_destroy = {}

            for i = #context.scoring_hand, 1, -1 do
                local card = context.scoring_hand[i]
                if SMODS.pseudorandom_probability(self, "quartz_quatrefoil", 1, 2) then
                    table.insert(cards_to_destroy, 1, card)
                    table.remove(context.scoring_hand, i)
                end
            end

            if #cards_to_destroy > 0 then
                SMODS.destroy_cards(cards_to_destroy)
            end
        end
    end
})