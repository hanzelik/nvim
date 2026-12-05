return {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
                "nvim-treesitter/nvim-treesitter-textobjects",
        },

        opts = {
                highlight = { enable = true },
                indent = { enable = true },
                ensure_installed = {
                        "json",
                        "javascript",
                        "typescript",
                        "tsx",
                        "html",
                        "css",
                        "markdown",
                        "graphql",
                        "bash",
                        "lua",
                        "vim",
                        "gitignore",
                        "vimdoc",
                        "python",
                        "go",
                        "rust",
                        "c",
                        "cpp",
                        "elixir",
                        "clojure",
                }
        },
}
