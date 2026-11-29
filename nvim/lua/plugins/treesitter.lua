return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = "TSUpdate",
    config = function()
        require("nvim-treesitter").install({ "rust" })

        vim.api.nvim_create_autocmd("Filetype", {
            pattern = { "rust" },
            callback = function()
                vim.treesitter.start()

                vim.wo.foldmethod = "expr"
                vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
                vim.wo.foldlevel = 99

                vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end,
        })
    end,
}
