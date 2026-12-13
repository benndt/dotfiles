require("nvchad.configs.lspconfig").defaults()

local servers = {
  "bashls",
  "gdscript",
  "gdshader_lsp",
  "justls",
  "markdown_oxide",
  "tombi",
  "typos_lsp",
  "yamlls",
}

vim.lsp.enable(servers)
