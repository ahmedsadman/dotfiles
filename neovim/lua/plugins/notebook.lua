-- .ipynb files open as markdown via jupytext (rendered by render-markdown);
-- quarto + otter give LSP inside the code blocks and send them to molten,
-- which runs them in a Jupyter kernel and keeps the output under each block.

-- jupytext wraps markdown cells that contain ``` fences in
-- <!-- #region --> ... <!-- #endregion -->; fences in there are examples, not code cells
local function in_markdown_cell(row)
  for r = row, 1, -1 do
    local line = vim.fn.getline(r)
    if line:match("^<!%-%- #endregion") then
      return false
    elseif line:match("^<!%-%- #region") then
      return true
    end
  end
  return false
end

-- jump to the first line of the next/previous python code cell
local function goto_cell(backward)
  local pos = vim.api.nvim_win_get_cursor(0)
  if backward then
    -- search from the line above so the current block's own fence is skipped
    vim.api.nvim_win_set_cursor(0, { math.max(pos[1] - 1, 1), 0 })
  end
  while vim.fn.search("^```python", backward and "bW" or "W") > 0 do
    if not in_markdown_cell(vim.fn.line(".")) then
      vim.cmd("normal! j")
      return
    end
  end
  vim.api.nvim_win_set_cursor(0, pos)
end

return {
  {
    "GCBallesteros/jupytext.nvim",
    opts = { style = "markdown", output_extension = "md", force_ft = "markdown" },
    config = function(_, opts)
      -- jupytext opens an existing temp file (<name>.md) instead of the notebook and
      -- :w writes it back, so a temp file left by a crash would silently replace the code.
      -- Defined before setup() so it runs before jupytext's own BufReadCmd.
      vim.api.nvim_create_autocmd("BufReadCmd", {
        pattern = "*.ipynb",
        callback = function(ev)
          local md = require("jupytext.utils").get_jupytext_file(ev.file, opts.output_extension)
          if vim.uv.fs_stat(md) then
            vim.notify(
              ("Opened %s instead of the notebook (leftover temp file?). :w writes it into the .ipynb; delete it if stale."):format(md),
              vim.log.levels.WARN
            )
          end
        end,
      })
      require("jupytext").setup(opts)
      -- quarto only for notebooks, not every markdown file
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "markdown",
        callback = function(ev)
          if ev.file:match("%.ipynb$") then
            require("quarto").activate()
          end
        end,
      })
    end,
  },
  {
    "quarto-dev/quarto-nvim",
    dependencies = {
      {
        "jmbuhr/otter.nvim",
        -- a bare expression ending a cell is how notebooks display a value; only
        -- silences pyright in otter's hidden copy of the cells, not in .py files
        opts = { buffers = { preambles = { python = { "# pyright: reportUnusedExpression=false" } } } },
      },
    },
    lazy = true,
    opts = {
      lspFeatures = { languages = { "python" }, chunks = "all" },
      codeRunner = {
        ft_runners = {
          python = function(cell, ignore_cols)
            if not in_markdown_cell(cell.range.from[1] + 1) then
              require("quarto.runner.molten").run(cell, ignore_cols)
            end
          end,
        },
        -- other fences (e.g. ```bash examples inside markdown cells) must not hit the python kernel
        default_method = function(cell)
          vim.notify(("Not running %s block"):format(cell.lang or "non-python"))
        end,
      },
    },
  },
  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    -- load at startup, not on the keys below, so the autocmds in config exist
    -- before the first :MoltenInit
    lazy = false,
    build = ":UpdateRemotePlugins",
    init = function()
      -- molten's python deps (pynvim, jupyter_client) live in a dedicated venv, see DEPENDENCIES.md
      vim.g.python3_host_prog = vim.fn.stdpath("data") .. "/venv/bin/python"
      -- output stays under the code instead of a popup. Not below the closing
      -- fence (molten_virt_lines_off_by_1): render-markdown hides that line.
      vim.g.molten_auto_open_output = false
      vim.g.molten_virt_text_output = true
      vim.g.molten_wrap_output = true
    end,
    config = function()
      -- outputs already in the notebook show up once a kernel is started.
      -- Skipped when it has none: import tags every unrun cell "Never Run".
      vim.api.nvim_create_autocmd("User", {
        pattern = "MoltenInitPost",
        callback = function()
          local file = vim.api.nvim_buf_get_name(0)
          if not file:match("%.ipynb$") then
            return
          end
          vim.b.molten_kernel = true
          local cells = vim.json.decode(table.concat(vim.fn.readfile(file), "\n")).cells
          if vim.iter(cells):any(function(c) return c.outputs and #c.outputs > 0 end) then
            vim.cmd("MoltenImportOutput")
          end
        end,
      })
      -- and outputs of code run here are written into it on save. The flag check
      -- comes first so saving without a kernel doesn't start molten's python host.
      vim.api.nvim_create_autocmd("BufWritePost", {
        pattern = "*.ipynb",
        callback = function()
          if vim.b.molten_kernel and #vim.fn.MoltenRunningKernels(true) > 0 then
            vim.cmd("MoltenExportOutput!")
          end
        end,
      })
    end,
    keys = {
      { "<leader>ji", "<cmd>MoltenInit<cr>", desc = "Jupyter: start kernel" },
      { "<leader>jr", "<cmd>QuartoSend<cr>", desc = "Jupyter: run cell" },
      -- an ex command (not a lua callback) so the visual marks are set when it runs
      { "<leader>jr", ":<C-u>MoltenEvaluateVisual<cr>", mode = "x", desc = "Jupyter: run selection" },
      {
        "<leader>jn",
        function()
          vim.cmd.QuartoSend()
          goto_cell(false)
        end,
        desc = "Jupyter: run cell, go to next",
      },
      { "<leader>ja", "<cmd>QuartoSendAbove<cr>", desc = "Jupyter: run cell and all above" },
      { "<leader>jA", "<cmd>QuartoSendAll<cr>", desc = "Jupyter: run all cells" },
      { "<leader>jl", "<cmd>QuartoSendLine<cr>", desc = "Jupyter: run line" },
      { "<leader>jo", "<cmd>noautocmd MoltenEnterOutput<cr>", desc = "Jupyter: open/enter output window" },
      { "<leader>jh", "<cmd>MoltenHideOutput<cr>", desc = "Jupyter: hide output window" },
      { "<leader>jd", "<cmd>MoltenDelete<cr>", desc = "Jupyter: delete cell output" },
      { "<leader>jx", "<cmd>MoltenInterrupt<cr>", desc = "Jupyter: interrupt kernel" },
      { "<leader>jk", "<cmd>MoltenRestart!<cr>", desc = "Jupyter: restart kernel, clear outputs" },
      { "]j", function() goto_cell(false) end, desc = "Jupyter: next cell" },
      { "[j", function() goto_cell(true) end, desc = "Jupyter: previous cell" },
    },
  },
}
