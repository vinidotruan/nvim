
-- ~/.config/nvim/lua/custom/null-ls.lua

local null_ls = require("null-ls")

-- Configurações de Prettier
null_ls.setup({
  sources = {
    null_ls.builtins.formatting.prettier.with({
      -- Especifica que o Prettier deve usar o parser 'blade' para arquivos .blade.php
      filetypes = { "javascript", "typescript", "css", "html", "json", "blade" },
      extra_filetypes = { "blade" },
    }),
    null_ls.builtins.diagnostics.phpcs.with({
      prefer_local = "vendor/bin",
      extra_args = { "--standard=PSR12", "--report=json", "--cache=.phpcs-cache","--exclude=PEAR.WhiteSpace.ScopeIndent,PEAR.WhiteSpace.ObjectOperatorIndent",},
      method = null_ls.methods.DIAGNOSTICS_ON_SAVE,
    }),
  },
  -- Configura o format on save
  on_attach = function(client, bufnr)
    if client.resolved_capabilities.document_formatting then
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = vim.api.nvim_create_augroup("Format", { clear = true }),
        buffer = bufnr,
        callback = function()
          vim.lsp.buf.formatting_sync()
        end,
      })
    end
  end,
})

