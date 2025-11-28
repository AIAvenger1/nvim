return {
  {
    "folke/tokyonight.nvim",
    lazy = false, -- load it immediately
    priority = 1000, -- make sure it loads before other plugins
    opts = {
      style = "night", -- "night", "storm", "moon", "day"
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd.colorscheme("tokyonight-night")
    end,
  },
}
