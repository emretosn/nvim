return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-cmdline",
        "hrsh7th/nvim-cmp",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "j-hui/fidget.nvim",
    },

    config = function()
        local cmp = require('cmp')
        local cmp_lsp = require("cmp_nvim_lsp")
        local capabilities = vim.tbl_deep_extend(
            "force",
            {},
            vim.lsp.protocol.make_client_capabilities(),
            cmp_lsp.default_capabilities())

        require("fidget").setup({})
        require("mason").setup()

        -- mason-lspconfig v2+ dropped the old `handlers` API and now calls
        -- vim.lsp.enable() for every installed server itself. Per-server
        -- overrides go through vim.lsp.config() instead, which must be
        -- called before mason-lspconfig.setup() below.
        vim.lsp.config('*', { capabilities = capabilities })

        vim.lsp.config('jdtls', {
            -- jdtls (Eclipse JDT LS) requires Java 21+ to run; point it at a
            -- newer JDK regardless of what `java`/JAVA_HOME resolve to in the shell.
            cmd_env = {
                JAVA_HOME = "/opt/homebrew/opt/openjdk@21",
            },
        })

        vim.lsp.config('terraformls', {
            on_attach = function(client)
                client.server_capabilities.semanticTokensProvider = nil
            end,
        })

        vim.lsp.config('lua_ls', {
            settings = {
                Lua = {
                    runtime = { version = "Lua 5.1" },
                    diagnostics = {
                        globals = { "vim", "it", "describe", "before_each", "after_each" },
                    }
                }
            }
        })

        require("mason-lspconfig").setup({
            ensure_installed = {
                "lua_ls",
                "pyright",
                "gopls",
                "jdtls",
                "rust_analyzer",
                "clangd",
                "eslint",
                "texlab",
                "bicep",
                "terraformls",
            },
        })

        local cmp_select = { behavior = cmp.SelectBehavior.Select }

        cmp.setup({
            snippet = {
                expand = function(args)
                    require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ['<C-p>'] = cmp.mapping.select_prev_item(cmp_select),
                ['<C-n>'] = cmp.mapping.select_next_item(cmp_select),
                ['<C-y>'] = cmp.mapping.confirm({ select = true }),
                ["<C-Space>"] = cmp.mapping.complete(),
            }),
            sources = cmp.config.sources({
                { name = 'nvim_lsp' },
                { name = 'luasnip' }, -- For luasnip users.
            }, {
                { name = 'buffer' },
            })
        })

        vim.diagnostic.config({
            -- update_in_insert = true,
            float = {
                focusable = false,
                style = "minimal",
                border = "rounded",
                source = true,
                header = "",
                prefix = "",
                max_width = 100,
                max_height = 20,
            },
        })
    end
}
