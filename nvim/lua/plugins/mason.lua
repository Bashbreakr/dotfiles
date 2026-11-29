return {
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { 
            "williamboman/mason.nvim",
            "neovim/nvim-lspconfig",
            "saghen/blink.cmp",
        },
        config = function()
            local capabilities = require("blink.cmp").get_lsp_capabilities()

            require("mason-lspconfig").setup({
                ensure_installed = { "rust_analyzer" },
                handlers = {
                    function(server_name)
                        vim.lsp.config[server_name] = vim.tbl_deep_extend("force", {
                            capabilities = capabilities,
                        }, vim.lsp.config[server_name] or {})
                        vim.lsp.enable(server_name)
                    end,
                },
            })
        end,
    },
}
