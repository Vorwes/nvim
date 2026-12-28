-- Run by lazygit on Windows as `nvim -l lazygit-edit.lua <line> <file>...`.
-- Asks the neovim instance that launched lazygit ($NVIM) to open the files.
-- One short-lived process, because each `nvim --server` call is slow on Windows.
local files = {}
for i = 2, #arg do
	files[#files + 1] = vim.fn.fnamemodify(arg[i], ":p")
end

local channel = vim.fn.sockconnect("pipe", vim.env.NVIM, { rpc = true })
vim.rpcrequest(channel, "nvim_exec_lua", "require('craftzdog.utils.lazygit').edit(...)", { files, tonumber(arg[1]) })
