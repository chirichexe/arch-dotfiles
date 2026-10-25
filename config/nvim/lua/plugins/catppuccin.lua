return {
    "catppuccin/nvim",
    lazy = false,
    name = "catppuccin",
    priority = 1000,
    config = function()
        require("catppuccin").setup({
            transparent_background = true,
        })
        vim.cmd.colorscheme "catppuccin"

        -- Recolor the UI chrome (window/float/plugin borders, not the code
        -- text) from the wallust palette generated from the current
        -- wallpaper, same accent role as the niri/Hyprland active border
        -- (color12). Optional: file only exists after wallust has run once.
        local ok, wallust = pcall(require, "wallust-colors")
        if not ok then
            return
        end

        local accent = wallust.color12
        local set_hl = vim.api.nvim_set_hl
        local groups = {
            WinSeparator = { fg = accent },
            VertSplit = { fg = accent },

            FloatBorder = { fg = accent },
            NeoTreeFloatBorder = { fg = accent },
            NeoTreeWinSeparator = { fg = accent },

            TelescopeBorder = { fg = accent },
            TelescopePromptBorder = { fg = accent },
            TelescopeResultsBorder = { fg = accent },
            TelescopePreviewBorder = { fg = accent },

            CursorLineNr = { fg = accent, bold = true },
            MatchParen = { fg = accent, bold = true },
            Visual = { bg = wallust.color0 },
            Search = { bg = accent, fg = wallust.background },
            IncSearch = { bg = accent, fg = wallust.background },
            TabLineSel = { fg = accent },
        }

        for group, opts in pairs(groups) do
            set_hl(0, group, opts)
        end
    end
}

