return {
  {
    "lervag/vimtex",
    lazy = false,
    tag = "v2.17",
    config = function()
      -- restore focus to vim after compiling a document
      -- defering by a fixed time is a workaround to ensure sioyek is activated before reactivating neovim
      local function refocus_vim()
        vim.defer_fn(function()
          local win = vim.g.vim_window_id

          if win and win ~= "" then
            vim.fn.system({
              "xdotool",
              "windowactivate",
              "--sync",
              win,
            })
          end
        end, 500)
      end

      -- store window ID when neovim starts
      vim.g.vim_window_id = vim.fn.system("xdotool getactivewindow"):gsub("%s+", "")

      vim.api.nvim_create_autocmd("User", {
        pattern = "VimtexEventView",
        callback = refocus_vim,
        desc = "Refocus Neovim after Sioyek opens compiled document",
      })
    end,
    init = function()
      vim.g.vimtex_imaps_enabled = 0 -- i.e., disable global vimtex settings

      vim.g.vimtex_view_method = "sioyek"

      -- ensure Vim starts with a server in order for the inverse search to work
      if vim.v.servername == "" then
        vim.fn.remote_startserver("VIM")
      end

      vim.g.vimtex_quickfix_open_on_warning = 0 --  don't open quickfix if there are only warnings
      vim.g.vimtex_quickfix_ignore_filters = {
        "Underfull",
        "Overfull",
        "LaTeX Warning: .\\+ float specifier changed to",
        "Package hyperref Warning: Token not allowed in a PDF string",
      }
    end,
  },
}
