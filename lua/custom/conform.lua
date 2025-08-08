-- ~/.config/nvim/lua/custom/conform.lua

local M = {}

function M.setup()
  require("conform").setup({
    format_on_save = {
      -- Habilita a formatação ao salvar
      enabled = true,
      -- Padrões de arquivo para formatar ao salvar
      pattern = { "*" },
    },
    -- Define os formatadores para diferentes filetypes
    formatters_by_ft = {
      -- Configuração para arquivos Blade
      blade = { "prettier" },
      -- Configurações para outros filetypes, se necessário
      html = { "prettier" },
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      typescript = { "prettier" },
      typescriptreact = { "prettier" },
      css = { "prettier" },
      scss = { "prettier" },
      json = { "prettier" },
      php = { "prettier" },
      -- Adicione outros filetypes conforme necessário
    },
    -- Configurações globais dos formatadores
    formatters = {
      prettier = {
        command = "prettier",
        args = { "--stdin-filepath", vim.api.nvim_buf_get_name(0) },
        stdin = true,
      },
      -- Adicione outros formatadores, se necessário
    },
  })
end

return M

