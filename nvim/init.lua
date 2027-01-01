-- ~/.config/nvim/init.lua

vim.api.nvim_set_hl(0, "Normal",   { bg = "none" })
vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })

vim.opt.expandtab   = true -- convert tabs to spaces
vim.opt.tabstop     = 4    -- number of spaces a <tab> counts for
vim.opt.softtabstop = 4    -- number of spaces inserted when pressing <tab>
vim.opt.shiftwidth  = 4    -- number of spaces used for auto-indenting (>> and <<)
