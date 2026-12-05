return {
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = { "lua_ls", "pyright", "ts_ls", "gopls" },
    },
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
    config = function(_, opts)
      -- a bare expression at the end of a notebook cell is how you display a value
      vim.lsp.config("pyright", {
        settings = { python = { analysis = { diagnosticSeverityOverrides = { reportUnusedExpression = "none" } } } },
      })
      require("mason-lspconfig").setup(opts)
      -- dartls ships with the Dart SDK, not Mason, so enable it directly.
      -- guarded so machines without Dart don't log a config error.
      if vim.fn.executable("dart") == 1 then
        vim.lsp.enable("dartls")
      end

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
        callback = function(event)
          local map = function(keys, fn, desc)
            vim.keymap.set("n", keys, fn, { buffer = event.buf, desc = "LSP: " .. desc })
          end
          local pickers = require("telescope.builtin")
          map("grd", pickers.lsp_definitions, "Goto definition")
          map("grr", pickers.lsp_references, "Goto references")
          map("gri", pickers.lsp_implementations, "Goto implementation")
          map("grt", pickers.lsp_type_definitions, "Goto type definition")
          map("grs", pickers.lsp_document_symbols, "Document symbols")
          map("grn", vim.lsp.buf.rename, "Rename")
          map("gra", vim.lsp.buf.code_action, "Code action")
          map("K", vim.lsp.buf.hover, "Hover docs")
        end,
      })
    end,
  },
}
