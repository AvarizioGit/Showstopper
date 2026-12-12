local BLUNDER_EFFECTS = {
    { id = "quarter_mult", text = "Scoring is futile" },
    { id = "one_mult",     text = "Mult is useless" },
    { id = "debuff_all",   text = "Cards are hubris" }
}

SMODS.Blind({
    key = "brilliant_blunder",
    loc_txt = {
        name = "Brilliant Blunder",
        text = {
            'Good Luck'
        }
    },
    dollars = 8,
    mult = 2,
    boss = { showdown = true, min = 9 },
    boss_colour = HEX("26c2a3"),
    no_collection = true,
    atlas = 'Blinds',
    pos = { y = 4 },

    in_pool = function(self)
        return G.GAME and G.GAME.round_resets and G.GAME.round_resets.ante > 8
    end,

    set_blind = function(self)
        if G.GAME.blind.disabled then return end

        if G.jokers and G.jokers.cards then
            local luchadors = {}
            for _, joker in ipairs(G.jokers.cards) do
                if joker.config.center.key == "j_luchador" and not joker.ability.eternal then
                    table.insert(luchadors, joker)
                end
            end
            if #luchadors > 0 then
                G.GAME.blind:wiggle()
                SMODS.destroy_cards(luchadors)
            end
        end

        local chosen = pseudorandom_element(BLUNDER_EFFECTS, pseudoseed("brilliant_blunder"))
        G.GAME.blind.effect.blunder_mode = chosen.id

        if chosen.id == "debuff_all" and G.playing_cards then
            for _, card in ipairs(G.playing_cards) do
                G.GAME.blind:debuff_card(card)
            end
        end

        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.45,
            func = function()
                if not G.GAME.blind.disabled then
                    G.GAME.blind:wiggle()
                    play_sound("tarot2", 0.76, 0.4)
                    attention_text({
                        text = chosen.text,
                        scale = 1.2,
                        hold = 3,
                        major = G.play,
                        align = "cm",
                        offset = { x = 0, y = -2.4 },
                        backdrop_colour = G.C.RED
                    })
                end
                return true
            end
        }))
    end,

    recalc_debuff = function(self, card, from_blind)
        if not G.GAME.blind.disabled
            and G.GAME.blind.effect
            and G.GAME.blind.effect.blunder_mode == "debuff_all"
            and card.area ~= G.jokers then
            return true
        end
        return false
    end,

    calculate = function(self, blind, context)
        if blind.disabled or not blind.effect then return end
        local mode = blind.effect.blunder_mode

        if mode == "quarter_mult" and context.individual and context.cardarea == G.play then
            return {
                x_mult = 0.25
            }
        end

        if mode == "one_mult" and context.final_scoring_step then
            if mult and mult > 0 then
                return {
                    x_mult = 1 / mult
                }
            end
        end
    end,

    disable = function(self)
        if G.GAME.blind.effect then
            G.GAME.blind.effect.blunder_mode = nil
        end
        if G.playing_cards then
            for _, card in ipairs(G.playing_cards) do
                G.GAME.blind:debuff_card(card)
            end
        end
    end
})