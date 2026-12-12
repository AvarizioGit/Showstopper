SMODS.Tag {
    key = 'shadow',
    config = {},
    loc_txt = {
        ['name'] = 'Shadow Tag',
        ['text'] = {
            [1] = 'Creates a {C:dark_edition}Negative{}',
            [2] = '{C:showstopper,E:1}Showstopper{} Joker'
        }
    },
    discovered = false,
    atlas = 'Tags',
    pos = { x = 2, y = 0 },

    apply = function(self, tag, context)
        if context.type == 'immediate' then
            local lock = tag.ID
            G.CONTROLLER.locks[lock] = true
            
            tag:yep('+', G.C.PURPLE, function()
                local joker_pool = {}

                for k, v in pairs(G.P_CENTERS) do
                    if v.set == 'Joker'
                    and k:find('^j_swp_') then
                        joker_pool[#joker_pool + 1] = k
                    end
                end

                if #joker_pool > 0 then
                    local chosen_joker = pseudorandom_element(
                        joker_pool,
                        pseudoseed('swp_shadow_tag')
                    )

                    SMODS.add_card({
                        set = 'Joker',
                        key = chosen_joker,
                        edition = 'e_negative'
                    })
                end

                G.CONTROLLER.locks[lock] = nil
                return true
            end)

            tag.triggered = true
            return true
        end
    end
}