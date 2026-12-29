return {
  "sbdchd/neoformat",
  config = function()
    vim.api.nvim_create_autocmd("BufWritePre", {
      callback = function()
        pcall(vim.cmd, "undojoin")
        vim.cmd("Neoformat")
      end,
    })
  end,
}
