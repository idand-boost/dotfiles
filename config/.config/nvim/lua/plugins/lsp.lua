return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      ["*"] = {
        keys = {
          -- K jumps 5 lines (see config/keymaps.lua), so hover moves to gh
          { "K", false },
          { "gh", vim.lsp.buf.hover, desc = "Hover" },
        },
      },
    },
  },
}
