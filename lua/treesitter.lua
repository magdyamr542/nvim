-- Parsers and queries are installed with nvim-treesitter.withPlugins in Nix.
-- Neovim 0.12 owns highlighting, while nvim-treesitter supplies queries and
-- its native indent expression. Use :InspectTree for the former playground.
require('nvim-treesitter').setup {}

local filetypes = {
  'c',
  'go',
  'html',
  'javascript',
  'javascriptreact',
  'json',
  'lua',
  'markdown',
  'nix',
  'python',
  'rust',
  'sh',
  'typescript',
  'typescriptreact',
  'vim',
}

local indent_filetypes = {
  c = true,
  go = true,
  javascript = true,
  javascriptreact = true,
  json = true,
  lua = true,
  nix = true,
  python = true,
  rust = true,
  typescript = true,
  typescriptreact = true,
}

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('TreesitterFeatures', { clear = true }),
  pattern = filetypes,
  callback = function(args)
    vim.treesitter.start(args.buf)

    if indent_filetypes[vim.bo[args.buf].filetype] then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
