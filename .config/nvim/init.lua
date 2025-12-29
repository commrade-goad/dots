vim.g.mapleader = " "
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)
require("lazy").setup({
    { "neovim/nvim-lspconfig" },
    { "tpope/vim-fugitive" },
    { "dhruvasagar/vim-table-mode" },
    { "stevearc/oil.nvim" },
    { "blazkowolf/gruber-darker.nvim" },
})

vim.g.background = 'dark'
vim.g.netrw_liststyle = 0
vim.g.netrw_banner = 0
vim.g.netrw_sizestyle= 'h'
vim.g.netrw_localcopydircmd = 'cp -r'
vim.g.netrw_localrmdir = 'rm -r'
vim.g.netrw_keepdir = 1
vim.g.mapleader = " "
vim.g.rust_recommended_style = 0

vim.opt.guicursor = "n-v-c-i-ci-ve-sm:block,r-cr-o:hor20"
vim.o.clipboard = "unnamedplus"
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.swapfile = false
vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.rnu = true
vim.opt.smartcase = true
vim.opt.copyindent = true
vim.opt.signcolumn = 'no'
vim.opt.iskeyword:append('-')
vim.opt.wildignore:append {
  "**/node_modules/**",
  "**/target/**",
  "**/.git/**",
  "**/build/**",
}
vim.opt.path:append('**')
vim.opt.completeopt:append('noselect')
-- vim.opt.winborder = "double"
vim.cmd('filetype plugin on')

require('nvim-cc').default_setup()

vim.api.nvim_create_user_command("Rg", function(opts)
    vim.cmd("silent! grep! " .. opts.args)
    vim.cmd("copen")
end, { nargs = "+" })

vim.lsp.enable({ 'clangd', 'rust_analyzer', 'gopls' })

-- gv -> reselect the before.
vim.keymap.set("n", "<esc>", ":noh<CR>", { desc = "Disable the hlsearch", silent = true })
vim.keymap.set({ "i", "v", "o", "s" }, "<C-g>", "<Esc>",
  { desc = "Emacs-like C-g: quit to normal mode", silent = true })
vim.keymap.set("c", "<C-g>", "<C-c>",
  { desc = "Cancel command-line", silent = true })
vim.keymap.set("n", "<C-j>", ":m .+1<CR>==", { desc = "Move Line Down" })
vim.keymap.set("n", "<C-k>", ":m .-2<CR>==", { desc = "Move Line Up" })
vim.keymap.set("n", "<leader>ff", ":find ", { desc = "Find Files" })
vim.keymap.set("n", "<leader>fs", ":Rg ", { desc = "Find String in Files" })
vim.keymap.set("n", "<leader>lfb", ":lua vim.lsp.buf.format()<CR>", { desc = "Format buffer" })
vim.keymap.set("v", "<leader>y", "\"+y", { desc = "Yank/Copy to System Clipboard" })
vim.keymap.set("v", "<leader>d", "\"+d", { desc = "Cut to System Clipboard" })
vim.keymap.set("v", "<C-j>", ":m '>+1<CR>gv=gv", { desc = "Move Selection Down" })
vim.keymap.set("v", "<C-k>", ":m '<-2<CR>gv=gv", { desc = "Move Selection Up" })
vim.keymap.set("v", "mf", ":normal mf<CR>", { desc = "Mark File (netrw)" })
vim.keymap.set("t", "<leader><Esc>", "<C-\\><C-n>", { desc = "Exit Terminal Mode", silent = true })
vim.keymap.set("i", "jj", "<Esc>", { desc = "Exit to normal mode", silent = true })

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function (ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
        end
        local opts = { buffer = ev.buf }
        vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', opts)
        vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
        vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
        vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
        vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
        vim.keymap.set('n', 'gl', '<cmd>lua vim.diagnostic.open_float()<cr>', opts)
        vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
        vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
        vim.keymap.set('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
        vim.keymap.set('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
    end
})

vim.api.nvim_create_autocmd({ "BufWinEnter", "InsertLeave" }, {
    pattern = "*",
    callback = function()
        local excluded_filetypes = {
            help = true,
            markdown = true,
            gitcommit = true,
            terminal = true,
        }
        if vim.bo.buftype == "" and not excluded_filetypes[vim.bo.filetype] then
            vim.fn.clearmatches()
            vim.fn.matchadd('ErrorMsg', [[\v\s+$|^\s+$]])
        end
    end
})

require("oil").setup({
    view_options = {
        show_hidden = true;
    }
})
vim.cmd.colorscheme("gruber-darker")

-- good bindings:
    -- C-x 0 (C-w q),
    -- C-x 1 (C-w o),
    -- daw(delete whitespace too),
    -- diw(delete the current word only),
    -- C-o(one shot normal mode on insert mode)
    -- ]d and [d
