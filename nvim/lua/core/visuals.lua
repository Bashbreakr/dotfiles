-- colorscheme setup

require("nightfox").setup({
    options = {
        styles = {
            comments = "italic",
            keywords = "bold",
            functions = "NONE",
        },
    }
})

vim.cmd("colorscheme carbonfox")


-- cursor
vim.opt.cursorline = true


-- transparency
vim.cmd([[
    highlight Normal guibg=NONE ctermbg=NONE
    highlight NormalNC guibg=NONE ctermbg=NONE
    highlight EndOfBuffer guibg=NONE ctermbg=NONE
]])

-- some more transparency stuff
vim.cmd([[
    highlight Normal guibg=NONE
    highlight NormalNC guibg=NONE
]])

-- auto completion transparency
vim.api.nvim_set_hl(0, "Pmenu", { bg = "NONE" } )
vim.api.nvim_set_hl(0, "FloatBoarder", { bg = "NONE" } )
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" } )
