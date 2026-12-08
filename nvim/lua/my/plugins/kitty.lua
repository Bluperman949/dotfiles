return {
  {
    'knubie/vim-kitty-navigator',
    enabled = function ()
      return vim.env.TERM and vim.env.TERM:match('kitty')
    end,
    event = 'VeryLazy',
    config = function ()
      vim.keymap.set({'n'}, '<A-w>', '<cmd>KittyNavigateUp<cr>'   , { silent = true })
      vim.keymap.set({'n'}, '<A-a>', '<cmd>KittyNavigateLeft<cr>' , { silent = true })
      vim.keymap.set({'n'}, '<A-s>', '<cmd>KittyNavigateDown<cr>' , { silent = true })
      vim.keymap.set({'n'}, '<A-d>', '<cmd>KittyNavigateRight<cr>', { silent = true })

      -- unrelated to navigation, but because it's kitty-related, set the tab title here.
      local set_tab_title = function (title)
        vim.system({'kitten', '@set-tab-title', title}):wait()
      end

      local tab_title = [[nvim @ …/]] .. vim.fn.fnamemodify(vim.env.PWD, ':t')
      set_tab_title(tab_title) -- set immediately when plugin loads

      vim.api.nvim_create_augroup('my_kitty', { clear = true })

      vim.api.nvim_create_autocmd({'VimResume'}, {
        callback = function () set_tab_title(tab_title) end,
        desc = 'Set the Kitty tab title when the editor is unsuspended',
        group = 'my_kitty',
      })

      vim.api.nvim_create_autocmd({'VimSuspend', 'ExitPre'}, {
        callback = function () set_tab_title('') end,
        desc = 'Reset the Kitty tab title when the editor is suspended',
        group = 'my_kitty',
      })
    end
  }
}
