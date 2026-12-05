-- Linting
vim.pack.add { 'https://github.com/mfussenegger/nvim-lint' }

local lint = require 'lint'
lint.linters_by_ft = {
  markdown = { 'markdownlint-cli2' },
  go = { 'golangcilint' },
  python = { 'ruff' },
  sh = { 'shellcheck' },
  bash = { 'shellcheck' },
}

-- Custom args for shellcheck (-x to follow sourced files)
lint.linters.shellcheck.args = {
  '-x',
  unpack(lint.linters.shellcheck.args),
}

-- Create autocommand which carries out the actual linting
-- on the specified events.
local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })
vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
  group = lint_augroup,
  callback = function()
    if vim.bo.modifiable then lint.try_lint() end
  end,
})
