return {
        "mason-org/mason.nvim",
        lazy = false,
        dependencies = {
                "mason-org/mason-lspconfig.nvim",
                "neovim/nvim-lspconfig",
                "WhoIsSethDaniel/mason-tool-installer.nvim",
        },

        config = function()
                require("mason").setup()
                        
                -- Import mason and mason_lspconfig
               -- local mason = require("mason")
                local mason_lspconfig = require("mason-lspconfig")
                local mason_tool_installer = require("mason-tool-installer")


                mason_lspconfig.setup({
                        ensure_installed = {
                                "clojure_lsp",
                                "lua_ls",
                                "zls",
                                "rust_analyzer",
                                "elixirls",
                        },
                })

        end
}
