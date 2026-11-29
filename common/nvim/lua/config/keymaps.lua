local opts = { noremap = true, silent = true }

-- normal mode
vim.keymap.set("n", "gh", "^", opts)
vim.keymap.set("n", "gl", "$", opts)
for _, key in ipairs({ "gf", "gF" }) do
  vim.keymap.set("n", key, function()
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local command = key
    for start, label, destination in vim.api.nvim_get_current_line():gmatch("()(%b[])(%b())") do
      if col >= start - 1 and col < start + #label + #destination - 1 then
        vim.api.nvim_win_set_cursor(0, { row, start + #label })
        command = "gF"
        break
      end
    end
    vim.api.nvim_feedkeys(vim.v.count1 .. command, "n", false)
  end, { desc = "Open file or Markdown link (" .. key .. ")" })
end
vim.keymap.set("n", "<Leader>j", function()
  local path = vim.trim(vim.fn.system({ "journal", "--prepare" }))
  if vim.v.shell_error ~= 0 or path == "" then
    error(path ~= "" and path or "journal --prepare failed")
  end
  vim.cmd("botright split " .. vim.fn.fnameescape(path))
  vim.cmd("silent! edit!")
  vim.cmd("resize " .. math.max(8, math.floor(vim.o.lines * 0.3)))
  vim.cmd("normal! G")
  vim.bo.bufhidden = "wipe"
  vim.api.nvim_create_autocmd("BufUnload", {
    buffer = 0,
    once = true,
    callback = function() vim.fn.system({ "journal", "--strip-only", path }) end,
  })
end, { desc = "Journal" })
vim.keymap.set("n", "<Leader>o", ':!open "%:p"<CR>', opts)
vim.keymap.set("n", "<Plug>(esc)<ESC>", "i<ESC>", opts) -- back to terminal mode
vim.keymap.set("n", "<Leader>yp", function() vim.fn.setreg("+", vim.fn.expand("%:p")) end, { desc = "Copy file path" })
vim.keymap.set("n", "<Leader>p", '"+p', opts)
vim.keymap.set("n", "<Leader>y", '"+y', opts)
vim.keymap.set("n", "<C-d>", "10<C-d>zz", { desc = "Scroll down and center" })
vim.keymap.set("n", "<C-u>", "10<C-u>zz", { desc = "Scroll up and center" })

-- insert mode
vim.keymap.set("i", "jk", "<ESC>", opts)
-- record undo breakpoints
vim.keymap.set("i", "<Leader>", "<Leader><C-g>u", opts)
vim.keymap.set("i", ",", ",<C-g>u", opts)
vim.keymap.set("i", ".", ".<C-g>u", opts)
vim.keymap.set("i", "、", "、<C-g>u", opts)
vim.keymap.set("i", "。", "。<C-g>u", opts)

-- visual mode
vim.keymap.set("v", "gh", "^", opts)
vim.keymap.set("v", "gl", "$", opts)
vim.keymap.set("v", "<Leader>p", '"+p', opts)
vim.keymap.set("v", "<Leader>y", '"+y', opts)

-- terminal mode
vim.keymap.set("t", "<ESC>", "<C-\\><C-n><Plug>(esc)", opts)

-- command mode
vim.cmd([[
  " Git
  cabbr g   Git
  cabbr G   Git
  cabbr ga  Git add --all --verbose
  cabbr gc  Git commit --verbose
  cabbr gd  Git diff
  cabbr gD  Git restore
  cabbr gDS Git restore --staged
  cabbr gf  Git fetch
  cabbr gl  Git log --oneline
  cabbr gm  Git merge
  cabbr gp  Git pull
  cabbr gpr Git pull --rebase
  cabbr gP  Git push
  cabbr gP! Git push --force-with-lease --force-if-includes
  cabbr gr  Git rebase
  cabbr gs  Git switch
  cabbr gt  Git stash
  cabbr gw  Git worktree

  " Terminal
  cabb ht split <bar> resize 10 <bar> terminal
  cabb vt vsplit <bar> terminal
  cabb tt tab terminal
]])
