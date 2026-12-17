local function project_formatter(bufnr)
  local filename = vim.api.nvim_buf_get_name(bufnr)
  local biome_config = vim.fs.find({ "biome.json", "biome.jsonc" }, {
    path = vim.fs.dirname(filename),
    upward = true,
    type = "file",
  })[1]

  return biome_config and { "biome" } or { "prettier" }
end

return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        javascript = project_formatter,
        javascriptreact = project_formatter,
        typescript = project_formatter,
        typescriptreact = project_formatter,

        json = project_formatter,
        jsonc = project_formatter,
        html = project_formatter,
        css = project_formatter,

        graphql = { "prettier" },
      },
    },
  },
}
