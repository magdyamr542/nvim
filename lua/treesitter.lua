-- The plugin itself is installed read-only via Nix, so compiled parsers
-- can't live inside it; install them into the writable data dir instead.
-- Must be prepended to runtimepath so it's found before the read-only plugin dir.
local parser_install_dir = vim.fn.stdpath('data') .. '/site'
vim.fn.mkdir(parser_install_dir, 'p')
vim.opt.runtimepath:prepend(parser_install_dir)

require 'nvim-treesitter.configs'.setup {
  parser_install_dir = parser_install_dir,

  -- A list of parser names, or "all"
  ensure_installed = { "javascript", "python", "typescript", "json", "html", "go", "vim", "lua", "c", "rust" },

  highlight = {
    -- `false` will disable the whole extension
    enable = true,

    -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
    -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
    -- Using this option may slow down your editor, and you may see some duplicate highlights.
    -- Instead of true it can also be a list of languages
    additional_vim_regex_highlighting = false,
  },
  indent = {
    enable = false
  },

  yati = { enable = true },
  playground = {
    enable = true,
    disable = {},
    updatetime = 25,         -- Debounced time for highlighting nodes in the playground from source code
    persist_queries = false, -- Whether the query persists across vim sessions
    keybindings = {
      toggle_query_editor = 'o',
      toggle_hl_groups = 'i',
      toggle_injected_languages = 't',
      toggle_anonymous_nodes = 'a',
      toggle_language_display = 'I',
      focus_language = 'f',
      unfocus_language = 'F',
      update = 'R',
      goto_node = '<cr>',
      show_help = '?',
    },
  }
}
