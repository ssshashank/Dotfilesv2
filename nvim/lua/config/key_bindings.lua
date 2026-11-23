-- Map Command + A to select all in normal mode
vim.api.nvim_set_keymap("n", "<D-a>", "ggVG", { noremap = true, silent = true })

-- Map Command + A to select all in insert mode
vim.api.nvim_set_keymap("i", "<D-a>", "<Esc>ggVG", { noremap = true, silent = true })

-- Map Command + A to select all in visual mode
vim.api.nvim_set_keymap("v", "<c-a>", "ggVG", { noremap = true, silent = true })

-- Helix-style external file pickers, ported from helix/config.toml [keys.normal]:
--   C-f -> spf (chooser-file), C-n -> yazi (chooser-file)
-- Runs the picker in a floating terminal; whatever it writes to the
-- chooser-file gets opened as a buffer once the picker exits.
-- (Note: "{"/"}" already do goto_prev/next_paragraph in Neovim by default,
-- and <esc> already collapses a selection back to Normal mode, so those two
-- helix keymaps need no equivalent here.)
local function helix_pick(build_cmd, desc)
	return function()
		local chooser = vim.fn.tempname()
		Snacks.terminal(build_cmd(chooser), { win = { style = "float" } }):on("TermClose", function()
			vim.schedule(function()
				local ok, lines = pcall(vim.fn.readfile, chooser)
				vim.fn.delete(chooser)
				if ok and lines[1] and lines[1] ~= "" then
					vim.cmd.edit(vim.fn.fnameescape(lines[1]))
				end
			end)
		end, { buf = true })
	end
end

vim.keymap.set("n", "<C-f>", helix_pick(function(chooser)
	return { "spf", "--chooser-file=" .. chooser }
end), { desc = "Pick file (spf)" })

vim.keymap.set("n", "<C-n>", helix_pick(function(chooser)
	return { "yazi", vim.fn.expand("%:p"), "--chooser-file=" .. chooser }
end), { desc = "Pick file (yazi)" })

