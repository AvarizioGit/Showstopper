local function has_duplicate_rank(cards)
    local seen = {}
    for _, card in ipairs(cards) do
        if not SMODS.has_no_rank(card) then
            local id = card:get_id()
            if seen[id] then
                return true
            end
            seen[id] = true
        end
    end
    return false
end

SMODS.Blind({
    key = "the_note",
    loc_txt = {
        name = "The Note",
        text = {
            "Hand must contain two",
            "cards of the same rank"
        }
    },
    dollars = 5,
    mult = 2,
    boss = { min = 1 },
    boss_colour = HEX("eec39a"),
    atlas = "Blinds",
    pos = { x = 0, y = 12 },

    debuff_hand = function(self, cards, hand, handname, check)
        if not G.GAME.blind.disabled then
            return not has_duplicate_rank(cards)
        end
        return false
    end,

    get_loc_debuff_text = function(self)
        return "Hand must contain a pair of ranks"
    end
})