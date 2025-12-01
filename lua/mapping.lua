-- Buffer
if not vim.g.vscode then
	vim.keymap.set("n", "<C-J>", "", {
		callback = function()
			if vim.bo.buftype == "terminal" then
				return
			end

			vim.cmd.bnext({})
		end,
	})
	vim.keymap.set("n", "<C-K>", "", {
		callback = function()
			if vim.bo.buftype == "terminal" then
				return
			end

			vim.cmd.bprev({})
		end,
	})
end

-- Terminal
-- Exit terminal with ESC
vim.keymap.set("t", "<esc>", "<C-\\><C-n>")

-- VSCode
if vim.g.vscode then
	local vscode = require("vscode-neovim")

  -- Tab map
	vim.keymap.set("n", "<C-J>", "<Cmd>Tabnext<CR>")
	vim.keymap.set("n", "<C-K>", "<Cmd>Tabprevious<CR>")
	-- Folding map
	vim.api.nvim_set_keymap(
		"n",
		"zM",
		'<Cmd>call VSCodeNotify("editor.foldAll")<CR>',
		{ noremap = true, silent = true }
	)
	vim.api.nvim_set_keymap(
		"n",
		"zR",
		'<Cmd>call VSCodeNotify("editor.unfoldAll")<CR>',
		{ noremap = true, silent = true }
	)
	vim.api.nvim_set_keymap("n", "zc", '<Cmd>call VSCodeNotify("editor.fold")<CR>', { noremap = true, silent = true })
	vim.api.nvim_set_keymap(
		"n",
		"zC",
		'<Cmd>call VSCodeNotify("editor.foldRecursively")<CR>',
		{ noremap = true, silent = true }
	)
	vim.api.nvim_set_keymap("n", "zo", '<Cmd>call VSCodeNotify("editor.unfold")<CR>', { noremap = true, silent = true })
	vim.api.nvim_set_keymap(
		"n",
		"zO",
		'<Cmd>call VSCodeNotify("editor.unfoldRecursively")<CR>',
		{ noremap = true, silent = true }
	)
	vim.api.nvim_set_keymap(
		"n",
		"za",
		'<Cmd>call VSCodeNotify("editor.toggleFold")<CR>',
		{ noremap = true, silent = true }
	)

	-- Moving map
	local function mapMove(key, direction)
		vim.keymap.set("n", key, function()
			local count = vim.v.count
			local v = 1
			local style = "wrappedLine"
			if count > 0 then
				v = count
				style = "line"
			end
			vscode.action("cursorMove", {
				args = {
					to = direction,
					by = style,
					value = v,
				},
			})
		end, options)
	end

	mapMove("k", "up")
	mapMove("j", "down")
end
