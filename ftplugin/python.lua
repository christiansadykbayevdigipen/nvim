vim.keymap.set("n", "<leader>rp", function()
  vim.cmd("write")
  local venv = vim.env.VIRTUAL_ENV
  local python = venv and (venv .. "/bin/python") or "python3"
  local file = vim.fn.shellescape(vim.fn.expand("%:p"))
  require("toggleterm").exec(python .. " " .. file, 1)
end, { buffer = true, desc = "Run Python file" })
