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

        -- Recolor syntax groups from the wallust palette (generated from the
        -- current wallpaper), so editor colors follow the rest of the theme.
        -- Optional: file only exists after wallust has run once.
        local ok, wallust = pcall(require, "wallust-colors")
        if not ok then
            return
        end

        local set_hl = vim.api.nvim_set_hl
        local groups = {
            Comment = { fg = wallust.color8, italic = true },

            String = { fg = wallust.color2 },
            Character = { fg = wallust.color2 },

            Number = { fg = wallust.color3 },
            Boolean = { fg = wallust.color3 },
            Float = { fg = wallust.color3 },
            Constant = { fg = wallust.color3 },

            Identifier = { fg = wallust.color6 },
            Function = { fg = wallust.color4 },

            Statement = { fg = wallust.color5 },
            Conditional = { fg = wallust.color5 },
            Repeat = { fg = wallust.color5 },
            Label = { fg = wallust.color5 },
            Operator = { fg = wallust.color5 },
            Keyword = { fg = wallust.color5 },
            Exception = { fg = wallust.color5 },

            PreProc = { fg = wallust.color5 },
            Include = { fg = wallust.color5 },
            Define = { fg = wallust.color5 },
            Macro = { fg = wallust.color5 },
            PreCondit = { fg = wallust.color5 },

            Type = { fg = wallust.color3 },
            StorageClass = { fg = wallust.color3 },
            Structure = { fg = wallust.color3 },
            Typedef = { fg = wallust.color3 },

            Special = { fg = wallust.color6 },
            SpecialChar = { fg = wallust.color6 },
            Tag = { fg = wallust.color6 },
            Delimiter = { fg = wallust.color6 },
            SpecialComment = { fg = wallust.color6 },
            Debug = { fg = wallust.color6 },

            Underlined = { fg = wallust.color4, underline = true },
            Error = { fg = wallust.color1, bold = true },
            Todo = { fg = wallust.color3, bold = true },

            -- Tree-sitter equivalents (catppuccin sets these explicitly, so
            -- they don't just inherit from the legacy groups above).
            ["@comment"] = { link = "Comment" },
            ["@string"] = { link = "String" },
            ["@character"] = { link = "Character" },
            ["@number"] = { link = "Number" },
            ["@boolean"] = { link = "Boolean" },
            ["@float"] = { link = "Float" },
            ["@constant"] = { link = "Constant" },
            ["@variable"] = { fg = wallust.foreground },
            ["@variable.builtin"] = { fg = wallust.color6 },
            ["@function"] = { link = "Function" },
            ["@function.builtin"] = { link = "Function" },
            ["@keyword"] = { link = "Keyword" },
            ["@conditional"] = { link = "Conditional" },
            ["@repeat"] = { link = "Repeat" },
            ["@operator"] = { link = "Operator" },
            ["@exception"] = { link = "Exception" },
            ["@include"] = { link = "Include" },
            ["@type"] = { link = "Type" },
            ["@type.builtin"] = { link = "Type" },
            ["@storageclass"] = { link = "StorageClass" },
            ["@tag"] = { link = "Tag" },
            ["@tag.delimiter"] = { link = "Delimiter" },
            ["@property"] = { fg = wallust.color6 },
            ["@punctuation.delimiter"] = { link = "Delimiter" },
            ["@punctuation.bracket"] = { link = "Delimiter" },
        }

        for group, opts in pairs(groups) do
            set_hl(0, group, opts)
        end
    end
}

