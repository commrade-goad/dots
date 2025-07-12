return {
    {"ellisonleao/gruvbox.nvim"},

    {"nvim-telescope/telescope.nvim",
        name = "telescope",
    },

    -- undotree kinda nice if i use it
    {'tpope/vim-fugitive', event = "VeryLazy"},
    {'dhruvasagar/vim-table-mode', event = "InsertEnter"},

    {'neovim/nvim-lspconfig'},

    {'hrsh7th/nvim-cmp', event = "InsertEnter"},
    {'hrsh7th/cmp-buffer', event = "InsertEnter"},
    {'saadparwaiz1/cmp_luasnip', event = "InsertEnter"},
    {'hrsh7th/cmp-nvim-lsp', event = "InsertEnter"},
    {'FelipeLema/cmp-async-path', event= "InsertEnter"},

    {'L3MON4D3/LuaSnip',
        event = "InsertEnter",
        config = function ()
            require("plugconf.luasnip")
        end
    },
}
