-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  -- tmux integration
  {
    'aserowy/tmux.nvim',
    opts = {},
  },

  {
    'stevearc/oil.nvim',
    opts = {},
    -- Optional dependencies
    dependencies = { "nvim-tree/nvim-web-devicons" },
  },

  {
    'kylechui/nvim-surround',
    -- version = "*", -- Use for stability; omit to use `main` branch for the latest features
    event = "VeryLazy",
    config = function()
        require("nvim-surround").setup({
            -- Configuration here, or leave empty to use defaults
        })
    end
  },

  {
    'akinsho/git-conflict.nvim',
    version = "*",
    config = true
  },

  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function()
      require("lualine").setup({
          sections = {
              lualine_x = {
                  function()
                      return require("orgmode").action("clock.get_statusline")
                  end,
              },
          },
      })
    end
  },

  {
    'mbbill/undotree',
  },

  -- nvim-treesitter-textobjects
  -- removed functions since there were errors
  -- additional functionality for moving with ([,])

  {
      'nvim-orgmode/orgmode',
      event = 'VeryLazy',
      dependencies = {
          'akinsho/org-bullets.nvim',
          'danilshvalov/org-modern.nvim',
      },
      ft = { 'org' },
      config = function()
          -- Setup orgmode
          require('orgmode').setup({
              org_agenda_files = { '~/smb/cee/Documents/orgfiles/**/*' },
              org_default_notes_file = '~/smb/cee/Documents/orgfiles/inbox.org',
              org_startup_indented = true,
              org_adapt_indentation = false,
              org_todo_keywords = {
                  "TODO(t)", "NEXT(n)", "IN-PROGRESS(i)",
                  "|",
                  "DONE(d)", "CANCELLED(c)"
              },
              -- auto-log completion time when marking DONE
              org_log_done = 'time',
              org_capture_templates = {
                  t = {
                      description = "Todo",
                      template = "* TODO %?\n  SCHEDULED: %t",
                      target = "~/smb/cee/Documents/orgfiles/inbox.org",
                      headline = "Tasks",
                  },
                  n = {
                      description = "Note",
                      template = "* %?\n  :PROPERTIES:\n%U\n :END:",
                      target = "~/smb/cee/Documents/orgfiles/inbox.org",
                  },
                  -- when you already know where it goes
                  p = {
                      description = "Project note",
                      subtemplates = {
                          q = { description = "QBI", template = "* %?\n %U",
                          target = "~/smb/cee/Documents/orgfiles/projects/qbi.org",
                          headline = "notes", },
                          c = { description = "CINT", template = "* %?\n %U",
                          target = "~/smb/cee/Documents/orgfiles/projects/cint.org",
                          headline = "notes", },
                          a = { description = "AM Cryogenics", template = "* %?\n %U",
                          target = "~/smb/cee/Documents/orgfiles/projects/amcryo.org",
                          headline = "notes", },
                          s = { description = "Sandia", template = "* %?\n %U",
                          target = "~/smb/cee/Documents/orgfiles/projects/sandia.org",
                          headline = "notes", },
                          t = { description = "Sandia travel", template = "* %?\n %U",
                          target = "~/smb/cee/Documents/orgfiles/projects/sandia.org",
                          headline = "travel", },
                      },
                  },

                  m = { description = "Meeting", template = "* %^{Project|QBI|CINT|AMcryo} - %^{Topic}\n %U\n %?",
                        target = '~/org/inbox.org' },
              },
              org_global_properties = {
                  Effort = {
                      '0:05', '0:15', '0:30',
                      '1:00', '2:00', '3:00',
                      '4:00', '8:00',
                  },
              },
              -- Show effort in agenda lines
              org_agenda_prefix_format = {
                  agenda = "  %-12:c%?-12t% s %(org_entry_get(nil, 'Effort')) ",
                  todo   = "  %-12:c %(org_entry_get(nil, 'Effort')) ",
                  tags   = "  %-12:c",
                  search = "  %-12:c",
              },
              org_agenda_clockreport_parameter_plist = {
              },
              -- Column view spec for structured table view
              org_columns_default_spec = "%TODO %40ITEM %Effort{:} %TAGS",
              org_clock_in_resume = true,
              org_clock_in_persist = true,
              -- ui = {
              --     menu = {
              --         handler = function(data)
              --             Menu:new():open(data)
              --         end,
              --     },
              -- },
          })
          require('org-bullets').setup({
              symbols = {
                  list = "•",
                  headlines = { "◉", "○", "✸", "✿" },
                  checkboxes = {
                      half = { "◔", "@org.checkbox.halfchecked" },
                      done = { "✓", "@org.keyword.done" },
                      todo = { "˟", "@org.keyword.todo" },
                  },
              },
          })

          -- Experimental LSP support
          vim.lsp.enable('org')
      end,
  },

  {
    -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
    'folke/tokyonight.nvim',
    'slugbyte/lackluster.nvim',
    'navarasu/onedark.nvim',
    priority = 1000, -- Make sure to load this before all the other start plugins.
    -- Theme inspired by Atom
    init = function()
      if vim.version().minor < 10 then
        -- use neovim default colorscheme for 0.10
        vim.cmd.colorscheme 'onedark'
      else
        vim.cmd.colorscheme 'default'
      end
    end,
  },
}
