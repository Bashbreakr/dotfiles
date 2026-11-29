return {
        "iamcco/markdown-preview.nvim",
        cmd = { "MarkdowPreviewToggle", "MarkdownPreview", "MarkdwonPreviewStop" },
        build = "cd app && npm install",
        ft = { "markdown" },
}
