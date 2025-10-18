-- MPL keymaps

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
vim.keymap.set('n', '[d', function() vim.diagnostic.jump({count = -1, float = true}) end, { desc = 'Go to previous [D]iagnostic message' })
vim.keymap.set('n', ']d', function() vim.diagnostic.jump({count = 1, float = true}) end, { desc = 'Go to next [D]iagnostic message' })
vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = 'Show diagnostic [E]rror messages' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Remap for dealing with word wrap
vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Remap for moving a line down
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv", {})
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv", {})

-- alternate esc
vim.keymap.set('i', 'jk', '<Esc>', { desc = '<Esc> using jk' })
vim.keymap.set('i', 'kj', '<Esc>', { desc = '<Esc> using kj' })

-- buffer commands
vim.keymap.set('n', '[b', ':bprev<CR>', { desc = 'previous buffer' })
vim.keymap.set('n', ']b', ':bnext<CR>', { desc = 'next buffer' })
vim.keymap.set('n', '<leader>x', ':bd<CR>', { desc = 'delete buffer' })

-- cd to directory of current file
vim.keymap.set('n', '<leader>C', ':cd %:h', { desc = 'cd to directory of current file' })

-- Neorg keymap
vim.keymap.set({ 'n' }, '<Leader>ni', ':Neorg index<CR>', { silent = true })
vim.keymap.set({ 'n' }, '<Leader>nc', ':Neorg toggle-concealer<CR>', { silent = true })

-- Oil keymap
vim.keymap.set("n", "-", "<CMD>Oil<CR>", {desc = "Open parent directory"})
