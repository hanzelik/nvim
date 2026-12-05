return {
        'akinsho/toggleterm.nvim', 
        version = "*",
        config = function ()
                require("toggleterm").setup({
                        size = 10,
                        open_mapping = [[<F7>]],
                        shading_factor = 2,
                        -- direction = "float",
                        start_in_insert = true,
                        float_options = {
                                border = "curved",
                                highlights = {
                                        border = "Normal",
                                        background = "Normal",
                                },
                        },
                })
        end,
}
