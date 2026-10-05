-- Plugin management with Neovim's built-in vim.pack (Neovim 0.12+).
--
-- Update plugins:  :lua vim.pack.update()   (review the buffer, then :write to confirm)
-- Inspect plugins: :lua vim.print(vim.pack.get())
-- Remove a plugin: delete it from the list below, then
--                  :lua vim.pack.del({ "plugin-name" })

local function gh(repo)
    return "https://github.com/" .. repo
end

-- Build steps. This autocmd MUST be defined before vim.pack.add() so it
-- also fires for plugins that are installed during the first startup.
vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if kind ~= "install" and kind ~= "update" then
            return
        end

        -- Build commands need the plugin to be loaded first
        if not ev.data.active then
            vim.cmd.packadd(name)
        end

        if name == "nvim-treesitter" then
            vim.cmd("TSUpdate")
        elseif name == "mason.nvim" then
            vim.cmd("MasonUpdate")
        end
    end,
})

vim.pack.add({
    -- Telescope
    gh("nvim-lua/plenary.nvim"),
    gh("nvim-telescope/telescope.nvim"), -- pin with: { src = ..., version = "0.1.8" }

    -- Treesitter
    { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
    gh("nvim-treesitter/nvim-treesitter-context"),
    -- gh("nvim-treesitter/playground"),

    -- Convenience
    gh("mbbill/undotree"),
    gh("terrortylor/nvim-comment"),
    gh("declancm/maximize.nvim"),
    gh("windwp/nvim-autopairs"),
    -- gh("github/copilot.vim"),
    -- gh("zbirenbaum/copilot.lua"),

    -- Theme(s)
    gh("wittyjudge/gruvbox-material.nvim"),

    -- Statusline
    gh("nvim-tree/nvim-web-devicons"), -- formerly kyazdani42/nvim-web-devicons
    gh("nvim-lualine/lualine.nvim"),

    -- LSP (Language Server Protocols)
    gh("neovim/nvim-lspconfig"), -- Needed for default config
    --gh("mason-org/mason.nvim"), -- formerly williamboman/mason.nvim
    --gh("mason-org/mason-lspconfig.nvim"), -- formerly williamboman/mason-lspconfig.nvim

    -- Formatting & Linting
    gh("stevearc/conform.nvim"), -- Formatting
    -- Linting with: gh("mfussenegger/nvim-lint"),

    -- Autocompletion
    gh("hrsh7th/nvim-cmp"),
    gh("hrsh7th/cmp-buffer"),
    gh("hrsh7th/cmp-path"),
    gh("saadparwaiz1/cmp_luasnip"),
    gh("hrsh7th/cmp-nvim-lsp"),
    gh("hrsh7th/cmp-nvim-lua"),
    -- gh("zbirenbaum/copilot-cmp"),

    -- Snippets
    gh("L3MON4D3/LuaSnip"),
    gh("rafamadriz/friendly-snippets"),

    -- Specific LSP configs
    -- gh("simrat39/rust-tools.nvim"),
    gh("mrcjkb/rustaceanvim"),

    -- lsp-zero (after its dependencies)
    gh("VonHeikemen/lsp-zero.nvim"),

    -- LaTeX tools
    gh("lervag/vimtex"),

    -- Jupyter Notebook
    -- gh("dccsillag/magma-nvim"),  -- needs :UpdateRemotePlugins after install
    -- gh("luk400/vim-jukit"),
})
