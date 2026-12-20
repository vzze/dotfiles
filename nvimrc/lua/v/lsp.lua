V.lsp = {}

V.lsp.apply_custom_config = function(cfg, obj)
    for key, value in pairs(obj) do
        if type(value) == "table" and type(cfg[key]) == "table" then
            V.lsp.apply_custom_config(cfg[key], value)
        else
            cfg[key] = value
        end
    end
end

V.lsp.setup_server = function(server, _, bind_manager)
    local cfg = {
        on_attach = function(client, bufnr)
            bind_manager.add(V.mappings.lsp(bufnr))

            -- help complete_CTRL-Y

            local chars = {}; for i = 32, 126 do table.insert(chars, string.char(i)) end
            client.server_capabilities.completionProvider.triggerCharacters = chars

            vim.lsp.completion.enable(true, client.id, bufnr, {
                autotrigger = true,
                commit_characters = false,

                convert = function(item)
                    return {
                        abbr = item.label:gsub("%b()", "")
                    }
                end
            })

            -- client.server_capabilities.semanticTokensProvider = nil
        end,
    }

    if V.lsp.custom_configs[server] then
        V.lsp.apply_custom_config(
            cfg,
            V.lsp.custom_configs[server]
        )
    end

    vim.lsp.config(server, cfg)
    vim.lsp.enable(server)
end

V.lsp.diagnostics = {
    virtual_lines = true
}

V.lsp.custom_configs = {}

V.lsp.custom_configs["lua_ls"] = {
    settings = {
        Lua = {
            runtime = {
                version = "LuaJIT"
            },
            diagnostics = {
                globals = {"vim", "V"}
            },
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true)
            },
            telemetry = {
                enable = false
            }
        }
    }
}
