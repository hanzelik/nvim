return {
        -- "killitar/obscure.nvim",
        "folke/tokyonight.nvim",
        -- "zootedb0t/citruszest.nvim",
        lazy = false,
        priority = 1000,
        opts = {},
        config = function()
                vim.cmd("colorscheme tokyonight-night")
        end,
}
