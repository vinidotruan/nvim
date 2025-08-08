require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
-- map({"n", "i", "v"}, "<A-h>", "<D-h>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
--
-- local map = vim.keymap.set

-- Mostra o erro em floating window
map('n', '<leader>q', function()
  vim.diagnostic.open_float(nil, { focusable = false, scope = "line" })
end, { desc = "Mostrar erro do LSP em floating window" })

map('n', '<leader>ke', ':NvimTreeFindFile<CR>', {
  noremap = true,
  silent = true,
  desc   = "Find current file in NvimTree"
})
