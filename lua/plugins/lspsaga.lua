return {
        "nvimdev/lspsaga.nvim",

        config = function()
                require("lspsaga").setup({
                        symbol_in_winbar = {
                                enable = false,
                        },

                        icons = {
                                code_action_icon = "",
                        },

                        ui = {
                                code_action = "",
                        },
                })
        end
}
