vim.api.nvim_set_keymap("i", "jj", "<ESC>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<c-h>", "<c-w><c-h>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<c-k>", "<c-w><c-k>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<c-j>", "<c-w><c-j>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<c-l>", "<c-w><c-l>", { noremap = true, silent = true })

-- マルチカーソル(0.13〜)と検索ハイライトを解除
-- 標準では<C-l>の役割だが、上でウィンドウ移動に割り当てているため別キーにする
vim.keymap.set("n", "<leader><Esc>", function()
  local ns = vim.api.nvim_create_namespace("nvim.multicursor")
  vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
  vim.cmd("nohlsearch")
end, { desc = "Clear multicursor and search highlight" })

-- 画面分割
vim.api.nvim_set_keymap("n", "<leader>,", ":split<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>.", ":vsplit<CR>", { noremap = true, silent = true })

-- ターミナル
vim.api.nvim_set_keymap("n", "<leader>t", ":split | terminal<CR>", { noremap = true, silent = true })

-- ターミナルを開いた時に自動でインサートモードに入る
vim.api.nvim_create_autocmd("TermOpen", {
  pattern = "*",
  command = "startinsert",
})

-- ターミナルモードからノーマルモードに戻る
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>")
