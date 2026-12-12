SMODS.Blind({
    key = "tangerine_triplet",
    loc_txt = {
        name = "Tangerine Triplet",
        text = {
            "Hands without a 3",
            "do not score"
        }
    },
    boss = { showdown = true },
    boss_colour = HEX("E86100"),
    atlas = 'Blinds',
    pos = { x = 0, y = 2 },

    debuff_hand = function(self, cards, hand, handname, check)
        if not G.GAME.blind.disabled then
            for _, card in ipairs(cards) do
                if not SMODS.has_no_rank(card) and card:get_id() == 3 then
                    return false
                end
            end
            return true
        end
        return false
    end,

    get_loc_debuff_text = function(self)
        return "Hand must contain a 3"
    end
})