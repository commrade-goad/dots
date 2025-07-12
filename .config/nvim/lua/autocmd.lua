-- : RESTORE CURSOR POSITION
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

-- : MAKE TRAILING WHITESPACE RED (USING TrailingWhitespace group)
-- vim.api.nvim_create_autocmd({ "BufWinEnter", "InsertLeave" }, {
--     pattern = "*",
--     callback = function()
--         vim.fn.clearmatches()
--         vim.fn.matchadd('TrailingWhitespace', [[\v\s+$|^\s+$]])
--     end
-- })

-- : .h FILES, SETS THE FILETYPE TO "CPP" IF .CPP FILES ARE FOUND, OTHERWISE SETS IT TO "C"
-- vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
--     pattern = "*.h",
--     callback = function()
--         local dir = vim.fn.expand("%:p:h")
--         local has_cpp = vim.fn.glob(dir .. "/*.cpp") ~= ""
--
--         if has_cpp then
--             vim.bo.filetype = "cpp"
--         else
--             vim.bo.filetype = "c"
--         end
--     end
-- })

-- : CHANGING COLORSCHEME WILL APPLY THIS RULE AUTOMATICALLY
-- vim.api.nvim_create_autocmd({"ColorScheme", "VimEnter"}, {
--     pattern = "*",
--     callback = function()
--         vim.api.nvim_set_hl(0, "TrailingWhitespace", { bg = "#C4B0B0" })
--
--         vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
--         vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none"})
--         vim.api.nvim_set_hl(0, "VertSplit", { bg = "none" })
--     end
-- })
