vim.lsp.config('lua_ls', {
  cmd = { 'lua-language-server', '--logpath=/tmp/luals', '--loglevel=trace' },
})
local capabilities = require('ddc_source_lsp').make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config('html', {
  capabilities = capabilities,
})
vim.lsp.config('cssls', {
  capabilities = capabilities,
})

vim.lsp.config('eslint', {

  capabilities = capabilities,
  on_attach = function(_, bufnr)
    vim.api.nvim_create_autocmd('BufWritePre', {
      buffer = bufnr,
      command = 'LspEslintFixAll',
    })
  end,
})
vim.lsp.config('gopls', {
  capabilities = capabilities,
  settings = {
    gopls = {
      semanticTokens = false,
    },
  },
})
vim.lsp.config('denols', {
  capabilities = capabilities,
  cmd = { 'deno', 'lsp' },
  filetypes = {
    'javascript',
    'javascriptreact',
    'typescript',
    'typescriptreact',
  },
  root_markers = {
    'deno.lock',
    'deno.json',
    'denojsonc',
  },
  settings = {
    deno = {
      enable = true,
      suggest = {
        imports = {
          hosts = {
            ['https://deno.land'] = true,
          },
        },
      },
    },
  },
})

vim.lsp.config('ts_ls', {
  capabilities = capabilities,
  cmd = { 'typescript-language-server', '--stdio' },
  filetypes = {
    'javascript',
    'javascriptreact',
    'javascript.jsx',
    'typescript',
    'typescriptreact',
    'typescript.tsx',
  },
  root_markers = {
    '.git',
    'package-lock.json',
    'yarn.lock',
    'pnpm-lock.yaml',
    'bun.lockb',
    'bun.lock',
    'package.json',
    'tsconfig.json',
    'jsconfig.json',
  },
  settings = {
    enable = true,
  },
})
-- ref https://github.com/nix-community/nixd/issues/744?utm_source=chatgpt.com
local flake_root = vim.fs.root(0, { 'flake.nix' })
vim.lsp.config('nixd', {
  capabilities = capabilities,
  settings = {
    nixd = {
      nixpkgs = {
        -- 補完を有効にするための設定
        expr = string.format('import (builtins.getFlake "%s")input.nixpkgs{ }', flake_root),
      },
      formatting = {
        command = { 'nixfmt' }, -- 先ほど flake.nix に入れた nixfmt-rfc-style を使う
      },
      options = {
        -- NixOSの設定やFlakeのオプションも補完したい場合はここに追加
        nixos = {
          expr = string.format(
            'builtins.getFlake (builtins.toString "%s")).homeConfigurations."w4daka".options',
            flake_root
          ),
        },
      },
    },
  },
})
vim.lsp.enable({
  'lua_ls',
  'basedpyright',
  'denols',
  'nixd',
  'ts_ls',
  'html',
  'cssls',
  'eslint',
  'clangd',
  'gopls',
  'ruff',
  'jsonls',
  'yamlls',
  'docker_compose_language_service',
  'dockerls',
  'bashls',
})
