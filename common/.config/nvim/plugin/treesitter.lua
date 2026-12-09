local augroup = vim.api.nvim_create_augroup("config-treesitter", {})

vim.api.nvim_create_autocmd("PackChanged", {
    group = augroup,
    callback = function(event)
        if event.data.spec.name ~= "nvim-treesitter" or event.data.kind ~= "update" then
            return
        end
        if not event.data.active then
            vim.cmd.packadd("nvim-treesitter")
        end
        vim.cmd("TSUpdate")
    end,
    desc = ":TSUpdate",
})

vim.pack.add({
    "https://github.com/nvim-treesitter/nvim-treesitter",
    "https://github.com/nvim-treesitter/nvim-treesitter-context",
})

local languages = {
    "bash",
    "css",
    "diff",
    "dockerfile",
    "git_config",
    "gitcommit",
    "git_rebase",
    "gitignore",
    "gitattributes",
    "go",
    "gomod",
    "gosum",
    "gowork",
    "graphql",
    "html",
    "java",
    "javascript",
    "json",
    "json5",
    "kotlin",
    "odin",
    "php",
    "python",
    "sql",
    "scss",
    "toml",
    "tsx",
    "typescript",
    "yaml",
    "zsh",
}

-- Skips parsers that are already installed
require("nvim-treesitter").install(languages)

vim.api.nvim_create_autocmd("FileType", {
    group = augroup,
    callback = function(event)
        -- Fails when there is no parser for this filetype
        if not pcall(vim.treesitter.start, event.buf) then
            return
        end
        vim.wo[0][0].foldmethod = "expr"
        vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
    end,
    desc = "Start tree-sitter highlighting and folds",
})

require("treesitter-context").setup({
    max_lines = 3,
})
