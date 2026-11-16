-- A "real" editor window: not floating, and showing a normal file buffer
-- (terminals, the file tree, quickfix, help, and debug panels are all excluded).
local function is_editor_win(win)
  if vim.api.nvim_win_get_config(win).relative ~= "" then
    return false
  end
  return vim.bo[vim.api.nvim_win_get_buf(win)].buftype == ""
end

-- Remember the last editor window you were in
local last_editor_win
vim.api.nvim_create_autocmd("WinEnter", {
  callback = function()
    local win = vim.api.nvim_get_current_win()
    if is_editor_win(win) then
      last_editor_win = win
    end
  end,
})

-- Move focus to an editor window before changing buffers
local function focus_editor_win()
  if is_editor_win(vim.api.nvim_get_current_win()) then
    return
  end
  if last_editor_win
    and vim.api.nvim_win_is_valid(last_editor_win)
    and vim.api.nvim_win_get_tabpage(last_editor_win) == vim.api.nvim_get_current_tabpage()
    and is_editor_win(last_editor_win)
  then
    vim.api.nvim_set_current_win(last_editor_win)
    return
  end
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if is_editor_win(win) then
      vim.api.nvim_set_current_win(win)
      return
    end
  end
end

-- Close a buffer without closing its window (keeps your layout intact)
local function close_buf(n)
  require("mini.bufremove").delete(n, false)
end

local function bufferline_cmd(cmd)
  return function()
    focus_editor_win()
    vim.cmd(cmd)
  end
end

local keys = {
  { "<S-l>", bufferline_cmd("BufferLineCycleNext"), desc = "Next tab" },
  { "<S-h>", bufferline_cmd("BufferLineCyclePrev"), desc = "Previous tab" },
  { "<C-Tab>", bufferline_cmd("BufferLineCycleNext"), mode = { "n", "i" }, desc = "Next tab" },
  { "<C-S-Tab>", bufferline_cmd("BufferLineCyclePrev"), mode = { "n", "i" }, desc = "Previous tab" },
  { "<leader>x", function() close_buf(0) end, desc = "Close tab" },
  { "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", desc = "Close other tabs" },
  { "<leader>bp", "<cmd>BufferLineTogglePin<CR>", desc = "Pin tab" },
  { "<leader>bm", "<cmd>BufferLineMoveNext<CR>", desc = "Move tab right" },
  { "<leader>bM", "<cmd>BufferLineMovePrev<CR>", desc = "Move tab left" },
  { "<leader>bb", bufferline_cmd("BufferLinePick"), desc = "Pick tab by letter" },
}

for i = 1, 9 do
  table.insert(keys, {
    "<leader>" .. i,
    bufferline_cmd("BufferLineGoToBuffer " .. i),
    desc = "Go to tab " .. i,
  })
end

return {
  "akinsho/bufferline.nvim",
  version = "*",
  event = "VeryLazy",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    "nvim-mini/mini.bufremove",
  },
  keys = keys,
  opts = {
    options = {
      mode = "buffers",
      diagnostics = "nvim_lsp",
      always_show_bufferline = true,
      show_buffer_close_icons = true,
      show_close_icon = false,
      separator_style = "thin",
      close_command = close_buf,
      right_mouse_command = close_buf,
      -- Clicking a tab: go to an editor window first, then show the file there
      left_mouse_command = function(bufnr)
        focus_editor_win()
        vim.api.nvim_set_current_buf(bufnr)
      end,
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
