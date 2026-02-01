-- Vim options
vim.opt.expandtab = true      -- Dùng spaces thay vì tab
vim.opt.shiftwidth = 4        -- Indent = 4 spaces
vim.opt.tabstop = 4           -- Tab = 4 spaces
vim.opt.softtabstop = 4
vim.opt.smartindent = true
vim.opt.autoindent = true

-- Thêm vào phần vim options
vim.opt.number = true           -- Hiện số dòng
vim.opt.relativenumber = true   -- Số dòng relative
vim.opt.cursorline = true       -- Highlight dòng hiện tại
vim.opt.mouse = 'a'             -- Enable mouse
vim.opt.clipboard = 'unnamedplus' -- System clipboard
vim.opt.ignorecase = true       -- Case insensitive search
vim.opt.smartcase = true        -- Case sensitive khi có chữ hoa
vim.opt.termguicolors = true    -- True color support
vim.opt.guicursor = ""

-- Keymaps
-- Tab để indent trong Visual mode
vim.keymap.set('v', '<Tab>', '>gv', { noremap = true, silent = true })
vim.keymap.set('v', '<S-Tab>', '<gv', { noremap = true, silent = true })

-- Move lines (Normal + Visual mode)
vim.keymap.set('n', '<A-j>', ':m .+1<CR>==', { noremap = true, silent = true })
vim.keymap.set('n', '<A-k>', ':m .-2<CR>==', { noremap = true, silent = true })
vim.keymap.set('v', '<A-j>', ":m '>+1<CR>gv=gv", { noremap = true, silent = true })
vim.keymap.set('v', '<A-k>', ":m '<-2<CR>gv=gv", { noremap = true, silent = true })

-- Di chuyển con trỏ trong Insert mode
vim.keymap.set('i', '<A-h>', '<Left>', { noremap = true, silent = true })
vim.keymap.set('i', '<A-j>', '<Down>', { noremap = true, silent = true })
vim.keymap.set('i', '<A-k>', '<Up>', { noremap = true, silent = true })
vim.keymap.set('i', '<A-l>', '<Right>', { noremap = true, silent = true })

-- Di chuyển đầu/cuối dòng
vim.keymap.set('i', '<C-a>', '<Home>', { noremap = true, silent = true })
vim.keymap.set('i', '<C-e>', '<End>', { noremap = true, silent = true })

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyonight").setup({
        transparent = true,
        styles = {
          sidebars = "transparent",
          floats = "transparent",
        },
      })
      vim.cmd([[colorscheme tokyonight-night]])
    end,
  },
  -- Auto-pairs (tự động đóng ngoặc)
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
  },
  
  -- LSP
  "neovim/nvim-lspconfig",
  { "williamboman/mason.nvim", config = true },
  "williamboman/mason-lspconfig.nvim",
  
  -- Completion
  "hrsh7th/nvim-cmp",
  "hrsh7th/cmp-nvim-lsp",
  "hrsh7th/cmp-buffer",
  "hrsh7th/cmp-path",
  "L3MON4D3/LuaSnip",
  "saadparwaiz1/cmp_luasnip",
})

-- Config treesitter sau khi load
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    pcall(function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { 
          "c", "cpp", "rust", "go", "python",
          "javascript", "typescript", "html", "css",
          "lua", "vim", "bash", "json", "yaml",
          "markdown",
        },
        highlight = { enable = true },
        indent = { enable = true },
      })
    end)
  end,
})
