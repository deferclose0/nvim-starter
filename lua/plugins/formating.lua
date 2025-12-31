return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    opts = {
      formatters_by_ft = {
        go = { "goimports", "gofumpt", "golines" },
        lua = { "stylua" },
        json = { "jq" },
      },
      format_on_save = {
        lsp_fallback = true,
        timeout_ms = 2000,
      },
    },
    config = function(_, opts)
      require("conform").setup(opts)
    end,
  },
}

