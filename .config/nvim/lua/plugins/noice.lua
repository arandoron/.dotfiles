return {
  {
    "folke/noice.nvim",
    opts = function(_, opts)
      -- stop displaying notifications without information
      table.insert(opts.routes, {
        filter = {
          event = "notify",
          find = "No information available",
        },
        opts = {
          skip = true,
        },
      })

      -- stop message spam when editing java files
      -- topic discussion: https://github.com/LazyVim/LazyVim/discussions/1439
      table.insert(opts.routes, {
        filter = {
          event = "lsp",
          kind = "progress",
          find = "jdtls",
        },
        opts = {
          skip = true,
        },
      })

      -- stop message spam when editing python files
      -- solution: https://github.com/LazyVim/LazyVim/discussions/7207
      table.insert(opts.routes, {
        filter = {
          event = "lsp",
          kind = "progress",
          any = {
            { find = "pyright" },
            { find = "basedpyright" },
          },
        },
        opts = {
          skip = true,
        },
      })

      -- class command line instead of pop-up
      opts.cmdline = {
        view = "cmdline",
      }
      opts.presets = {
        lsp_doc_border = true,
        command_palette = false,
      }
    end,
  },
}
