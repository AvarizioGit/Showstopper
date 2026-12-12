SMODS.Blind({
    key = "nefarious_nuke",
    loc_txt = {
        name = "Nefarious Nuke",
        text = {
            "-#1# Mult per Joker",
            "before scoring"
        }
    },
    boss = { showdown = true },
    boss_colour = HEX("e4cc18"), 
    atlas = 'Blinds',
    pos = { x = 0, y = 3 },

    loc_vars = function(self)
        return { vars = { 10 } }
    end,

    collection_loc_vars = function(self)
        return { vars = { 10 } }
    end,

    calculate = function(self, blind, context)
        if not blind.disabled and context.initial_scoring_step then
            local joker_count = (G.jokers and G.jokers.cards) and #G.jokers.cards or 0
            if joker_count > 0 then
                local penalty = math.min(mult, 10 * joker_count)
                return {
                    mult = -penalty
                }
            end
        end
    end
})