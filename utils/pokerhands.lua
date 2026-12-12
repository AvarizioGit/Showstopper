-- Shared part: checks that all 5 played cards are face cards (respects Pareidolia)
SMODS.PokerHandPart {
    key = 'five_faces',
    func = function(hand)
        if #hand < 5 then return {} end
        local faces = {}
        for _, card in ipairs(hand) do
            if card:is_face(true) then
                table.insert(faces, card)
            end
        end
        if #faces >= 5 then
            return { faces }
        end
        return {}
    end
}

-- 1. Royal Court (5-face card hand, above Full House)
SMODS.PokerHand {
    key = 'royal_court',
    chips = 50,
    mult = 5,
    l_chips = 25,
    l_mult = 3,
    visible = true,
    above_hand = 'Full House',
    example = {
        { 'S_K', true },
        { 'H_Q', true },
        { 'D_J', true },
        { 'C_K', true },
        { 'S_J', true }
    },
    loc_txt = {
        name = 'Royal Court',
        description = {
            '5 face cards'
        }
    },
    evaluate = function(parts, hand)
        if not next(parts.swp_five_faces) then return {} end
        return parts.swp_five_faces
    end
}

-- 2. Coat of Arms (Face card flush, above Royal Court)
SMODS.PokerHand {
    key = 'coat_of_arms',
    chips = 60,
    mult = 5,
    l_chips = 30,
    l_mult = 3,
    visible = true,
    above_hand = 'swp_royal_court',
    example = {
        { 'S_K', true },
        { 'S_Q', true },
        { 'S_J', true },
        { 'S_K', true },
        { 'S_J', true }
    },
    loc_txt = {
        name = 'Coat of Arms',
        description = {
            '5 face cards that share',
            'the same suit'
        }
    },
    evaluate = function(parts, hand)
        if not next(parts.swp_five_faces) or not next(parts._flush) then return {} end
        return { SMODS.merge_lists(parts.swp_five_faces, parts._flush) }
    end
}

-- 3. Kingdom (Face card full house, above Coat of Arms)
SMODS.PokerHand {
    key = 'kingdom',
    chips = 60,
    mult = 6,
    l_chips = 30,
    l_mult = 3,
    visible = true,
    above_hand = 'swp_coat_of_arms',
    example = {
        { 'S_K', true },
        { 'H_K', true },
        { 'D_K', true },
        { 'C_Q', true },
        { 'S_Q', true }
    },
    loc_txt = {
        name = 'Kingdom',
        description = {
            'A Three of a Kind and a Pair',
            'made of only face cards'
        }
    },
    evaluate = function(parts, hand)
        if #parts._3 < 1 or #parts._2 < 2 or not next(parts.swp_five_faces) then
            return {}
        end
        return { SMODS.merge_lists(parts._all_pairs, parts.swp_five_faces) }
    end
}

-- 4. Round Table (Face card 5oak, above Five of a Kind)
SMODS.PokerHand {
    key = 'round_table',
    chips = 150,
    mult = 15,
    l_chips = 40,
    l_mult = 3,
    visible = false,
    above_hand = 'Five of a Kind',
    example = {
        { 'S_K', true },
        { 'H_K', true },
        { 'D_K', true },
        { 'C_K', true },
        { 'S_K', true }
    },
    loc_txt = {
        name = 'Round Table',
        description = {
            '5 face cards with the',
            'same rank'
        }
    },
    evaluate = function(parts, hand)
        if not next(parts.swp_five_faces) or not next(parts._5) then return {} end
        return { SMODS.merge_lists(parts.swp_five_faces, parts._5) }
    end
}

-- 5. Monarchy (Face card Flush House, above Flush House)
SMODS.PokerHand {
    key = 'monarchy',
    chips = 180,
    mult = 18,
    l_chips = 50,
    l_mult = 4,
    visible = false,
    above_hand = 'Flush House',
    example = {
        { 'H_Q', true },
        { 'H_Q', true },
        { 'H_Q', true },
        { 'H_J', true },
        { 'H_J', true }
    },
    loc_txt = {
        name = 'Monarchy',
        description = {
            'A Three of a Kind and a Pair',
            'of face cards with the same suit'
        }
    },
    evaluate = function(parts, hand)
        if #parts._3 < 1 or #parts._2 < 2 or not next(parts.swp_five_faces) or not next(parts._flush) then
            return {}
        end
        return { SMODS.merge_lists(parts._all_pairs, parts.swp_five_faces, parts._flush) }
    end
}

-- 6. Dynasty (Face card Flush Five, above Flush Five)
SMODS.PokerHand {
    key = 'dynasty',
    chips = 200,
    mult = 20,
    l_chips = 60,
    l_mult = 5,
    visible = false,
    above_hand = 'Flush Five',
    example = {
        { 'C_K', true },
        { 'C_K', true },
        { 'C_K', true },
        { 'C_K', true },
        { 'C_K', true }
    },
    loc_txt = {
        name = 'Dynasty',
        description = {
            '5 face cards with the',
            'same rank and suit'
        }
    },
    evaluate = function(parts, hand)
        if not next(parts.swp_five_faces) or not next(parts._5) or not next(parts._flush) then return {} end
        return { SMODS.merge_lists(parts.swp_five_faces, parts._5, parts._flush) }
    end
}

local PALA_HANDS = {
    swp_round_table = true,
    swp_monarchy = true,
    swp_dynasty = true
}

local old_create_card = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    -- Blue Seal: force Pala if the last played hand was Round Table, Monarchy, or Dynasty
    if _type == 'Planet' and key_append == 'blusl' and G.GAME and G.GAME.last_hand_played and PALA_HANDS[G.GAME.last_hand_played] then
        forced_key = 'c_swp_pala'
    end

    -- Telescope: temporarily match Pala's hand_type if Monarchy or Dynasty is the most-played hand
    local swapped_pala = false
    if _type == 'Planet' and not forced_key and G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers.v_telescope and G.P_CENTERS.c_swp_pala then
        local most_played, max_tally = nil, 0
        for _, hand_key in ipairs(G.handlist) do
            local h = G.GAME.hands[hand_key]
            if h and h.visible and h.played > max_tally then
                most_played = hand_key
                max_tally = h.played
            end
        end

        if most_played and PALA_HANDS[most_played] then
            G.P_CENTERS.c_swp_pala.config.hand_type = most_played
            swapped_pala = true
        end
    end

    local card = old_create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)

    if swapped_pala and G.P_CENTERS.c_swp_pala then
        G.P_CENTERS.c_swp_pala.config.hand_type = 'swp_round_table'
    end

    return card
end