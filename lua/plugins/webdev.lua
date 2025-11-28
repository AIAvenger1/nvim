-- ~/.config/nvim/lua/plugins/webdev.lua
return {
  -- Extra Treesitter languages & autotag support
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}

      local extra = {
        "tsx",
        "typescript",
        "javascript",
        "html",
        "css",
        "json",
      }

      local function add(lang)
        if not vim.tbl_contains(opts.ensure_installed, lang) then
          table.insert(opts.ensure_installed, lang)
        end
      end

      for _, lang in ipairs(extra) do
        add(lang)
      end

      -- enable autotag support (used with nvim-ts-autotag)
      opts.autotag = opts.autotag or {}
      opts.autotag.enable = true
    end,
  },

  -- Auto-close / auto-rename JSX & HTML tags
  {
    "windwp/nvim-ts-autotag",
    lazy = true,
    ft = {
      "html",
      "javascriptreact",
      "typescriptreact",
      "javascript",
      "typescript",
      "tsx",
    },
  },

  -- Prettier via conform.nvim (LazyVim handles format-on-save)
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}

      local fb = opts.formatters_by_ft

      local web_fts = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "tsx",
        "json",
        "html",
        "css",
      }

      -- Use Prettier as the formatter for these filetypes
      for _, ft in ipairs(web_fts) do
        fb[ft] = { "prettier" }
      end
      -- ❗ Do NOT set opts.format_on_save here.
      -- LazyVim will automatically call conform on save.
    end,
  },
}
