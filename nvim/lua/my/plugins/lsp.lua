return {
  {
    'williamboman/mason.nvim',
    -- loaded as dependency
    config = function ()
      require'mason'.setup{}
      vim.keymap.set({'n'}, '||', require'mason.ui'.open)
    end,
  },
  {
    'williamboman/mason-lspconfig.nvim',
    -- loaded as dependency
    opts = {
      -- auto-start LSPs with default settings
      automatic_enable = true,
    },
  },
  {
    'neovim/nvim-lspconfig',
    event = 'VeryLazy',
    dependencies = {
      'mason.nvim',
      'mason-lspconfig.nvim',
      'cmp-nvim-lsp',
      'tiny-inline-diagnostic.nvim',
    },
    keys = {
      { 'gr', vim.lsp.buf.rename },
      { 'g<space>', vim.lsp.buf.hover },
      { ',l', function ()
        vim.ui.select({ 'Health', 'Stop' }, {}, function (choice)
          if choice == 'Health' then
            vim.health._check('', 'lsp')
          elseif choice == 'Stop' then
            vim.ui.select(
              vim.lsp.get_clients(),
              { format_item = function (client) return client.name end },
              function (item) if item then item:stop() end end
            )
          end
        end)
      end },
    },
  },
}
