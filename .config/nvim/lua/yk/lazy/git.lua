return {
    -- { "tpope/vim-fugitive" },
    {
        "NeogitOrg/neogit",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "sindrets/diffview.nvim",
            "nvim-telescope/telescope.nvim",
        },
        config = function()
            require("neogit").setup {}
        end
    },
    {
        "sindrets/diffview.nvim",
        config = function()
            local actions = require("diffview.actions")

            require("diffview").setup {
                keymaps = {
                    file_panel = {
                        { "n", "<cr>", actions.focus_entry, { desc = "Open diff and focus the new version" } },
                    },
                },
            }
            vim.api.nvim_create_user_command("GD", function()
                vim.cmd("DiffviewOpen HEAD")
            end, { desc = "Git diff review" })
        end
    },
    {
        "lewis6991/gitsigns.nvim",
        config = function()
            local gitsigns = require("gitsigns")
            gitsigns.setup {
                numhl = true,

                on_attach = function(bufnr)
                    local gs = package.loaded.gitsigns

                    local function map(mode, l, r, opts)
                        opts = opts or {}
                        opts.buffer = bufnr
                        vim.keymap.set(mode, l, r, opts)
                    end

                    map('n', '<leader>hR', gs.reset_buffer, { desc = 'Git reset buffer' })
                    map('n', '<leader>hr', gs.reset_hunk, { desc = 'Git reset hunk' })
                    map('n', '<leader>hp', gs.preview_hunk, { desc = 'Git preview hunk' })
                    map('n', '<leader>hb', function() gs.blame_line { full = true } end, { desc = 'Git blame line' })
                    map('n', '<leader>hd', gs.diffthis, { desc = 'Git diff' })

                    -- Text object
                    map({'o', 'x'}, 'ih', ':<C-U>Gitsigns select_hunk<CR>')
                end
            }
        end
    },
}
