---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "catppuccin",
  integrations = {
    "rainbowdelimiters",
  },
}

M.ui = {
  statusline = {
    theme = "minimal",
  },
}

M.mason = {
  pkgs = {
    "bash-language-server",
    "clang-format",
    "gdtoolkit",
    "jq",
    "just-lsp",
    "lua-language-server",
    "markdown-oxide",
    "rumdl",
    "stylua",
    "tombi",
    "typos-lsp",
    "yaml-language-server",
  },
}

return M
