local map = vim.keymap.set
local builtin = require("telescope.builtin")

----------------------
--- Standard stuff ---
----------------------

-- write
map("n", "<leader>w", ":w<CR>", { desc = "save file" } )

-- quit
map("n", "<leader>q", ":q<CR>", { desc = "quit" } )

-- file browser
map("n", "<leader>f", ":Ex<CR>", { desc = "file browser" } )

-- remove search highlight
map("n", "<Esc>", "<cmd>nohlsearch<CR><Esc>", { desc = "un-highlight" } )

-- move lines
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "move line down" } )
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "move line up" } )

-- keep cursor centered when scrolling
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")


-----------------
--- Telescope ---
-----------------

-- search stuff
map("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
map("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
map("n", "<leader>ft", builtin.buffers, { desc = "Telescope buffers" })

----------------
--- Markdown ---
----------------

-- preview
map("n", "<leader>mp", "<cmd>MarkdownPreviewToggle<CR>", { desc = "Markdown Preview" })


