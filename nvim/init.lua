local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("settings")
require("keymaps")
require("autocommands")

require("lazy").setup({
	{ import = "plugins" },
	{ import = "plugins.lsp" },
})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "go", "markdown" },
    callback = function()
        vim.treesitter.start()
    end,
})

vim.opt.mouse = "a"
vim.opt.mousescroll = "ver:15,hor:6"
