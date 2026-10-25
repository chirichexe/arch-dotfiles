return {
    'nvim-lualine/lualine.nvim',
    config = function()
        -- Build the statusline theme from the wallust palette (generated
        -- from the current wallpaper) when available, so it matches the
        -- rest of the desktop instead of a fixed color scheme. Falls back
        -- to the static 'dracula' theme before wallust has run once.
        local ok, c = pcall(require, "wallust-colors")
        local theme = "dracula"

        if ok then
            local b = { bg = c.color0, fg = c.foreground }
            local cc = { bg = c.background, fg = c.foreground }
            local inactive = { bg = c.color0, fg = c.color8 }

            theme = {
                normal = {
                    a = { bg = c.color12, fg = c.background, gui = "bold" },
                    b = b,
                    c = cc,
                },
                insert = {
                    a = { bg = c.color2, fg = c.background, gui = "bold" },
                    b = b,
                    c = cc,
                },
                visual = {
                    a = { bg = c.color5, fg = c.background, gui = "bold" },
                    b = b,
                    c = cc,
                },
                replace = {
                    a = { bg = c.color1, fg = c.background, gui = "bold" },
                    b = b,
                    c = cc,
                },
                command = {
                    a = { bg = c.color3, fg = c.background, gui = "bold" },
                    b = b,
                    c = cc,
                },
                inactive = {
                    a = inactive,
                    b = inactive,
                    c = inactive,
                },
            }
        end

        require('lualine').setup({
            options = {
                theme = theme
            }
        })
    end
}
