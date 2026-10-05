require("sten.pack") -- Load vim.pack
require("sten")

-- Set the path for the python host program
vim.g.python3_host_prog = vim.env.XDG_CONFIG_HOME .. "/pyvirtualenvs/neovim/bin/python"
