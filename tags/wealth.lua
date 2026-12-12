SMODS.Tag {
    key = 'wealth',
    config = {},
    min_ante = 2,
    loc_txt = {
        ['name'] = 'Wealth Tag',
        ['text'] = {
            [1] = 'Gives {C:attention}twice{} the number of',
            [2] = 'the current round as {C:gold}${}',
            [3] = '{C:inactive}(Will give{} {C:gold}$#1#{}{C:inactive}){}',
        }
    },
    discovered = false,
    atlas = 'Tags',
    pos = { x = 3, y = 0 },

    loc_vars = function(self, info_queue, tag)
        return {
            vars = {
                2 * (G.GAME and G.GAME.round or 0)
           }
        }
    end,

    apply = function(self, tag, context)
        if context.type == 'immediate' then
            local lock = tag.ID
            G.CONTROLLER.locks[lock] = true
            
            tag:yep('+', G.C.PURPLE, function()

            ease_dollars(2 * G.GAME.round)

                G.CONTROLLER.locks[lock] = nil
                return true
            end)

            tag.triggered = true
            return true
        end
    end
}