-- GitCommands
return {
  'tpope/vim-fugitive',
  config = function()
    vim.keymap.set('n', 'y<C-G>',
      ':<C-U>call setreg(v:register, fugitive#Object(@%))<CR>',
      { desc = "Yank object path" })
  end,
}
