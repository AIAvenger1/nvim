return {
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-cmdline",
    },
    config = function(_, opts)
      local cmp = require("cmp")

      -- Keep LazyVim’s default cmp setup
      cmp.setup(opts)

      -- Enable command-line completion
      cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = {
          { name = "path" },
          { name = "cmdline" },
        },
        completion = {
          -- show suggestions as soon as the text changes
          autocomplete = { require("cmp.types").cmp.TriggerEvent.TextChanged },
        },
      })

      -- Enable search completion (/ and ?)
      cmp.setup.cmdline("/", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = {
          { name = "buffer" },
        },
      })

      cmp.setup.cmdline("?", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = {
          { name = "buffer" },
        },
      })
    end,
  },
}
