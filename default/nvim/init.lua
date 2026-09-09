vim.opt.nu = true
vim.opt.nuw = 5
vim.opt.sw = 4
vim.opt.ts = 4

-- relative numbers --
vim.wo.relativenumber = true

vim.opt.bg = dark
vim.opt.termguicolors = true

vim.opt.expandtab = true

vim.opt.fo:remove{"o"}

vim.opt.clipboard = "unnamedplus"

vim.opt.guicursor = "i-ci-ve:hor25"

vim.cmd("colorscheme torte")

vim.opt.mouse = a

-- auto-closing brackets --
vim.keymap.set('i', '(', '()<Left>', { noremap = true })
vim.keymap.set('i', '{', '{}<Left>', { noremap = true })
vim.keymap.set('i', '[', '[]<Left>', { noremap = true })

-- Remove last search pattern by pressing Enter --
vim.cmd('nnoremap <CR> :noh<CR><CR>')

-- C indentation settings
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp", "h", "hpp" }, -- Applies to C and C++ files
  callback = function()
    vim.opt_local.cindent = true         -- Enable the C indentation engine
    vim.opt_local.shiftwidth = 4         -- Set indent level to 4 spaces
    vim.opt_local.tabstop = 4            -- Make a tab character equal to 4 spaces
    vim.opt_local.softtabstop = 4        -- Make editing (Tab/Backspace) behave like 4 spaces
    vim.opt_local.expandtab = true        -- Use spaces, not actual tab characters

    -- The 'cinoptions' setting is where you get fine-grained control.
    -- This example mirrors a common style. Adjust the numbers to your liking.
    -- :h cinoptions-values for details
    vim.opt_local.cinoptions = ':0,l1,g0,(0,W4,m1'
  end,
})

vim.pack.add{
    { src = 'https://github.com/neovim/nvim-lspconfig' },
}

-- lsp
if not vim.lsp.is_enabled('clangd') then
    vim.lsp.enable('clangd', clangd_opts)
end

vim.diagnostic.enable = true
vim.diagnostic.config({
    virtual_lines = true,
})

-- vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
-- vim.keymap.set("n", "gD", function() vim.lsp.buf.declaration() end, opts)
-- vim.keymap.set("n", "gt", function() vim.lsp.buf.type_definition() end, opts)

-- Function to set C/C++ specific LSP keymaps
local function set_cpp_keymaps()
  local opts = { buffer = 0 } -- buffer 0 means current buffer
  vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
  vim.keymap.set("n", "gD", function() vim.lsp.buf.declaration() end, opts)
  vim.keymap.set("n", "gt", function() vim.lsp.buf.type_definition() end, opts)
end

-- Create autocommand for C/C++ filetypes
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp", "h", "hpp" },
  callback = set_cpp_keymaps,
})

-- Disable bold font across all highlight groups
vim.api.nvim_create_autocmd('ColorScheme', {
  pattern = '*',
  callback = function()
    local groups = vim.fn.getcompletion('', 'highlight')
    for _, group in ipairs(groups) do
      local hi = vim.api.nvim_get_hl(0, { name = group, create = false })
      if hi and hi.bold then
        vim.api.nvim_set_hl(0, group, { bold = false })
      end
    end
  end,
})

-- Configure Netrw to look like a sidebar
vim.g.netrw_banner = 0       -- Hide the top banner help text
vim.g.netrw_liststyle = 3    -- Use tree-style view
vim.g.netrw_winsize = 25     -- Set sidebar width to 25% of the screen

-- Toggle function to simulate a sidebar
local function toggle_netrw()
  local netrw_buf_found = false
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].filetype == "netrw" then
      netrw_buf_found = true
      break
    end
  end

  if netrw_buf_found then
    vim.cmd('Lexplore') -- Closes if already open
  else
    vim.cmd('Lexplore') -- Opens if closed
  end
end

-- Map 'Space + e' to toggle Netrw
vim.g.mapleader = " "
vim.keymap.set('n', '<leader>e', toggle_netrw, { desc = 'Toggle Netrw Sidebar' })

