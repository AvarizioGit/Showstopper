local SUIT_ORDER = { "Spades", "Hearts", "Clubs", "Diamonds" }
local NEXT_TIER = {
    Spades = "Hearts",
    Hearts = "Clubs",
    Clubs = "Diamonds",
    Diamonds = "Spades"
}

local function get_carmine_cross_suit()
    if not G.playing_cards or #G.playing_cards == 0 then
        return "Hearts"
    end

    local counts = { Spades = 0, Hearts = 0, Clubs = 0, Diamonds = 0 }
    local present_suits = {}

    for _, card in ipairs(G.playing_cards) do
        if not SMODS.has_no_suit(card) and card.base and card.base.suit then
            local s = card.base.suit
            if counts[s] ~= nil then
                if counts[s] == 0 then
                    table.insert(present_suits, s)
                end
                counts[s] = counts[s] + 1
            end
        end
    end

    -- Edge case 2: Deck consists entirely of no-suit cards (e.g., all Stone cards)
    if #present_suits == 0 then
        return "Hearts"
    end

    -- Edge case 1: Deck consists of a single suit -> shift to next tier down
    if #present_suits == 1 then
        return NEXT_TIER[present_suits[1]] or "Hearts"
    end

    -- Standard case: Find the least common suit among suits present in deck
    -- Ties break deterministically using SUIT_ORDER
    local min_count = math.huge
    local target_suit = "Hearts"
    for _, suit in ipairs(SUIT_ORDER) do
        if counts[suit] > 0 and counts[suit] < min_count then
            min_count = counts[suit]
            target_suit = suit
        end
    end

    return target_suit
end

SMODS.Blind({
    key = "carmine_cross",
    loc_txt = {
        name = "Carmine Cross",
        text = {
            "All cards except",
            "#1# are debuffed"
        }
    },
    boss = { showdown = true },
    boss_colour = HEX("960018"),
    atlas = 'Blinds',
    pos = { x = 0, y = 1 },

    loc_vars = function(self)
        local suit = get_carmine_cross_suit()
        return { vars = { localize(suit, "suits_plural") } }
    end,

    collection_loc_vars = function(self)
        return { vars = { localize("Hearts", "suits_plural") } }
    end,

    recalc_debuff = function(self, card, from_blind)
        if not G.GAME.blind.disabled and card.area ~= G.jokers then
            local allowed_suit = get_carmine_cross_suit()
            if not card:is_suit(allowed_suit, true) then
                return true
            end
        end
        return false
    end
})