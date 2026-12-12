if vim.env.SSH_CONNECTION or vim.env.SSH_TTY then
    vim.g.clipboard = "osc52"
elseif vim.fn.has("mac") == 1 then
    vim.g.clipboard = "pbcopy"
end
vim.opt.clipboard = "unnamedplus"

vim.opt.tabstop = 4 -- Tab 显示宽度
vim.opt.shiftwidth = 4 -- 自动缩进宽度
vim.opt.softtabstop = 4 -- 按 Tab / Backspace 时的缩进宽度
vim.opt.smartindent = true -- 智能自动缩进
