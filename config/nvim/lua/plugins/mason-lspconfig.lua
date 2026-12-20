return {
  "mason-org/mason-lspconfig.nvim",
  opts = {
    automatic_enable = {
      -- installed but not wanted: snyk_ls attaches broadly and nags for
      -- SNYK_TOKEN auth on file open
      exclude = { "snyk_ls" },
    },
    ensure_installed = {
      "clangd",
      "lua_ls",
      "rust_analyzer",
      "stylua",
      -- "verible",
      -- "svlangserver",
    },
  },
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "neovim/nvim-lspconfig",
  }
}
