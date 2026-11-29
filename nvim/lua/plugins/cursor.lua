return {
    {
        "gen740/SmoothCursor.nvim",
        config = function()
            require("smoothcursor").setup({
                cursor = "λ",
                linehl = nil,
            })
        end,
    }
}
