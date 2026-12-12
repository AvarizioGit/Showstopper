local function to_num(v)
    if type(v) == "table" and v.to_number then
        return v:to_number()
    end
    return v
end

local function match_type(num, template)
    if type(template) == "table" and to_big then
        return to_big(num)
    end
    return num
end

local function restore_umbral_levels()
    local saved = G.GAME and G.GAME.blind and G.GAME.blind.effect and G.GAME.blind.effect.saved_hands
    if not saved or not G.GAME.hands then return end

    for handname, orig in pairs(saved) do
        local hand = G.GAME.hands[handname]
        if hand then
            local gained = to_num(hand.level) - 1
            hand.level = match_type(to_num(orig.level) + gained, orig.level)
            hand.chips = match_type(to_num(orig.chips) + to_num(hand.l_chips) * gained, orig.chips)
            hand.mult  = match_type(to_num(orig.mult)  + to_num(hand.l_mult)  * gained, orig.mult)
        end
    end

    G.GAME.blind.effect.saved_hands = nil
    if G.hand and G.hand.cards then
        G.hand:parse_highlighted()
    end
end

SMODS.Blind({
    key = "umbral_umbrella",
    loc_txt = {
        name = "Umbral Umbrella",
        text = {
            "All poker hand levels",
            "are set to 1 this round"
        }
    },
    dollars = 8,
    mult = 2,
    boss = { showdown = true },
    boss_colour = HEX("170b4c"),
    atlas = 'Blinds',
    pos = { y = 5 },

    set_blind = function(self)
        if G.GAME.blind.disabled or not G.GAME.hands then return end

        local saved = {}
        for handname, hand in pairs(G.GAME.hands) do
            saved[handname] = {
                level = hand.level,
                chips = hand.chips,
                mult  = hand.mult
            }
            hand.level = match_type(1, hand.level)
            hand.chips = hand.s_chips
            hand.mult  = hand.s_mult
        end

        G.GAME.blind.effect.saved_hands = saved
        if G.hand and G.hand.cards then
            G.hand:parse_highlighted()
        end
    end,

    defeat = function(self)
        restore_umbral_levels()
    end,

    disable = function(self)
        restore_umbral_levels()
    end
})