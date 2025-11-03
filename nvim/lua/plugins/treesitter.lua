-- treesitter.lua
return {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    config = function()
      local configs = require 'nvim-treesitter.configs'

      configs.setup {
        ensure_installed = { 'c', 'lua', 'vim', 'java', 'vimdoc', 'dockerfile', 'git_config' , 'query', 'elixir', 'heex', 'javascript', 'html', 'python' },
        sync_install = false,
        highlight = { enable = true },
        indent = { enable = true },
      }
    end,
}
