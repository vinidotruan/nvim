
-- ~/.config/nvim/lua/custom/null-ls.lua

local null_ls = require("null-ls")

-- Configurações de Prettier
null_ls.setup({
  sources = {
    null_ls.builtins.formatting.prettier.with({
      -- Especifica que o Prettier deve usar o parser 'blade' para arquivos .blade.php
      filetypes = { "javascript", "typescript", "css", "html", "json", "php", "blade" },
      extra_filetypes = { "blade" },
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
