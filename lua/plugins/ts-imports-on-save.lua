return {
  {
    "neovim/nvim-lspconfig",
    init = function()
      local group = vim.api.nvim_create_augroup("TsActionsOnSave", { clear = true })

      vim.api.nvim_create_autocmd("BufWritePre", {
        group = group,
        pattern = { "*.ts", "*.tsx", "*.js", "*.jsx" },
        callback = function()
          -- if LazyVim.lsp is not available for some reason, do nothing
          if not (LazyVim and LazyVim.lsp and LazyVim.lsp.action) then
            return
          end

          -- 1) Add missing imports (vtsls: source.addMissingImports.ts)
          LazyVim.lsp.action["source.addMissingImports.ts"]()
        end,
      })
    end,
  },
}
