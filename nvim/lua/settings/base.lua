vim.g.python3_host_prog = "/usr/bin/python"

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.wrap = false
vim.opt.clipboard = "unnamedplus"
vim.opt.listchars = { tab = ">>>", trail = "·", precedes = "←", extends = "→", eol = "↲", nbsp = "␣" }
vim.opt.swapfile = false
vim.opt.showmatch = true
vim.opt.undofile = true

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.fillchars = { vert = " ", eob = " " }
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.title = true
vim.opt.ch = 0

vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
vim.opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

vim.cmd("au TextYankPost * silent! lua vim.highlight.on_yank()")

vim.filetype.add({
  extension = { service = "dosini", tcss = "css" },
  filename = {
    [".xinitrc"] = "sh",
    ["project.godot"] = "dosini",
  },
  pattern = {
    [".*/.github/workflows/.*"] = "yaml.ghactions",
    [".*/.ssh/hosts/*"] = "sshconfig",
    [".*/ssh/config"] = "sshconfig",
  },
})
