return {
    "hrsh7th/nvim-cmp",
    lazy = true,

    config = function()
        local cmp = require("cmp")

        cmp.setup({
            sorting = {
                comparators = {
                    cmp.config.compare.offset,
                    cmp.config.compare.exact,
                    cmp.config.compare.recently_used,
                    cmp.config.compare.kind,
                    cmp.config.compare.sort_text,
                    cmp.config.compare.length,
                    cmp.config.compare.order
                }
            },

            snippet = {
                expand = function(args)
                    vim.snippet.expand(args.body)
                end
            },

            mapping = cmp.mapping.preset.insert({
                ["<C-B>"] = cmp.mapping.scroll_docs(-4),
                ["<C-F>"] = cmp.mapping.scroll_docs(4),

                ["<C-Space>"] = cmp.mapping.complete(),

                ["<CR>"] = cmp.mapping.confirm({
                    behavior = cmp.ConfirmBehavior.Replace,
                    select = true
                }),

                ["<Tab>"] = cmp.mapping.select_next_item({
                    behavior = cmp.SelectBehavior.Insert
                }),

                ["<S-Tab>"] = cmp.mapping.select_prev_item({
                    behavior = cmp.SelectBehavior.Insert
                })
            }),

            sources = {
                { name = "nvim_lsp" },
                { name = "nvim_lsp_signature_help" }
            }
        })

        local cmp_autopairs = require("nvim-autopairs.completion.cmp")

        cmp.event:on(
            "confirm_done",
            cmp_autopairs.on_confirm_done()
        )
    end
}
