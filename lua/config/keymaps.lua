-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set({ "n", "i", "v" }, "<C-s>", "<cmd>wa<cr><esc>", { desc = "Save all buffers" })

-- Move notification history off <leader>n - conflicts with denim.nvim note keymaps
vim.keymap.del("n", "<leader>n")
vim.keymap.set("n", "<leader>N", function()
  if Snacks.config.picker and Snacks.config.picker.enabled then
    Snacks.picker.notifications()
  else
    Snacks.notifier.show_history()
  end
end, { desc = "Notification History" })
