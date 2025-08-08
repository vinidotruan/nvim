vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

require("nvim-tree").setup({
  view = {
    side = "right",  -- positions the file tree on the right
  },
  -- You can add other customizations here if needed
})

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "nvchad.autocmds"

vim.schedule(function()
  require "mappings"
end)

-- Função para alternar inlay hints
function ToggleInlayHints()
  local clients = vim.lsp.get_clients()
  for _, client in pairs(clients) do
    if client.server_capabilities.inlayHintProvider then
      if vim.lsp.inlay_hint.is_enabled() then
        vim.lsp.inlay_hint.enable(false)
        print("Inlay hints disabled")
      else
        vim.lsp.inlay_hint.enable(true)
        print("Inlay hints enabled")
      end
      return
    end
  end
  print("No inlay hint support found for the current LSP client.")
end

vim.api.nvim_set_keymap('n', '<Leader>i', ':lua ToggleInlayHints()<CR>', { noremap = true, silent = true })

