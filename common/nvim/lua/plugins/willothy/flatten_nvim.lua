---@type LazyPluginSpec
return {
  "willothy/flatten.nvim",
  lazy = false,
  priority = 1001,
  opts = {
    integrations = {
      wezterm = vim.env.WEZTERM_EXECUTABLE ~= "",
    },
    window = {
      open = "smart",
    },
  },
}
