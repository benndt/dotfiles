local options = {
  formatters_by_ft = {
    gdscript = { "gdformat" },
    gdshader = { "clang-format" },
    json = { "jq" },
    jsonc = { "jq" },
    just = { "just" },
    lua = { "stylua" },
    markdown = { "rumdl" },
    toml = { "tombi" },
  },

  format_on_save = {
    timeout_ms = 500,
    lsp_format = "fallback",
  },
}

return options
