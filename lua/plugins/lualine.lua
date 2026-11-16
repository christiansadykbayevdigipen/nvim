return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = function()
    local navy, glass = "#0A2540", "#123B5E"
    local white, gray = "#EAF8FF", "#7FB2D1"

    local function mode_colors(bg)
      return {
        a = { fg = navy, bg = bg, gui = "bold" },
        b = { fg = white, bg = glass },
        c = { fg = gray, bg = "NONE" },
      }
    end

    local theme = {
      normal = mode_colors("#6CCBFF"),
      insert = mode_colors("#8BE04E"),
      visual = mode_colors("#FFD36B"),
      replace = mode_colors("#FF7A90"),
      command = mode_colors("#3DDBD9"),
      inactive = mode_colors(glass),
    }

    local cap_l = vim.fn.nr2char(0xe0b6) -- rounded left cap
    local cap_r = vim.fn.nr2char(0xe0b4) -- rounded right cap

    return {
      options = {
        theme = theme,
        globalstatus = true,
        component_separators = "",
        section_separators = { left = cap_r, right = cap_l },
      },
      sections = {
        lualine_a = { { "mode", separator = { left = cap_l }, right_padding = 2 } },
        lualine_b = { "branch", "diff" },
        lualine_c = { { "filename", path = 1 }, "diagnostics" },
        lualine_x = { "filetype" },
        lualine_y = { "progress" },
        lualine_z = { { "location", separator = { right = cap_r }, left_padding = 2 } },
      },
    }
  end,
}
