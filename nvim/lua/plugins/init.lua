local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
	"clone",
	"--filter=blob:none",
	"https://github.com/folke/lazy.nvim.git",
	"--branch=stable",
	lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    -- colorschemes
    "nyoom-engineering/oxocarbon.nvim",
    "EdenEast/nightfox.nvim",

    -- icons
    "nvim-mini/mini.icons",

    -- comment out stuff
    "numToStr/Comment.nvim",

    -- autopairs
    "windwp/nvim-autopairs",

    -- startup
    "goolord/alpha-nvim",

    -- discord
    "vyfor/cord.nvim",

    -- auto create parent directories
    "jghauser/mkdir.nvim",

    -- telescope
    require("plugins.telescope"),

    -- treesitter
    require("plugins.treesitter"),

    -- markdown
    require("plugins.markdown-preview"),

    require("plugins.render-markdown"),

    -- auto completion
    require("plugins.blink"),

    require("plugins.mason"),

    -- smooth cursor
    require("plugins.cursor"),

    require("plugins.taka-time"),
},
{
    rocks = {
        enabled = false,
}
})

require("plugins.alpha")
require("plugins.autopairs")
require("plugins.discord")
