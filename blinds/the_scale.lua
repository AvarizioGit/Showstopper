SMODS.Blind({
    key = "the_scale",
    loc_txt = {
        name = "The Scale",
        text = {
            "Using a Hand or Discard",
            "also uses up the other"
        }
    },
    dollars = 5,
    mult = 2,
    boss = { min = 1 },
    boss_colour = HEX("009cfd"),
    atlas = "Blinds",
    pos = { x = 0, y = 9 },

    calculate = function(self, blind, context)
        if blind.disabled then return end

        if context.press_play and G.GAME.current_round.discards_left > 0 then
            ease_discard(-1)
        end

        if context.pre_discard and G.GAME.current_round.hands_left > 0 then
            ease_hands_played(-1)
        end
    end
})