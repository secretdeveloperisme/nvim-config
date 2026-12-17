-- 📂lua/🌑maps.lua
--[[ 
 Neovim Quick Select

V       Select entire line
<C-v>   Select block

viw     Select word inside
vaw     Select word around

vi([{     Select inside ()[]{}
va([{     Select including ()[]{}

vi"'    Select inside ""''
va"'    Select including ""''

vip     Select paragraph
vap     Select paragraph including whitespace

diw     Delete word
ciw     Change word
yiw     Copy word

di({"     Delete inside (){}""
ci({"     Change inside (){}""
yi({"     Copy inside (){}""

<C-o>   Jump backward to previous cursor position
<C-i>   Jump forward to newer cursor position

f"      Jump forward tg the next double quotes
F"      Jump backward to the previous double quotes

 Multi-cusors map

Q or <C-LeftMouse>  Place multi cursors
* -> Q -> n -> Q    Select text and jump to next match
* -> zqn or zq*     Place cursor at all occurrences
<Esc>               Clear all cursors
]]
local function map(mode, lhs, rhs, desc, unique)
  local key_options = {silent = true, desc = desc}
  if unique == nil then
    key_options.unique = true
  else
    key_options.unique = unique
  end
  vim.keymap.set(mode, lhs, rhs, key_options)
end

-- Save
map("n", "<leader>w", "<CMD>update<CR>")

-- Quit
map("n", "<leader>q", "<CMD>q<CR>")

-- Exit insert mode
map("i", "jk", "<ESC>")

-- Windows
map("n", "<leader>vp", "<CMD>vsplit<CR>")
map("n", "<leader>p", "<CMD>split<CR>")

-- Buffer
map("n", "<TAB>", "<CMD>bnext<CR>")
map("n", "<S-TAB>", "<CMD>bprevious<CR>")

-- Window Navigation
map("n", "<C-h>", "<C-w>h", "Move cursor to left window",false)
map("n", "<C-l>", "<C-w>l", "Move cursor to right window",false)
map("n", "<C-k>", "<C-w>k", "Move cursor to up window", false)
map("n", "<C-j>", "<C-w>j", "Move cursor to down window", false)

-- Resize Windows
map("n", "<C-Left>", "<C-w><")
map("n", "<C-Right>", "<C-w>>")
map("n", "<C-Up>", "<C-w>+")
map("n", "<C-Down>", "<C-w>-")
-- Change directory to current working file
map("n", "<leader>cd",
function()
    vim.cmd('cd ' .. vim.fn.expand('%:p:h'))
end, "Change directory to current buffer path")
-- Editor
map("n", "<leader>wt", "<CMD>set wrap!<CR>", "Toggle wrap")
map("n", "<leader>ih", "<CMD>InlayHintsToggle<CR>", "Toggle inlay hints")
map("x", "d", '"_d', "copying to clipboard")
map("i", "<C-a>", "<C-o>I", "move to beginning of line")
map("i", "<C-e>", "<C-o>A", "move to end of line")
map('i', '<C-j>', '<C-o>j', "Move down one line in insert mode")
map('i', '<C-k>', '<C-o>k', "Move up one line in insert mode")

map('i', '<C-h>', '<C-o>h', "Move cursor to previous character in insert mode")
map('i', '<C-l>', '<C-o>l', "Move cursor to next character in insert mode")

-- Clear
map("n", "<Esc>", function ()
  -- Clear search result 
  vim.cmd('nohlsearch')
  -- Clear all cursors
  local ns = vim.api.nvim_create_namespace('nvim.multicursor')
  vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
end)
