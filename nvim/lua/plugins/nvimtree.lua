return {
    {
        "nvim-tree/nvim-web-devicons",
        event = { "VeryLazy" },
        dependencies = {
            -- "Allianaab2m/nvim-material-icon-v3",
            "DaikyXendo/nvim-material-icon",
        },
        config = function()
            -- require("nvim-web-devicons").setup({
            --     override = require("nvim-material-icon").get_icons(),
            -- })
        end,
    },

    -- nvim tree
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = {
            "nvim-web-devicons",
            "christoomey/vim-tmux-navigator",
        },
        cmd = { "NvimTreeToggle", "NvimTreeFocus" },
        keys = {
            { "<leader>f", "<cmd>NvimTreeToggle<CR>", desc = "toggle file tree" },
        },
        opts = {
            view = {
                -- side = "right",
                side = "left",
            },
            filters = {
                git_ignored = false,
            },
            renderer = {
                icons = {
                    glyphs = {
                        folder = {
                            arrow_closed = "+",
                            arrow_open = "-",
                        },
                    },
                    -- web_devicons = {
                    --     file = {
                    --         enable = false,
                    --         color = false,
                    --     },
                    -- },
                },
            },
        },
        config = function(_, opts)
            require("nvim-tree").setup(opts)
            -- local nvim_tree_dir_color = "#000000"
            -- local nvim_tree_dir_color = "#cccccc"

            local function set_folder_hl()
                local hl_opts = { fg = nvim_tree_dir_color, bold = false }
                vim.api.nvim_set_hl(0, "NvimTreeFolderName", hl_opts)
                vim.api.nvim_set_hl(0, "NvimTreeOpenedFolderName", hl_opts)
                vim.api.nvim_set_hl(0, "NvimTreeEmptyFolderName", hl_opts)
            end

            set_folder_hl()
            vim.api.nvim_create_autocmd("ColorScheme", {
                group = vim.api.nvim_create_augroup("CustomNvimTreeFolderHl", { clear = true }),
                callback = set_folder_hl,
            })
        end,
    },

    -- buffer line
    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = {
            "nvim-web-devicons",
        },
        event = "BufAdd",
        config = function()
            require("bufferline").setup({
                options = {
                    mode = "buffers",
                    diagnostics = false,
                    show_close_icon = false,
                    show_buffer_icons = true,
                    show_buffer_close_icons = false,
                    indicator = {
                        style = "none",
                    },
                    separator_style = "thin",
                    always_show_bufferline = true,
                },
            })
            vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "next buffer" })
            vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "prev buffer" })
        end,
    },
}
