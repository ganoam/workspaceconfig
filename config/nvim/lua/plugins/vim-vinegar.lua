-- Netrw bindings
return {
  "tpope/vim-vinegar",
  config = function()
    vim.keymap.set('n', '-', '<Plug>VinegarUp',
      { desc = "Open netrw at file's dir / go up", remap = true })
    -- vinegar's remaining binds are netrw-buffer-local and use <SID>
    -- functions; patch descs onto them instead of re-declaring
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "netrw",
      callback = function()
        for lhs, desc in pairs({
          ["-"] = "Go up a directory",
          ["~"] = "Go to home directory",
          ["."] = "Prepend filename to command line",
          ["gh"] = "Toggle hidden files",
          ["y."] = "Yank absolute path",
        }) do
          local m = vim.fn.maparg(lhs, "n", false, true)
          if m.lhs ~= "" then
            m.desc = desc
            pcall(vim.fn.mapset, "n", 0, m)
          end
        end
      end,
    })
  end,
}
