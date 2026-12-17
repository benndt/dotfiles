require "nvchad.autocmds"

vim.api.nvim_create_autocmd("VimEnter", {
  callback = function(data)
    local has_args = vim.fn.argc() > 0
    local is_directory = vim.fn.isdirectory(data.file) == 1

    if has_args and not is_directory then
      return
    end

    require("nvim-tree.api").tree.open()
  end,
})
