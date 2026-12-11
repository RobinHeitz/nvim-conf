-- nvim-treesitter `main` branch (rewrite). The old `nvim-treesitter.configs`
-- module no longer exists; highlighting/indent are enabled per-filetype below.
-- Installing parsers requires the `tree-sitter` CLI (brew install tree-sitter-cli).
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- the main branch does not support lazy-loading
  build = ":TSUpdate",
  dependencies = {
    "windwp/nvim-ts-autotag",
  },
  config = function()
    local ts = require("nvim-treesitter")
    ts.setup()

    -- ensure these language parsers are installed (no-op if already present)
    ts.install({
      "json",
      "javascript",
      "typescript",
      "tsx",
      "yaml",
      "html",
      "css",
      "prisma",
      "markdown",
      "markdown_inline",
      "svelte",
      "graphql",
      "bash",
      "lua",
      "vim",
      "dockerfile",
      "gitignore",
      "query",
      "vimdoc",
      "c",
    })

    -- enable treesitter highlighting + indentation for any buffer with a parser
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("robin_treesitter", { clear = true }),
      callback = function(args)
        if not pcall(vim.treesitter.start, args.buf) then
          return
        end
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })

    -- autotagging (configured directly now, not through treesitter)
    require("nvim-ts-autotag").setup()

    -- incremental selection: built into nvim 0.12 as `an` / `in` in visual mode
    vim.keymap.set("n", "<C-space>", "van", { remap = true, desc = "Start treesitter selection" })
    vim.keymap.set("x", "<C-space>", "an", { remap = true, desc = "Expand treesitter selection" })
    vim.keymap.set("x", "<bs>", "in", { remap = true, desc = "Shrink treesitter selection" })
  end,
}
