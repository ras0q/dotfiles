---@type LazyPluginSpec
return {
  "nvim-treesitter/nvim-treesitter-context",
  cond = false,
  event = { "BufReadPre", "BufNewFile" },
  opts = {},
}
