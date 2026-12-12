local function get_enigma_rank()
    if not G.playing_cards or #G.playing_cards == 0 then
        return "Ace"
    end

    local counts = {}
    local nominals = {}
    local has_ranked_card = false

    for _, card in ipairs(G.playing_cards) do
        if not SMODS.has_no_rank(card) and card.base and card.base.value then
            local rank_key = card.base.value
            counts[rank_key] = (counts[rank_key] or 0) + 1
            nominals[rank_key] = card:get_id() or 0
            has_ranked_card = true
        end
    end

    if not has_ranked_card then
        return "Ace"
    end

    local best_rank = "Ace"
    local best_count = -1
    local best_id = -1

    for rank_key, count in pairs(counts) do
        local id = nominals[rank_key] or 0
        if count > best_count or (count == best_count and id > best_id) then
            best_count = count
            best_id = id
            best_rank = rank_key
        end
    end

    return best_rank
end

SMODS.Blind({
    key = "the_enigma",
    loc_txt = {
        name = "The Enigma",
        text = {
            "#1#s are debuffed"
        }
    },
    dollars = 5,
    mult = 2,
    boss = { min = 1 },
    boss_colour = HEX("fd5f52"),
    atlas = "Blinds",
    pos = { x = 0, y = 10 },

    loc_vars = function(self)
        local rank_key = get_enigma_rank()
        return { vars = { localize(rank_key, "ranks") } }
    end,

    collection_loc_vars = function(self)
        return { vars = { localize("Ace", "ranks") } }
    end,

    recalc_debuff = function(self, card, from_blind)
        if not G.GAME.blind.disabled and card.area ~= G.jokers then
            if SMODS.has_no_rank(card) then
                return false
            end
            local target_rank = get_enigma_rank()
            if card.base and card.base.value == target_rank then
                return true
            end
        end
        return false
    end
})