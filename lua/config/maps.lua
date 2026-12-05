vim.g.mapleader = ","

local function map(mode, lhs, rhs)
        vim.keymap.set(mode, lhs, rhs, { silent = true})
end


-- Save
map("n", "<leader>w", "<CMD>update<CR>")

-- NeoTree
map("n", "<leader>e", "<CMD>Neotree toggle<CR>")
map("n", "<leader>r", "<CMD>Neotree focus<CR>")

-- New Windows
map("n", "<leader>o", "<CMD>vsplit<CR>")
map("n", "<leader>p", "<CMD>split<CR>")

-- Window Navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-l>", "<C-w>l")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-j>", "<C-w>j")

-- Resize Windows
map("n", "<C-Left>", "<C-w><")
map("n", "<C-Right>", "<C-w>>")
map("n", "<C-Up>", "<C-w>+")
map("n", "<C-Down>", "<C-w>-")

-- ToggleTerm
map("n", "<leader>t", "<CMD>ToggleTerm<CR>")

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>")
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>")
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>")
map("n", "<leader>fs", "<cmd>Telescope git_status<cr>")
map("n", "<leader>fc", "<cmd>Telescope git commits<cr>")

-- LSPSaga
map("n", "<C-j>", "<Cmd>Lspsaga diagnostic_jump_next<CR>")
map("n", 'K', "<Cmd>Lspsaga hover_doc<CR>")
map("n", 'gd', "<Cmd>Lspsaga finder<CR>")
map("n", "gp", "<Cmd>Lspsaga peek_definition<CR>")
map("n", "gr", "<Cmd>Lspsaga rename<CR>")
map("n", "go", "<Cmd>Lspsaga outline<CR>")
