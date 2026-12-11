local function github(repo)
  return 'https://github.com/' .. repo
end

vim.pack.add({
  github('nvim-tree/nvim-web-devicons'),
  github('nvim-lua/plenary.nvim'),
  github('MunifTanjim/nui.nvim'),
  github('b0o/SchemaStore.nvim'),

  { src = github('saghen/blink.cmp'), version = vim.version.range('1.*') },
  github('akinsho/bufferline.nvim'),
  github('stevearc/conform.nvim'),
  github('j-hui/fidget.nvim'),
  github('folke/flash.nvim'),
  github('ibhagwan/fzf-lua'),
  github('lewis6991/gitsigns.nvim'),
  github('nvim-mini/mini.ai'),
  github('nvim-mini/mini.bufremove'),
  github('nvim-mini/mini.indentscope'),
  github('jake-stewart/multicursor.nvim'),
  github('windwp/nvim-autopairs'),
  github('mfussenegger/nvim-dap'),
  github('igorlfs/nvim-dap-view'),
  github('neovim/nvim-lspconfig'),
  github('kylechui/nvim-surround'),
  { src = github('nvim-treesitter/nvim-treesitter'), version = 'main' },
  { src = github('nvim-treesitter/nvim-treesitter-textobjects'), version = 'main' },
  github('windwp/nvim-ts-autotag'),
  github('stevearc/oil.nvim'),
  github('mrcjkb/rustaceanvim'),
  github('folke/which-key.nvim'),
})
