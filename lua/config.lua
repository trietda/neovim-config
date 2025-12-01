vim.g.mapleader = " "

-- Editor/UI
--vim.opt.equalalways = false -- nvim-coc preview buffer
vim.opt.showmode = true
vim.opt.shortmess = "ltToOCF" .. "c"
vim.opt.backspace = "indent,eol,start"
vim.opt.colorcolumn = { 80, 100 }
vim.opt.relativenumber = true
vim.opt.number = true

-- Editor/Window
vim.opt.hidden = true
--vim.opt.cmdheight = 2

-- Editor/behavior
vim.opt.showcmd = true
vim.opt.showmatch = true
vim.opt.incsearch = true
vim.opt.hlsearch = true
vim.opt.wrap = false
vim.opt.mouse = a

-- Editor/input
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2

-- Fold
function IsEmpty(value)
	return value:find("[%w]") == nil
end
function ParseEndLine(lineNumber)
	local value = vim.fn.getline(lineNumber)
	return vim.trim(value)
end
function RemoveComment(value)
	value = vim.fn.substitute(value, "\\/{0,1}\\*+\\/*", "", "g")
	return value
end
function ParseCommentLine(lineNumber)
	local line = vim.fn.getline(lineNumber)
	line = RemoveComment(line)
	local contentLine = vim.fn.getline(lineNumber + 1)
	contentLine = RemoveComment(contentLine)
	contentLine = vim.trim(contentLine)
	local result = table.concat({ line, contentLine }, " ")
	return result
end
function CustomFoldText()
	local nblines = vim.v.foldend - vim.v.foldstart + 1
	local w = vim.fn.winwidth(0) - vim.o.foldcolumn - (vim.o.number and 6 or 0)
	local line = vim.fn.getline(vim.v.foldstart)

	if IsEmpty(line) then
		line = ParseCommentLine(vim.v.foldstart)
	else
		local endLine = ParseEndLine(vim.v.foldend)
		line = table.concat({ line, "...", endLine }, "")
	end

	local tabReplacement = string.rep(" ", vim.o.tabstop)
	line = vim.fn.substitute(line, "\\t", tabReplacement, "g")
	local repeatTime = w - vim.fn.strwidth(table.concat({ nblines, line }, ""))
	local expansionString = string.rep(".", repeatTime)
	return table.concat({ line, expansionString, nblines }, "")
end
vim.opt.foldtext = "v:lua.CustomFoldText()"
