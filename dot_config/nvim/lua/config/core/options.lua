vim.opt.nu = true
vim.opt.relativenumber = true

local TabLength = 2
vim.opt.tabstop = TabLength
vim.opt.softtabstop = TabLength
vim.opt.shiftwidth = TabLength
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.mouse = ""
vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.termguicolors = true
vim.opt.scrolloff = 10
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.signcolumn = "yes"
vim.opt.winborder = "rounded"

-- No status lines
vim.opt.laststatus = 0
-- Separation line between horizontal splits
vim.api.nvim_set_hl(0, "Statusline", { link = "Normal" })
vim.api.nvim_set_hl(0, "StatuslineNC", { link = "Normal" })
local str = string.rep("-", vim.api.nvim_win_get_width(0))
vim.opt.statusline = "%#WinSeparator#" .. str .. "%*"

-- Reduces time for mapings
-- vim.opt.updatetime = 250
-- vim.opt.timeoutlen = 300

-- Preview substitutions live
vim.opt.inccommand = "split"

-- Highlight when yanking
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Native UI2 (replaces noice.nvim on Neovim 0.12+)
if vim.fn.has("nvim-0.12") == 1 then
	vim.api.nvim_create_autocmd("UIEnter", {
		once = true,
		callback = function()
			local ok, ui2 = pcall(require, "vim._core.ui2")
			if ok then
				ui2.enable({})
			end
		end,
	})
end
