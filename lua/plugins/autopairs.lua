return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  dependencies = { "nvim-treesitter/nvim-treesitter", "hrsh7th/nvim-cmp" },
  config = function()
    local npairs = require("nvim-autopairs")

    npairs.setup({
      check_ts = true, -- use Treesitter to avoid pairing in strings, etc.
      ts_config = {
        javascript = { "string", "template_string" },
        typescript = { "string", "template_string" },
        javascriptreact = { "string", "template_string" },
        typescriptreact = { "string", "template_string" },
        tsx = { "string", "template_string" },
      },
      -- IMPORTANT: keep map_cr = true so <CR> between pairs is handled
      map_cr = true,
    })

    -- integrate with nvim-cmp so selecting a function inserts `(`
    local ok, cmp = pcall(require, "cmp")
    if ok then
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end
  end,
}
