SMODS.Blind({
    key = "the_toxic",
    loc_txt = {
        name = "The Toxic",
        text = {
            "Held Jokers each",
            "give -#1# Mult"
        }
    },
    dollars = 5,
    mult = 2,
    boss = { min = 3 },
    boss_colour = HEX("ecd700"),
    atlas = "Blinds",
    pos = { x = 0, y = 11 },

    loc_vars = function(self)
        return { vars = { 3 } }
    end,

    collection_loc_vars = function(self)
        return { vars = { 3 } }
    end,

    calculate = function(self, blind, context)
        if not blind.disabled and context.other_joker then
            local penalty = math.min(mult, 3)
            return {
                mult = -penalty
            }
        end
    end
})