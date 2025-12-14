return {
	-- Package manager
	{
		"williamboman/mason.nvim",
		config = true,
	},
	-- Syntax
	{
		"nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ':TSUpdate',
		init = function()
			vim.opt.foldmethod = "expr"
			vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
			vim.opt.foldenable = false
		end,
		opts = {
			-- A list of parser names, or "all" (the five listed parsers should always be installed)
			ensure_installed = { "lua", "vim", "vimdoc", "javascript", "typescript", "json" },
			-- Install parsers synchronously (only applied to `ensure_installed`)
			sync_install = false,
			-- Automatically install missing parsers when entering buffer
			-- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
			auto_install = true,
			-- List of parsers to ignore installing (or "all")
			ignore_install = {},

			---- If you need to change the installation directory of the parsers (see -> Advanced Setup)
			-- parser_install_dir = "/some/path/to/store/parsers", -- Remember to run vim.opt.runtimepath:append("/some/path/to/store/parsers")!
			highlight = {
				enable = true,
				-- NOTE: these are the names of the parsers and not the filetype. (for example if you want to
				-- disable highlighting for the `tex` filetype, you need to include `latex` in this list as this is
				-- the name of the parser)
				-- list of language that will be disabled
				disable = {},
				-- Or use a function for more flexibility, e.g. to disable slow treesitter highlight for large files
				-- disable = function(lang, buf)
				--     local max_filesize = 100 * 1024 -- 100 KB
				--     local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
				--     if ok and stats and stats.size > max_filesize then
				--         return true
				--     end
				-- end,
				-- Setting this to true will run `:h syntax` and tree-sitter at the same time.
				-- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
				-- Using this option may slow down your editor, and you may see some duplicate highlights.
				-- Instead of true it can also be a list of languages
				additional_vim_regex_highlighting = false,
			},
		},
	},
	-- IDE
	{
		"moll/vim-bbye",
		init = function()
			vim.keymap.set("n", "<leader>q", ":Bdelete<CR>", { noremap = true })
		end,
	},
	{
		"tpope/vim-commentary",
	},
	{
		"mg979/vim-visual-multi",
	},
	{
		"raimondi/delimitmate",
	},
	{
		"tpope/vim-surround",
	},
	{
		"easymotion/vim-easymotion",
		init = function()
			vim.keymap.set("", "<leader>", "<Plug>(easymotion-prefix)")
		end,
	},
	{
		"tpope/vim-fugitive",
		cond = not vim.g.vscode,
		init = function()
			vim.api.nvim_create_user_command("G", "10 split|0Git", {})
		end,
	},
	{
		"airblade/vim-gitgutter",
		cond = not vim.g.vscode,
		init = function()
			vim.g.gitgutter_preview_win_floating = 0
		end,
	},
	{
		"sbdchd/neoformat",
		init = function()
			vim.g.neoformat_try_node_exe = 1
			vim.g.neoformat_enabled_typescript = { "prettierd", "prettier" }
			vim.keymap.set("n", "<leader>p", ":Neoformat<CR>", { noremap = true })
		end,
	},
	{
		"iamcco/markdown-preview.nvim",
		cond = not vim.g.vscode,
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		ft = { "markdown" },
		build = "cd app && npm install",
		init = function()
			vim.g.mkdp_filetypes = { "markdown" }
			vim.g.mkdp_auto_start = 0
		end,
	},
	{
		"bkad/camelcasemotion",
		init = function()
			vim.keymap.set("n", "<S-e>", "<Plug>CamelCaseMotion_e", { noremap = true, silent = true })
			vim.keymap.set("n", "<S-b>", "<Plug>CamelCaseMotion_b", { noremap = true, silent = true })
			vim.keymap.set("n", "<S-w>", "<Plug>CamelCaseMotion_w", { noremap = true, silent = true })
		end,
	},
	{
		"nvim-telescope/telescope.nvim",
		branch = "0.1.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"fannheyward/telescope-coc.nvim",
		},
		init = function()
			local file_ignore_patterns = {
				"yarn%.lock",
				"package%-lock%.json",
				"pnpm%-lock%.yaml",
			}
			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<leader>ff", builtin.find_files, { noremap = true })
			vim.keymap.set("n", "<leader>fr", ":Telescope coc references<CR>", { noremap = true })
			vim.keymap.set("n", "<leader>fd", ":Telescope coc definitions<CR>", { noremap = true })
			vim.keymap.set("n", "<leader>fi", ":Telescope coc implementations<CR>", { noremap = true })
			vim.keymap.set("n", "<leader>fg", function()
				builtin.live_grep({ file_ignore_patterns = file_ignore_patterns })
			end, { noremap = true })
			vim.keymap.set("n", "<leader>fb", builtin.buffers, { noremap = true })
			vim.keymap.set("n", "<leader>ft", builtin.treesitter, { noremap = true })
		end,
		config = function()
			require("telescope").setup({
				defaults = {
					-- Default configuration for telescope goes here:
					-- config_key = value,
					mappings = {
						i = {
							["<C-N>"] = false,
							["<C-P>"] = false,
							["<C-J>"] = "move_selection_next",
							["<C-K>"] = "move_selection_previous",
						},
					},
				},
				pickers = {},
				extensions = {
					coc = {
						prefer_locations = true, -- always use Telescope locations to preview definitions/declarations/implementations etc
						push_cursor_on_edit = true, -- save the cursor position to jump back in the future
						timeout = 3000, -- timeout for coc commands
					},
				},
			})
			require("telescope").load_extension("coc")
		end,
	},
	{
		"mattn/emmet-vim",
	},
	-- AI
	{
		"github/copilot.vim",
		enabled = false,
		cond = not vim.g.vscode,
		init = function()
			-- vim.g.copilot_proxy = 'http://trietda:U8kQzby6P@10.205.10.77:8080'
			-- vim.g.copilot_proxy_strict_ssl = false
		end,
	},
	{
		"Exafunction/codeium.vim",
		enabled = false,
		cond = not vim.g.vscode,
		event = "BufEnter",
		init = function()
			vim.g.codeium_disable_bindings = 1

			vim.keymap.set("i", "<M-Enter>", function()
				return vim.fn["codeium#Accept"]()
			end, { expr = true, silent = true })
			vim.keymap.set("i", "<C-]>", function()
				return vim.fn["codeium#Clear"]()
			end, { expr = true, silent = true })
			vim.keymap.set("i", "<M-]>", function()
				return vim.fn["codeium#CycleCompletions"](1)
			end, { expr = true, silent = true })
			vim.keymap.set("i", "<M-[>", function()
				return vim.fn["codeium#CycleCompletions"](-1)
			end, { expr = true, silent = true })
			vim.keymap.set("i", "<M-Bslash>", function()
				return vim.fn["codeium#Complete"]()
			end, { expr = true, silent = true })
			vim.keymap.set("i", "<M-l>", function()
				return vim.fn["codeium#AcceptNextWord"]()
			end, { expr = true, silent = true })
			vim.keymap.set("i", "<M-j>", function()
				return vim.fn["codeium#AcceptNextLine"]()
			end, { expr = true, silent = true })
		end,
	},
	{
		"huggingface/llm.nvim",
		enabled = false,
		cond = not vim.g.vscode,
		opts = {
			model = "hf.co/bartowski/Qwen2.5-Coder-1.5B-Instruct-GGUF:Q6_K_L",
			backend = "ollama",
			url = "http://localhost:11434",
			request_body = {
				raw = true,
			},
			fim = {
				enabled = true,
				prefix = "<|fim_prefix|>",
				middle = "<|fim_middle|>",
				suffix = "<|fim_suffix|>",
			},
			accept_keymap = "<M-Enter>",
			dismiss_keymap = "<M-Bslash>",
			tls_skip_verify_insecure = false,
			lsp = {
				bin_path = vim.api.nvim_call_function("stdpath", { "data" }) .. "/mason/bin/llm-ls",
			},
		},
	},
	{
		"trietda/codepal.nvim",
		enabled = false,
		dir = "/Users/trietdang/Desktop/personal/repositories/codepal.nvim",
	},
	-- IDE/terminal
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		cond = not vim.g.vscode,
		opts = {
			size = 15,
			open_mapping = [[<c-\>]],
		},
		init = function()
			local term = require("toggleterm")
			local trimspace = true

			vim.keymap.set("v", [[<leader><c-\>]], function()
				term.send_lines_to_terminal("visual_selection", trimspace, { args = vim.v.count })
			end)
		end,
	},
	-- IDE/nvim-tree
	{
		"nvim-tree/nvim-tree.lua",
		version = "*",
		cond = not vim.g.vscode,
		lazy = false,
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		init = function()
			local ntapi = require("nvim-tree.api")

			-- Mapping
			vim.keymap.set("n", "<A-1>", function()
				local currentBuf = vim.api.nvim_get_current_buf()
				local currentBufFt = vim.api.nvim_get_option_value("filetype", { buf = currentBuf })

				if currentBufFt == "NvimTree" then
					ntapi.tree.toggle()
				else
					ntapi.tree.open({
						find_file = true,
					})
				end
			end)

			-- Open nvim-tree automatically
			vim.api.nvim_create_autocmd("VimEnter", {
				pattern = { "*" },
				callback = function(data)
					-- buffer is a directory
					local directory = vim.fn.isdirectory(data.file) == 1

					if not directory then
						-- buffer is a real file on the disk
						local real_file = vim.fn.filereadable(data.file) == 1
						-- buffer is a [No Name]
						local no_name = data.file == "" and vim.bo[data.buf].buftype == ""

						if not real_file and not no_name then
							return
						end

						-- open the tree, find the file but don't focus it
						-- ntapi.tree.toggle({ focus = false, find_file = true })
						return
					else
						-- create a new, empty buffer
						vim.cmd.enew()
						-- wipe the directory buffer
						vim.cmd.bw(data.buf)
						-- change to the directory
						vim.cmd.cd(data.file)
						-- open the tree
						ntapi.tree.toggle({ focus = false, find_file = false })
					end
				end,
			})

			-- Close neovim when close all other window except nvim-tree
			local function tab_win_closed(winnr)
				local tabnr = vim.api.nvim_win_get_tabpage(winnr)
				local bufnr = vim.api.nvim_win_get_buf(winnr)
				local buf_info = vim.fn.getbufinfo(bufnr)[1]
				local tab_wins = vim.tbl_filter(function(w)
					return w ~= winnr
				end, vim.api.nvim_tabpage_list_wins(tabnr))
				local tab_bufs = vim.tbl_map(vim.api.nvim_win_get_buf, tab_wins)
				if buf_info.name:match(".*NvimTree_%d*$") then -- close buffer was nvim tree
					-- Close all nvim tree on :q
					if not vim.tbl_isempty(tab_bufs) then -- and was not the last window (not closed automatically by code below)
						ntapi.tree.close()
					end
				else -- else closed buffer was normal buffer
					if #tab_bufs == 1 then -- if there is only 1 buffer left in the tab
						local last_buf_info = vim.fn.getbufinfo(tab_bufs[1])[1]
						if last_buf_info.name:match(".*NvimTree_%d*$") then -- and that buffer is nvim tree
							vim.schedule(function()
								if #vim.api.nvim_list_wins() == 1 then -- if its the last buffer in vim
									vim.cmd("quit") -- then close all of vim
								else -- else there are more tabs open
									vim.api.nvim_win_close(tab_wins[1], true) -- then close only the tab
								end
							end)
						end
					end
				end
			end
			vim.api.nvim_create_autocmd("WinClosed", {
				callback = function()
					local winnr = tonumber(vim.fn.expand("<amatch>"))
					vim.schedule_wrap(tab_win_closed(winnr))
				end,
				nested = true,
			})
		end,
		opts = function()
			local function nvim_tree_on_attach(bufnr)
				local api = require("nvim-tree.api")

				local function opts(desc)
					return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
				end

				-- default mappings
				api.config.mappings.default_on_attach(bufnr)

				-- custom mappings
				local function change_root_to_node(node)
					if node == nil then
						node = api.tree.get_node_under_cursor()
					end

					if node ~= nil and node.type == "directory" then
						vim.api.nvim_set_current_dir(node.absolute_path)
					end
					api.tree.change_root_to_node(node)
				end

				local function change_root_to_parent(node)
					local abs_path
					if node == nil then
						abs_path = api.tree.get_nodes().absolute_path
					else
						abs_path = node.absolute_path
					end

					local parent_path = vim.fs.dirname(abs_path)
					vim.api.nvim_set_current_dir(parent_path)
					api.tree.change_root(parent_path)
				end

				vim.keymap.set("n", "<C-]>", change_root_to_node, opts("CD"))
				vim.keymap.set("n", "<2-RightMouse>", change_root_to_node, opts("CD"))
				vim.keymap.set("n", "-", change_root_to_parent, opts("Up"))
			end

			return {
				hijack_directories = {
					enable = false,
					auto_open = false,
				},
				on_attach = nvim_tree_on_attach,
			}
		end,
	},
	{
		"nvim-tree/nvim-web-devicons",
		cond = not vim.g.vscode,
	},
	-- LSP
	-- LSP/lint
	{
		"dense-analysis/ale",
		cond = not vim.g.vscode,
		init = function()
			vim.g["airline#extensions#ale#enabled"] = 1
			vim.g.ale_echo_msg_format = "[%severity%] %s"
			vim.g.ale_disable_lsp = 1
			vim.g.ale_fix_on_save = 0

			vim.keymap.set("n", "[d", "<Plug>(ale_previous_wrap)")
			vim.keymap.set("n", "]d", "<Plug>(ale_next_wrap)")
		end,
	},
	-- LSP/coc.nvim
	{
		"neoclide/coc.nvim",
		cond = not vim.g.vscode,
		build = "npm ci",
		init = function()
			-- Some servers have issues with backup files, see #649
			vim.opt.backup = false
			vim.opt.writebackup = false

			-- Having longer updatetime (default is 4000 ms = 4s) leads to noticeable
			-- delays and poor user experience
			vim.opt.updatetime = 300

			-- Always show the signcolumn, otherwise it would shift the text each time
			-- diagnostics appeared/became resolved
			vim.opt.signcolumn = "yes"

			local keyset = vim.keymap.set
			-- Autocomplete
			function _G.check_back_space()
				local col = vim.fn.col(".") - 1
				return col == 0 or vim.fn.getline("."):sub(col, col):match("%s") ~= nil
			end

			-- Use Tab for trigger completion with characters ahead and navigate
			-- NOTE: There's always a completion item selected by default, you may want to enable
			-- no select by setting `"suggest.noselect": true` in your configuration file
			-- NOTE: Use command ':verbose imap <tab>' to make sure Tab is not mapped by
			-- other plugins before putting this into your config
			local opts = { silent = true, noremap = true, expr = true, replace_keycodes = false }
			keyset(
				"i",
				"<TAB>",
				'coc#pum#visible() ? coc#pum#next(1) : v:lua.check_back_space() ? "<TAB>" : coc#refresh()',
				opts
			)
			keyset("i", "<S-TAB>", [[coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"]], opts)

			-- Make <CR> to accept selected completion item or notify coc.nvim to format
			-- <C-g>u breaks current undo, please make your own choice
			keyset(
				"i",
				"<cr>",
				[[coc#pum#visible() ? coc#pum#confirm() : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"]],
				opts
			)

			-- Use <c-j> to trigger snippets
			keyset("i", "<c-j>", "<Plug>(coc-snippets-expand-jump)")
			-- Use <c-a> to trigger completion
			keyset("i", "<c-a>", "coc#refresh()", { silent = true, expr = true })

			-- Use `[g` and `]g` to navigate diagnostics
			-- Use `:CocDiagnostics` to get all diagnostics of current buffer in location list
			keyset("n", "[g", "<Plug>(coc-diagnostic-prev)", { silent = true })
			keyset("n", "]g", "<Plug>(coc-diagnostic-next)", { silent = true })

			-- GoTo code navigation
			keyset("n", "gd", "<Plug>(coc-definition)", { silent = true })
			keyset("n", "gy", "<Plug>(coc-type-definition)", { silent = true })
			keyset("n", "gi", "<Plug>(coc-implementation)", { silent = true })
			keyset("n", "gr", "<Plug>(coc-references)", { silent = true })

			-- Use K to show documentation in preview window
			function _G.show_docs()
				local cw = vim.fn.expand("<cword>")
				if vim.fn.index({ "vim", "help" }, vim.bo.filetype) >= 0 then
					vim.api.nvim_command("h " .. cw)
				elseif vim.api.nvim_eval("coc#rpc#ready()") then
					vim.fn.CocActionAsync("doHover")
				else
					vim.api.nvim_command("!" .. vim.o.keywordprg .. " " .. cw)
				end
			end
			keyset("n", "K", "<CMD>lua _G.show_docs()<CR>", { silent = true })

			-- Highlight the symbol and its references on a CursorHold event(cursor is idle)
			vim.api.nvim_create_augroup("CocGroup", {})
			vim.api.nvim_create_autocmd("CursorHold", {
				group = "CocGroup",
				command = "silent call CocActionAsync('highlight')",
				desc = "Highlight symbol under cursor on CursorHold",
			})

			-- Symbol renaming
			keyset("n", "<leader>rn", "<Plug>(coc-rename)", { silent = true })

			-- Formatting selected code
			keyset("x", "<leader>f", "<Plug>(coc-format-selected)", { silent = true })
			keyset("n", "<leader>f", "<Plug>(coc-format-selected)", { silent = true })

			-- Setup formatexpr specified filetype(s)
			vim.api.nvim_create_autocmd("FileType", {
				group = "CocGroup",
				pattern = "typescript,json",
				command = "setl formatexpr=CocAction('formatSelected')",
				desc = "Setup formatexpr specified filetype(s).",
			})

			-- Update signature help on jump placeholder
			vim.api.nvim_create_autocmd("User", {
				group = "CocGroup",
				pattern = "CocJumpPlaceholder",
				command = "call CocActionAsync('showSignatureHelp')",
				desc = "Update signature help on jump placeholder",
			})

			-- Apply codeAction to the selected region
			-- Example: `<leader>aap` for current paragraph
			local opts = { silent = true, nowait = true }
			keyset("x", "<leader>a", "<Plug>(coc-codeaction-selected)", opts)
			keyset("n", "<leader>a", "<Plug>(coc-codeaction-selected)", opts)

			-- Remap keys for apply code actions at the cursor position.
			keyset("n", "<leader>ac", "<Plug>(coc-codeaction-cursor)", opts)
			-- Remap keys for apply source code actions for current file.
			keyset("n", "<leader>as", "<Plug>(coc-codeaction-source)", opts)
			-- Apply the most preferred quickfix action on the current line.
			keyset("n", "<leader>qf", "<Plug>(coc-fix-current)", opts)

			-- Remap keys for apply refactor code actions.
			keyset("n", "<leader>re", "<Plug>(coc-codeaction-refactor)", { silent = true })
			keyset("x", "<leader>r", "<Plug>(coc-codeaction-refactor-selected)", { silent = true })
			keyset("n", "<leader>r", "<Plug>(coc-codeaction-refactor-selected)", { silent = true })

			-- Run the Code Lens actions on the current line
			keyset("n", "<leader>cl", "<Plug>(coc-codelens-action)", opts)

			-- Map function and class text objects
			-- NOTE: Requires 'textDocument.documentSymbol' support from the language server
			keyset("x", "if", "<Plug>(coc-funcobj-i)", opts)
			keyset("o", "if", "<Plug>(coc-funcobj-i)", opts)
			keyset("x", "af", "<Plug>(coc-funcobj-a)", opts)
			keyset("o", "af", "<Plug>(coc-funcobj-a)", opts)
			keyset("x", "ic", "<Plug>(coc-classobj-i)", opts)
			keyset("o", "ic", "<Plug>(coc-classobj-i)", opts)
			keyset("x", "ac", "<Plug>(coc-classobj-a)", opts)
			keyset("o", "ac", "<Plug>(coc-classobj-a)", opts)

			-- Remap <C-f> and <C-b> to scroll float windows/popups
			---@diagnostic disable-next-line: redefined-local
			local opts = { silent = true, nowait = true, expr = true }
			keyset("n", "<C-f>", 'coc#float#has_scroll() ? coc#float#scroll(1) : "<C-f>"', opts)
			keyset("n", "<C-b>", 'coc#float#has_scroll() ? coc#float#scroll(0) : "<C-b>"', opts)
			keyset("i", "<C-f>", 'coc#float#has_scroll() ? "<c-r>=coc#float#scroll(1)<cr>" : "<Right>"', opts)
			keyset("i", "<C-b>", 'coc#float#has_scroll() ? "<c-r>=coc#float#scroll(0)<cr>" : "<Left>"', opts)
			keyset("v", "<C-f>", 'coc#float#has_scroll() ? coc#float#scroll(1) : "<C-f>"', opts)
			keyset("v", "<C-b>", 'coc#float#has_scroll() ? coc#float#scroll(0) : "<C-b>"', opts)

			-- Use CTRL-S for selections ranges
			-- Requires 'textDocument/selectionRange' support of language server
			keyset("n", "<C-s>", "<Plug>(coc-range-select)", { silent = true })
			keyset("x", "<C-s>", "<Plug>(coc-range-select)", { silent = true })

			-- Add `:Format` command to format current buffer
			vim.api.nvim_create_user_command("Format", "call CocAction('format')", {})

			-- " Add `:Fold` command to fold current buffer
			vim.api.nvim_create_user_command("Fold", "call CocAction('fold', <f-args>)", { nargs = "?" })

			-- Add `:OR` command for organize imports of the current buffer
			vim.api.nvim_create_user_command(
				"OR",
				"call CocActionAsync('runCommand', 'editor.action.organizeImport')",
				{}
			)

			-- Add (Neo)Vim's native statusline support
			-- NOTE: Please see `:h coc-status` for integrations with external plugins that
			-- provide custom statusline: lightline.vim, vim-airline
			-- vim.opt.statusline:prepend("%{coc#status()}%{get(b:,'coc_current_function','')}")

			-- Mappings for CoCList
			-- code actions and coc stuff
			---@diagnostic disable-next-line: redefined-local
			-- local opts = {silent = true, nowait = true}
			-- Show all diagnostics
			-- keyset("n", "<space>a", ":<C-u>CocList diagnostics<cr>", opts)
			-- Manage extensions
			-- keyset("n", "<space>e", ":<C-u>CocList extensions<cr>", opts)
			-- Show commands
			-- keyset("n", "<space>c", ":<C-u>CocList commands<cr>", opts)
			-- Find symbol of current document
			-- keyset("n", "<space>o", ":<C-u>CocList outline<cr>", opts)
			-- Search workspace symbols
			-- keyset("n", "<space>s", ":<C-u>CocList -I symbols<cr>", opts)
			-- Do default action for next item
			-- keyset("n", "<space>j", ":<C-u>CocNext<cr>", opts)
			-- Do default action for previous item
			-- keyset("n", "<space>k", ":<C-u>CocPrev<cr>", opts)
			-- Resume latest coc list
			-- keyset("n", "<space>p", ":<C-u>CocListResume<cr>", opts)
		end,
	},
	-- LSP/nvim-dap
	{
		"rcarriga/nvim-dap-ui",
		cond = not vim.g.vscode,
		dependencies = {
			"nvim-neotest/nvim-nio",
		},
	},
	{
		"mfussenegger/nvim-dap",
		cond = not vim.g.vscode,
		dependencies = {
			"rcarriga/nvim-dap-ui",
		},
		init = function()
			-- Icon
			vim.fn.sign_define("DapBreakpoint", { text = "🛑", texthl = "", linehl = "", numhl = "" })
			-- Mappings
			vim.keymap.set("n", "<F5>", function()
				require("dap").continue()
			end, { desc = "Start/Continue Debugging" })
			vim.keymap.set("n", "<F10>", function()
				require("dap").step_over()
			end, { desc = "Step Over" })
			vim.keymap.set("n", "<F11>", function()
				require("dap").step_into()
			end, { desc = "Step Into" })
			vim.keymap.set("n", "<F12>", function()
				require("dap").step_out()
			end, { desc = "Step Out" })
			vim.keymap.set("n", "<leader>b", function()
				require("dap").toggle_breakpoint()
			end, { desc = "Toggle Breakpoint" })
			vim.keymap.set("n", "<leader>B", function()
				require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
			end, { desc = "Set Conditional Breakpoint" })
			vim.keymap.set("n", "<leader>dq", function()
				require("dap").terminate()
			end, { desc = "Stop Debugging" })
		end,
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")
			-- Basic DAP UI setup
			dapui.setup()
			-- Automatically open and close DAP UI
			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end
		end,
	},
	{
		"leoluz/nvim-dap-go",
		cond = not vim.g.vscode,
		ft = "go",
		dependencies = {
			"mfussenegger/nvim-dap",
		},
		init = function()
			vim.keymap.set("n", "<leader>dt", ":lua require('dap-go').debug_test()<CR>", { noremap = true })
		end,
		main = "dap-go",
		opts = true,
	},
	-- Display
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		cond = not vim.g.vscode,
		dependencies = {
			"HiPhish/rainbow-delimiters.nvim",
		},
		---@module "ibl"
		---@type ibl.config
		opts = function()
			local highlight = {
				"RainbowDelimiterRed",
				"RainbowDelimiterYellow",
				"RainbowDelimiterBlue",
				"RainbowDelimiterOrange",
				"RainbowDelimiterGreen",
				"RainbowDelimiterViolet",
				"RainbowDelimiterCyan",
			}
			local hooks = require("ibl.hooks")
			-- create the highlight groups in the highlight setup hook, so they are reset
			-- every time the colorscheme changes
			hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
				vim.api.nvim_set_hl(0, "RainbowDelimiterRed", { fg = "#E06C75" })
				vim.api.nvim_set_hl(0, "RainbowDelimiterYellow", { fg = "#E5C07B" })
				vim.api.nvim_set_hl(0, "RainbowDelimiterBlue", { fg = "#61AFEF" })
				vim.api.nvim_set_hl(0, "RainbowDelimiterOrange", { fg = "#D19A66" })
				vim.api.nvim_set_hl(0, "RainbowDelimiterGreen", { fg = "#98C379" })
				vim.api.nvim_set_hl(0, "RainbowDelimiterViolet", { fg = "#C678DD" })
				vim.api.nvim_set_hl(0, "RainbowDelimiterCyan", { fg = "#56B6C2" })
			end)
			hooks.register(hooks.type.SCOPE_HIGHLIGHT, hooks.builtin.scope_highlight_from_extmark)

			vim.g.rainbow_delimiters = { highlight = highlight }

			return {
				-- indent = { highlight = highlight },
				scope = { highlight = highlight },
			}
		end,
	},
	{
		"elzr/vim-json",
		cond = not vim.g.vscode,
	},
	{
		"HiPhish/rainbow-delimiters.nvim",
	},
	{
		"vim-airline/vim-airline",
		cond = not vim.g.vscode,
		dependencies = {
			"vim-airline/vim-airline-themes",
		},
		init = function()
			vim.g["airline#extensions#tabline#enabled"] = 1
			vim.g["airline#extensions#tabline#formatter"] = "jsformatter"
			vim.g.airline_powerline_fonts = 1
			vim.g.airline_section_z = ""
			vim.g.airline_section_y = ""
		end,
	},
	{
		cond = not vim.g.vscode,
		"vim-airline/vim-airline-themes",
		init = function()
			vim.g.airline_theme = "solarized"
			vim.g.airline_solarized_bg = "dark"
		end,
	},
	{
		"craftzdog/solarized-osaka.nvim",
		cond = not vim.g.vscode,
		lazy = false,
		priority = 1000,
		opts = {},
		init = function()
			vim.cmd([[colorscheme solarized-osaka]])
		end,
	},
}
