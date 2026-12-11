-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

-- https://vim-jp.org/vim-users-jp/2011/02/20/Hack-202.html
vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = '*',
  callback = function(event)
    local dir = vim.fs.dirname(event.file)
    local force = vim.v.cmdbang == 1
    if
      vim.bool_fn.isdirectory(dir) == false
      and (force or vim.fn.confirm('"' .. dir .. '"dose not exist. Create?', '&Yes\n&No') == 1)
    then
      vim.fn.mkdir(vim.fn.iconv(dir, vim.opt.encoding:get(), vim.opt.termencoding:get()), 'p')
    end
  end,
  desc = 'Auto mkdir to save file',
})

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
-- init.lua または適当な場所で確認
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    print('LSP Attached: ' .. client.name .. ' to buffer ' .. args.buf)
  end,
})

-- IME (Fcitx5) を強制的に英語入力にする関数
local function fcitx_off()
  -- fcitx5-remote が存在するか確認してから実行（エラー防止）
  if vim.fn.executable('fcitx5-remote') == 1 then
    vim.fn.jobstart('fcitx5-remote -c')
  elseif vim.fn.executable('fcitx-remote') == 1 then
    -- 旧バージョンのFcitxの場合
    vim.fn.jobstart('fcitx-remote -c')
  end
end
-- 以下のタイミングで実行
vim.api.nvim_create_autocmd({
  'VimEnter', -- Neovim起動時
  'InsertEnter', -- 挿入モード開始時（常に英語から打ちたい場合）
  'FocusGained', -- ブラウザからNeovimに戻ってきた時
}, {
  callback = fcitx_off,
})
vim.api.nvim_create_autocmd('FileType', {
  pattern = '*',
  callback = function(args)
    local lang = vim.treesitter.language.get_lang(args.match)

    if lang and vim.treesitter.language.add(lang) then
      vim.treesitter.start(args.buf, lang)
    end
  end,
})

vim.api.nvim_create_autocmd('ColorScheme', {
  callback = function()
    require('mini.colors')
      .get_colorscheme()
      :resolve_links()
      :add_transparency({
        general = true,
        float = true,
        statuscolumn = true,
        statusline = true,
        tabline = true,
      })
      :apply()
  end,
})
