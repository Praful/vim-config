-- Set runtime path
vim.o.runtimepath = vim.o.runtimepath .. ',~/.vim'
vim.o.runtimepath = vim.o.runtimepath .. ',~/.vim/after'

vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0   

-- Set pack path
vim.o.packpath = vim.o.runtimepath

-- Source vimrc file
vim.cmd('source ~/.vim/vimrc')

-- Set undo directory
vim.o.undodir = os.getenv('PK_VIMFILES') .. '/undo-nvim//'

-- map ctrl-v to paste in command-line mode
vim.keymap.set('c', '<C-v>', '<C-r>+')

if vim.g.started_by_firenvim then
    local file = io.open("/tmp/firenvim-startup.log", "a")
    if file then
        file:write(
            "Firenvim started: " .. os.date("%Y-%m-%d %H:%M:%S") .. "\n",
            "runtimepath: " .. vim.o.runtimepath .. "\n"
        )
        file:close()
    end
end

require('codex_complete').setup({
    keymaps = {
        accept = false,
    },
    debounce_ms = 300,
    codex = {
        effort = "low",
    },
    context = {
        before_lines = 100,
        after_lines = 30,
        related = {
            enabled = false,
        },
    },
    context = {
        before_lines = 200,
        after_lines = 50,
        max_bytes = 24 * 1024,
        related = {
          enabled = true,
          timeout_ms = 150,
          max_bytes = 16 * 1024,
          max_snippets = 8,
        },
      },
      suggestion = {
        max_lines = 20,
        max_bytes = 8 * 1024,
      },
      codex = {
        command = "codex",
        model = "gpt-5.6-luna", -- Default completion model.
        effort = "low", -- Default reasoning effort.
        timeout_ms = 30 * 1000,
      },
    -- suggestion = {
      --
        -- max_lines = 10,
    -- },
    highlights = {
        suggestion = "Comment",
        background = false,
    },
    -- Omit `filetypes` to use the built-in code and structured-data allowlist.
    sensitive_patterns = {
      "^%.env$", "^%.env%.", "credentials", "secrets?%.", "%.key$", "%.pem$", "id_rsa",
    },
    is_eligible = nil, -- Optional function(bufnr, is_manual) -> boolean.
    notify = true,
})

vim.keymap.set("i", "<C-o>", require("codex_complete").accept, {
    silent = true,
    desc = "Accept Codex suggestion",
})

if vim.g.neovide then
    vim.g.neovide_cursor_animation_length = 0.05
    vim.g.neovide_cursor_trail_size = 0
    vim.g.neovide_scroll_animation_length = 0.15
    vim.g.neovide_position_animation_length = 0.05

    vim.g.neovide_remember_window_size = true
    vim.g.neovide_confirm_quit = true

    vim.g.neovide_hide_mouse_when_typing = true

    -- define socket to listen to later attempts to open files
    local socket = vim.env.XDG_RUNTIME_DIR
        .. "/neovide-" .. vim.uv.getuid() .. ".sock"

    if not vim.tbl_contains(vim.fn.serverlist(), socket) then
        vim.fn.serverstart(socket)
    end
end

-- firenvim config --------------------------------------------------------------
--
if vim.g.started_by_firenvim then
    vim.o.laststatus = 0
    vim.o.showmode = false
    vim.o.ruler = false
    vim.o.cmdheight = 0
end
-- https://github.com/glacambre/firenvim

-- manually removing status line using set laststatus=0, results in two lines,
-- which is how many there are normally
--
-- if vim.g.started_by_firenvim then
--
    -- -- remove clutter
    -- vim.opt.laststatus = 0
    -- vim.opt.number = false
    -- vim.opt.signcolumn = "no"
    -- vim.opt.showmode = false
    -- vim.opt.ruler = false
    -- vim.opt.cmdheight = 0
-- end

-- saving causes focus to be lost for text box; leave for now
-- vim.api.nvim_create_autocmd({'TextChanged', 'TextChangedI'}, {
  --
  -- callback = function(event)
    -- if not vim.g.started_by_firenvim or vim.g.timer_started then
      -- return
    -- end

    -- vim.g.timer_started = true
    -- vim.fn.timer_start(5000, function()
      -- vim.g.timer_started = false
      -- vim.cmd('silent write')
    -- end)
  -- end
-- })

-- don't automatically takeover textareas. Use c-e or c-a-f shortcut when required
vim.g.firenvim_config = {
    globalSettings = { alt = "all" },
    localSettings = {
        [".*"] = {
            cmdline  = "neovim",
            content  = "text",
            priority = 0,
            selector = "textarea",
            takeover = "never"
        }
    }
}

-- end firenvim config --------------------------------------------------------

