-- ~/.config/nvim/init.lua

-- Impostazioni di base
vim.opt.number = true              -- Numeri di riga assoluti
vim.opt.relativenumber = true      -- Numeri di riga relativi
vim.opt.expandtab = true           -- Usa spazi invece di tab
vim.opt.shiftwidth = 4             -- Indentazione a 4 spazi (comune per Python)
vim.opt.tabstop = 4                -- Tab = 4 spazi
vim.opt.smartindent = true         -- Auto-indentazione intelligente
vim.opt.wrap = false               -- Non andare a capo automaticamente
vim.opt.swapfile = false           -- Disabilita swap files
vim.opt.backup = false             -- Disabilita backup
vim.opt.undofile = true            -- Abilita undo persistente
vim.opt.hlsearch = false           -- Non evidenziare ricerche
vim.opt.incsearch = true           -- Ricerca incrementale
vim.opt.termguicolors = true       -- Colori veri
vim.opt.scrolloff = 8              -- Mantieni 8 righe visibili sopra/sotto cursore
vim.opt.signcolumn = "yes"         -- Sempre mostra colonna segni
vim.opt.updatetime = 50            -- Aggiornamenti più veloci
vim.opt.clipboard = "unnamedplus"  -- Clipboard di sistema

-- Colonna dei 100 caratteri
vim.opt.colorcolumn = "100"        -- Mostra colonna verticale a 100 caratteri

-- Leader key
vim.g.mapleader = " "

-- Keymaps essenziali
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)  -- Apri file explorer nativo
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")   -- Sposta selezione giù
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")   -- Sposta selezione su
vim.keymap.set("n", "<C-d>", "<C-d>zz")        -- Page down e centra
vim.keymap.set("n", "<C-u>", "<C-u>zz")        -- Page up e centra
vim.keymap.set("n", "n", "nzzzv")              -- Ricerca avanti e centra
vim.keymap.set("n", "N", "Nzzzv")              -- Ricerca indietro e centra

-- Tab management
vim.keymap.set("n", "<leader>tn", ":tabnew<CR>")        -- Spazio + tn = nuovo tab
vim.keymap.set("n", "<leader>tx", ":tabclose<CR>")      -- Spazio + tx = chiudi tab
vim.keymap.set("n", "<leader>to", ":tabonly<CR>")       -- Spazio + to = chiudi altri tab

-- Terminale
vim.keymap.set("n", "<leader>tt", ":terminal<CR>")          -- Spazio + tt = terminale
vim.keymap.set("n", "<leader>tv", ":vsplit | terminal<CR>") -- Spazio + tv = terminale verticale
vim.keymap.set("n", "<leader>th", ":split | terminal<CR>")  -- Spazio + th = terminale orizzontale
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")                 -- Esc in terminale = Normal mode

-- Plugin Manager (Lazy.nvim) - solo per il colorscheme
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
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

-- Solo colorscheme come plugin
require("lazy").setup({
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    config = function()
      require("tokyonight").setup({
        style = "night",           -- Versione più scura
        light_style = "day",
        transparent = false,
        terminal_colors = true,
        styles = {
          comments = { italic = true },
          keywords = { italic = true },
          functions = {},
          variables = {},
          sidebars = "dark",
          floats = "dark",
        },
        sidebars = { "qf", "help" },
        day_brightness = 0.3,
        hide_inactive_statusline = false,
        dim_inactive = false,
        lualine_bold = false,
        on_colors = function(colors)
          -- Personalizza i colori per renderli più soft
          colors.bg_highlight = "#2d3f76"  -- Azzurro molto scuro per la colonna
          colors.error = "#db7093"         -- Rosa/rosso sbiadito
          colors.warning = "#daa520"       -- Giallo oro sbiadito
        end,
        on_highlights = function(highlights, colors)
          -- Personalizza l'aspetto della colonna dei 100 caratteri
          highlights.ColorColumn = {
            bg = colors.bg_highlight,
          }
        end,
      })
      vim.cmd.colorscheme("tokyonight-night")
    end
  }
})

-- Syntax highlighting nativo per i tuoi linguaggi
vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*.c",
  command = "setfiletype c"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*.go",
  command = "setfiletype go"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = "*.py",
  command = "setfiletype python"
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = {"*.js", "*.jsx"},
  command = "setfiletype javascript"
})

-- Impostazioni specifiche per linguaggio
vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = false  -- Go usa tab reali
  end
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = {"javascript", "html", "css"},
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
  end
})

