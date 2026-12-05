return {
        "neovim/nvim-lspconfig",
        event = {"BufReadPre", "BufNewFile"},
        dependencies = {
                "mason-org/mason.nvim",
                "hrsh7th/cmp-nvim-lsp",
                { "folke/neodev.nvim", opts = {}},
        },

        config = function()
                require("mason").setup()
                local nvim_lsp = require("lspconfig")
                local mason_lspconfig = require("mason-lspconfig")
                local protocol = require("vim.lsp.protocol")

                local on_attach = function(client, bufnr)
                        -- format on save
                        if client.server_capabilities.documentFormattingProvider then
                                vim.api.nvim_create_autocmd("BufWritePre", {
                                        group = vim.api.nvim_create_augroup("Format", { clear = true }),
                                        buffer = bufnr,
                                        callback = function()
                                                vim.lsp.buf.format()
                                end,
                        })
                end
        end

        local capabilities = require("cmp_nvim_lsp").default_capabilities()

        mason_lspconfig.setup({
                function(server)
                        nvim_lsp[server].setup({
                                capabilities = capabilities,
                        })
                end,

                ["zls"] = function()
                        nvim_lsp["zls"].setup({
                                on_attach = on_attach,
                                capabilities = capabilities,
                        })
                end,

                ["rust_analyer"] = function()
                        nvim_lsp["rust_analyer"].setup({
                                on_attach = on_attach,
                                capabilities = capabilities,
                        })
                end,

                ["elixirls"] = function()
                        nvim_lsp["elixirls"].setup({
                                on_attach = on_attach,
                                capabilities = capabilities,
                        })
                end,

                ['clojure_lsp'] = function()
                        nvim_lsp["clojure_lsp"].setup({
                                on_attach = on_attach,
                                capabilities = capabilities,
                        })

                end

        })
        end,
}
