return {
    "sainnhe/everforest",
    lazy = false,
    priority = 1000,
    config = function()
        vim.g.everforest_enable_italic = true
        vim.g.everforest_background = "hard"

        -- Everforest colors directories green; use blue instead.
        local function set_directory_color()
            local config = vim.fn["everforest#get_configuration"]()
            local palette = vim.fn["everforest#get_palette"](config.background, config.colors_override)
            vim.api.nvim_set_hl(0, "Directory", { fg = palette.blue[1] })
            vim.api.nvim_set_hl(0, "netrwDir", { link = "Directory" })
        end

        local group = vim.api.nvim_create_augroup("EverforestDirectory", { clear = true })
        vim.api.nvim_create_autocmd("ColorScheme", {
            group = group,
            pattern = "everforest",
            callback = set_directory_color,
        })
        -- Everforest re-links netrwDir to green whenever netrw's syntax loads.
        vim.api.nvim_create_autocmd("Syntax", {
            group = group,
            pattern = "netrw",
            callback = function()
                vim.api.nvim_set_hl(0, "netrwDir", { link = "Directory" })
            end,
        })

        vim.cmd.colorscheme("everforest")
    end,
}
