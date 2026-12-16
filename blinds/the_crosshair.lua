local function scale_blind_chips(factor)
    local chips = G.GAME.blind.chips
    if type(chips) == "table" and chips.mul then
        G.GAME.blind.chips = (chips * factor):floor()
    else
        G.GAME.blind.chips = math.floor(chips * factor)
    end
    G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
end

SMODS.Blind({
    key = "the_crosshair",
    loc_txt = {
        name = "The Crosshair",
        text = {
            "Scored cards increase",
            "Blind size by #1#%"
        }
    },
    dollars = 5,
    mult = 2,
    boss = { min = 2 },
    boss_colour = HEX("ea9600"),
    atlas = "Blinds",
    pos = { x = 0, y = 7 },

    loc_vars = function(self)
        return { vars = { 5 } }
    end,

    collection_loc_vars = function(self)
        return { vars = { 5 } }
    end,

    calculate = function(self, blind, context)
        if not blind.disabled and context.individual and context.cardarea == G.play then
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.1,
                func = function()
                    if G.GAME and G.GAME.blind and not G.GAME.blind.disabled then
                        scale_blind_chips(1.05)
                        G.GAME.blind:wiggle()
                        play_sound("chips2", 1.1, 0.4)
                    end
                    return true
                end
            }))
        end
    end
})