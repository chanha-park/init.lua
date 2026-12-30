-- Enable the following language servers
--  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
--
--  Add any additional override configuration in the following tables. They will be passed to
--  the `settings` field of the server config. You must look up that documentation yourself.
--
--  If you want to override the default filetypes that your language server will attach to you can
--  define the property 'filetypes' to the map in question.

return {
    lua_ls = {
        Lua = {
            workspace = { checkThirdParty = false },
            telemetry = { enable = false },
            diagnostics = {
                globals = { 'vim' },
            },
        },
    },

    hls = {
        filetypes = {
            'haskell',
            'lhaskell',
            'cabal',
        },
        settings = {
            haskell = {
                formattingProvider = 'fourmolu',
            },
        },
    },

    neocmake = {},

    clangd = {
        cmd = {
            'systemd-run',
            '--user',
            '--scope',
            '--quiet',
            '-p',
            'MemoryMax=12G',
            '-p',
            'MemorySwapMax=0',
            'clangd',
            '--clang-tidy',
            '--completion-style=detailed',
            '--function-arg-placeholders',
            '--header-insertion=never',
            '--enable-config',
            '--malloc-trim',
        },

        root_markers = {
            'compile_commands.json',
        },
    },

    -- pyre = {},
    pyright = {},

    bashls = {},

    rust_analyzer = {
        diagnostic = {
            enabled = true,
        },
    },

    tblgen_lsp_server = {
        cmd = {
            os.getenv('TBLGEN_LSP') or 'tblgen-lsp-server',
            '--tablegen-compilation-database=tablegen_compile_commands.yml',
            os.getenv('TBLGEN_COMPDB')
                and '--tablegen-compilation-database='
                    .. vim.fs.normalize(os.getenv('TBLGEN_COMPDB')),
        },
    },

    mlir_lsp_server = {
        cmd = {
            os.getenv('MLIR_LSP') or 'mlir-lsp-server',
        },
    },

    ts_ls = {},

    zls = {},
}
