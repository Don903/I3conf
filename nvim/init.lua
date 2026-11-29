-- ==========================================================================
-- 1. BOOTSTRAP LAZY.NVIM (Менеджер плагинов)
-- ==========================================================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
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
-- ==========================================================================
-- 2. ПЛАГИНЫ И ТЕМА ОФОРМЛЕНИЯ (Moonfly)
-- ==========================================================================
require("lazy").setup({
  {
    "bluz71/vim-moonfly-colors",
    name = "moonfly",
    lazy = false,    -- загружать сразу при старте
    priority = 1000, -- загружать раньше остальных плагинов
    config = function()
      -- Опциональные настройки moonfly (раскомментируйте при необходимости):
      -- vim.g.moonflyTransparent = true      -- прозрачный фон
      -- vim.g.moonflyItalics = false         -- отключить курсив в комментариях
      -- vim.g.moonflyCursorColor = true      -- окрашивать курсор в цвет темы

      vim.cmd.colorscheme("moonfly")
    end,
  },
})

-- ==========================================================================
-- 3. БАЗОВЫЕ НАСТРОЙКИ РЕДАКТОРА
-- ==========================================================================
-- Настройки табов (2 пробела)
vim.opt.tabstop = 2      -- Ширина табуляции в пробелах
vim.opt.shiftwidth = 2   -- Размер отступа при командах >> и <<
vim.opt.expandtab = true -- Превращать табы в пробелы

-- Нумерация и подсветка строк
vim.opt.number = true         -- Показывать номер текущей строки
vim.opt.relativenumber = true -- Относительная нумерация строк
vim.opt.cursorline = true     -- Горизонтальная подсветка строки с курсором

-- ==========================================================================
-- 4. АВТОМАТИЗАЦИЯ (Swap-файлы)
-- ==========================================================================
-- Автоудаление устаревшего swap-файла, если основной файл новее
vim.api.nvim_create_autocmd("SwapExists", {
  callback = function(args)
    local swap_file = vim.v.swapname
    local target_file = args.file

    local target_stat = vim.uv.fs_stat(target_file)
    local swap_stat = vim.uv.fs_stat(swap_file)

    if target_stat and swap_stat then
      if target_stat.mtime.sec > swap_stat.mtime.sec then
        vim.v.swapchoice = "d"
      end
    end
  end,
})

-- ==========================================================================
-- 5. ЗАПУСК КОДА ПО <F5> (Встроенный терминал + поддержка разных языков)
-- ==========================================================================
local function run_code()
  vim.cmd("write")

  local file = vim.fn.shellescape(vim.fn.expand("%:p")) -- безопасный полный путь
  local out = vim.fn.shellescape(vim.fn.expand("%:p:r")) -- полный путь без расширения
  local ext = vim.fn.expand("%:e")

  local cmd = nil
  if ext == "py" then
    cmd = "python3 " .. file
  elseif ext == "cpp" then
    cmd = "g++ " .. file .. " -o " .. out .. " && " .. out
  elseif ext == "js" then
    cmd = "node " .. file
  else
    print("Неподдерживаемый тип файла: " .. ext)
    return
  end

  -- Открываем горизонтальный сплит со встроенным терминалом Neovim
  vim.cmd("split | term " .. cmd)
end

vim.keymap.set("n", "<F5>", run_code, { desc = "Запустить текущий файл в терминале" })

