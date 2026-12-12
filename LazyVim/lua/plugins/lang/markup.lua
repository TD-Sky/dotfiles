return {
    {
        "selimacerbas/mdkite.nvim",
        -- a kitehost.nvim checkout under another dir name needs its spec to
        -- say name = "kitehost.nvim", or lazy.nvim clones upstream beside it
        dependencies = { "selimacerbas/kitehost.nvim" },
        -- kitehost.nvim v2.0.0 or newer, the first release with its Host check
        config = function()
            require("mdkite").setup({
                -- all optional; sane defaults shown
                instance_mode = "takeover", -- "takeover" (one tab) or "multi" (tab per instance)
                port = 0, -- 0 = auto (8421 for takeover, OS-assigned for multi)
                open_browser = true,
                default_theme = "dark", -- "dark" or "light"; initial preview theme
                debounce_ms = 300,
            })
        end,
    },
    {
        "lervag/vimtex",
        enabled = false,
        ft = "tex",
        config = function()
            vim.g.tex_flavor = "latex"
            vim.g.vimtex_quickfix_mode = 0
            vim.g.vimtex_view_general_viewer = "zathura"
            vim.g.vimtex_view_method = "zathura"
            vim.g.vimtex_compiler_latexmk = { continuous = 0, callback = 0 }
        end,
    },
    {
        "MeanderingProgrammer/render-markdown.nvim",
        opts = {
            code = {
                sign = false,
                width = "block",
                right_pad = 1,
            },
            heading = {
                sign = false,
                icons = {},
            },
        },
        ft = { "markdown", "norg", "rmd", "org" },
        config = function(_, opts)
            require("render-markdown").setup(opts)
            Snacks.toggle({
                name = "Render Markdown",
                get = function()
                    return require("render-markdown.state").enabled
                end,
                set = function(enabled)
                    local m = require("render-markdown")
                    if enabled then
                        m.enable()
                    else
                        m.disable()
                    end
                end,
            }):map("<leader>um")
        end,
    },
}
