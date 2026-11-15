local keys = {
  { "<S-l>", "<cmd>BufferLineCycleNext<CR>", desc = "Next tab" },
  { "<S-h>", "<cmd>BufferLineCyclePrev<CR>", desc = "Previous tab" },
  { "<C-Tab>", "<cmd>BufferLineCycleNext<CR>", mode = { "n", "i" }, desc = "Next tab" },
  { "<C-S-Tab>", "<cmd>BufferLineCyclePrev<CR>", mode = { "n", "i" }, desc = "Previous tab" },
  { "<leader>x", "<cmd>bdelete<CR>", desc = "Close tab" },
  { "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", desc = "Close other tabs" },
  { "<leader>bp", "<cmd>BufferLineTogglePin<CR>", desc = "Pin tab" },
  { "<leader>bm", "<cmd>BufferLineMoveNext<CR>", desc = "Move tab right" },
  { "<leader>bM", "<cmd>BufferLineMovePrev<CR>", desc = "Move tab left" },
  { "<leader>bb", "<cmd>BufferLinePick<CR>", desc = "Pick tab by letter" },
}

-- <leader>1 .. <leader>9 jump to that tab
for i = 1, 9 do
  table.insert(keys, {
    "<leader>" .. i,
    "<cmd>BufferLineGoToBuffer " .. i .. "<CR>",
    desc = "Go to tab " .. i,
  })
end

return {
  "akinsho/bufferline.nvim",
  version = "*",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = keys,
  opts = {
    options = {
      mode = "buffers",
      diagnostics = "nvim_lsp",
      always_show_bufferline = true,
      show_buffer_close_icons = true,
      show_close_icon = false,
      separator_style = "thin",
      -- Shift the tabs to the right of the file tree when it's open
      offsets = {
        {
          filetype = "NvimTree",
          text = "File Explorer",
          highlight = "Directory",
          text_align = "left",
        },
      },
    },
  },
}
