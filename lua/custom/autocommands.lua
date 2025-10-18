-- MPL autocommands

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

vim.api.nvim_create_autocmd({ 'BufNewFile', 'BufEnter' }, {
  pattern = '*.txt, *.norg',
  callback = function()
    vim.opt.wrap = true
    vim.opt.linebreak = true
    vim.wo.number = false
    vim.wo.relativenumber = false
  end,
})
