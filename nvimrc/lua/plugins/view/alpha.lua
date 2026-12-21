return {
    "goolord/alpha-nvim",

    config = function()
        local dashboard = require("alpha.themes.dashboard")

        local art = V.art.vilt

        vim.api.nvim_create_autocmd("User", {
            pattern = "AlphaReady",
            callback = function()
                vim.opt.showtabline = 0
            end
        })

        vim.api.nvim_create_autocmd("User", {
            pattern = "AlphaClosed",
            callback = function()
                vim.opt.showtabline = 2
            end
        })

        if V.art.greeter.info then
            local left   = "V1602 "
            local middle = "God's in his heaven; all's right with the world"
            local right

            right = "Plugins: " .. tostring(require("lazy").stats().count)

            local final  = ""

            final = middle .. final

            for _ = 1, (#art[1] - #middle) / 2 - #left, 1 do
                final = " " .. final
            end

            final = left .. final

            for _ = 1, (#art[1] - #middle) / 2 - #right, 1 do
                final = final .. " "
            end

            for _ = 1, V.art.greeter.separator, 1 do
                table.insert(art, #art + 1, [[]])
            end

            table.insert(art, #art + 1, final .. right)
        end

        dashboard.section.header.val = art

        local custom_button = dashboard.button("vVv", "vVv")

        custom_button.on_press = function()
            print("V1602 by edi with much love")
        end

        dashboard.section.buttons.val = {
            dashboard.button("CR"     , "New File", "<cmd>ene<CR>"),
            dashboard.button("spc r"  , "Restore"),
            dashboard.button("spc s f", "Files"),
            dashboard.button("spc s g", "Grep Time"),
            dashboard.button("spc p"  , "Plugins"),
            dashboard.button("spc m"  , "Mason"),
            custom_button
        }

        for _, button in ipairs(dashboard.section.buttons.val) do
            button.opts.cursor = 0
            button.opts.width = #art[1]
        end

        dashboard.section.header.opts.hl = "LineNr"

        require("alpha").setup(dashboard.config)
    end
}
