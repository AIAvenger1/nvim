return {
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    -- disable inline diagnostics text
    opts.diagnostics = opts.diagnostics or {}
    opts.diagnostics.virtual_text = false
  end,
}
