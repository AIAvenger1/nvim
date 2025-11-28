-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
return {
  {
    -- No plugin name needed: this injects keymaps directly
    keys = {
      -- WINDOW navigation (splits)
      { "<C-h>", "<C-w>h", desc = "Move to left window" },
      { "<C-l>", "<C-w>l", desc = "Move to right window" },

      -- TAB navigation
      { "H", "gT", mode = "n", desc = "Previous tab" }, -- Shift+h
      { "L", "gt", mode = "n", desc = "Next tab" }, -- Shift+l
    },
    -- Show diagnostics in a floating window for the current line
    vim.keymap.set("n", "gl", function()
      vim.diagnostic.open_float(nil, { focus = false, scope = "line" })
    end, { desc = "Line diagnostics (float)" }),
  },
  -- e.g. in lua/config/keymaps.lua or any plugin spec
  vim.keymap.set("n", "<leader>cU", function()
    if LazyVim and LazyVim.lsp and LazyVim.lsp.action then
      LazyVim.lsp.action["source.removeUnused.ts"]()
    end
  end, { desc = "TS: remove unused (code action)" }),
}
