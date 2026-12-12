local old_add_round_eval_row = add_round_eval_row
function add_round_eval_row(config)
    local blind = G.GAME and G.GAME.blind
    local blind_proto = blind and blind.config and blind.config.blind

    if blind and not blind.disabled and blind_proto and blind_proto.the_thief and config then
        if (config.name == "blind1" or config.name == "hands") and config.dollars and config.dollars > 0 then
            config.dollars = -config.dollars
        end
    end

    return old_add_round_eval_row(config)
end

SMODS.Blind({
    key = "the_thief",
    loc_txt = {
        name = "The Thief",
        text = {
            "Payout from Blind and",
            "hands loses money instead"
        }
    },
    dollars = 5,
    mult = 2,
    boss = { min = 1 },
    boss_colour = HEX("56a786"),
    the_thief = true,
    atlas = "Blinds",
    pos = { x = 0, y = 8 }
})