vim.cmd(":source ~/.config/nvim/vimscript/remaps.vim")
vim.cmd(":source ~/.config/nvim/vimscript/opt.vim")
vim.cmd(":source ~/.config/nvim/vimscript/misc.vim")

require("remaps")
require("opt")
require("plugins")
require("autocmds")
