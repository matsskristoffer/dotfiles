return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false, -- neo-tree will lazily load itself
      keys = {
    -- Example for toggling Neo-Tree
    { '<leader>e', '<cmd>Neotree toggle<cr>', desc = 'Toggle Neo-Tree' }
  },
  opts = {
    -- Other Neo-Tree configuration options
  }
  }

}
