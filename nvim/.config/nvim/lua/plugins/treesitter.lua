local treesitter = require("nvim-treesitter")

local parsers = {
  "bash",
  "c",
  "cpp",
  "c_sharp",
  "css",
  "go",
  "html",
  "java",
  "javascript",
  "json",
  "latex",
  "lua",
  "markdown",
  "markdown_inline",
  "python",
  "rust",
  "tsx",
  "typescript",
  "yaml",
}

treesitter.install(parsers)

-- filetypes don't always match parser names (e.g. sh -> bash), so resolve the
-- parser at runtime; nvim-treesitter registers its mappings after init.lua
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(args.match)
    if not vim.list_contains(parsers, lang) then
      return
    end
    vim.treesitter.start(args.buf, lang)
    vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    -- vim.wo.foldmethod = 'expr'
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})