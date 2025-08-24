vim.g.background = 'dark'
vim.g.netrw_liststyle = 0
vim.g.netrw_banner = 0
vim.g.netrw_sizestyle= 'h'
vim.g.netrw_localcopydircmd = 'cp -r'
vim.g.netrw_localrmdir = 'rm -r'
vim.g.netrw_keepdir = 0
vim.g.mapleader = " "
vim.g.rust_recommended_style = 0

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
vim.opt.path:append('**')
vim.opt.completeopt:append('noselect')
vim.opt.winborder = "double"
vim.cmd('filetype plugin on')

vim.pack.add({
    { src = 'https://github.com/neovim/nvim-lspconfig'      },
    { src = 'https://github.com/tpope/vim-fugitive'         },
    { src = 'https://github.com/dhruvasagar/vim-table-mode' },
    { src = 'https://github.com/stevearc/oil.nvim'          },
})

require('nvim-cc').default_setup()
require('base16').setup()
require('oil').setup({ view_options = { show_hidden = true } })

vim.api.nvim_create_user_command("Rg", function(opts)
    vim.cmd("silent! grep! " .. opts.args)
    vim.cmd("copen")
end, { nargs = "+" })

vim.lsp.enable({ 'clangd', 'rust_analyzer' })

-- gv -> reselect the before.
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

local autocmd_group = vim.api.nvim_create_augroup("CustomDefined", { clear = true })
vim.api.nvim_create_autocmd({ "BufWinEnter", "InsertLeave" }, {
    group = autocmd_group,
    pattern = "*",
    desc = "Highlight with red trailing whitespace.",
    callback = function()
        vim.fn.clearmatches()
        vim.fn.matchadd('NvimInternalError', [[\v\s+$|^\s+$]])
    end
})
vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
    group = autocmd_group,
    pattern = "*.h",
    callback = function()
        local dir = vim.fn.expand("%:p:h")
        local has_cpp = vim.fn.glob(dir .. "/*.cpp") ~= ""

        if has_cpp then
            vim.bo.filetype = "cpp"
        else
            vim.bo.filetype = "c"
        end
    end
})
vim.api.nvim_create_autocmd('BufRead', {
    callback = function(opts)
        vim.api.nvim_create_autocmd('BufWinEnter', {
            once = true,
            buffer = opts.buf,
            callback = function()
                local ft = vim.bo[opts.buf].filetype
                local last_known_line = vim.api.nvim_buf_get_mark(opts.buf, '"')[1]
                if
                    not (ft:match('commit') and ft:match('rebase'))
                    and last_known_line > 1
                    and last_known_line <= vim.api.nvim_buf_line_count(opts.buf)
                then
                    vim.api.nvim_feedkeys([[g`"]], 'nx', false)
                end
            end,
        })
    end,
})


vim.api.nvim_set_hl(0, "statusline",  { bg = "none" })
