-- Optional: the real Bearded Aquarelle Lilac colorscheme in Neovim.
--
-- Omarchy generates ~/.config/nvim/lua/plugins/theme.lua from the theme's
-- colors.toml, which parameterises aether.nvim with this palette. That gets
-- the tones right but not Bearded's own token-by-token highlighting, and a
-- theme installed from a git repo may not ship Lua of its own (omarchy-theme-set
-- drops every *.lua, because it runs at Neovim startup). So this file is
-- copied in by hand:
--
--     cp extras/nvim/bearded.lua ~/.config/nvim/lua/plugins/bearded.lua
--
-- To go back to the generated colorscheme, delete that file.
--
-- Note: this pins the flavor to aquarelle-lilac and reasserts it after
-- LazyVim applies Omarchy's choice, so Neovim keeps these colors even after
-- you switch Omarchy to a different theme. Remove it if you switch for good.

return {
	"Ferouk/bearded-nvim",
	name = "bearded",
	lazy = false,
	priority = 1000,
	build = function()
		local doc = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy", "bearded", "doc")
		pcall(vim.cmd, "helptags " .. doc)
	end,
	config = function()
		require("bearded").setup({
			flavor = "aquarelle-lilac",
		})
		-- Apply immediately to avoid a flash of default colors...
		vim.cmd.colorscheme("bearded")
		-- ...then reassert after LazyVim's setup() applies Omarchy's
		-- colorscheme. VeryLazy fires after all startup configs, so this wins.
		vim.api.nvim_create_autocmd("User", {
			pattern = "VeryLazy",
			callback = function()
				vim.cmd.colorscheme("bearded")
			end,
		})
	end,
}
