-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Blade filetype detection
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = { "*.blade.php" },
    callback = function()
        vim.bo.filetype = "blade"
    end,
})

-- Optional: Detect Blade components for extra features
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = { "*.blade.php" },
    callback = function()
        if vim.fn.expand("%:p"):match("resources/views/components/") then
            vim.b.blade_component = true
        end
    end,
})

-- Optional: Set PHP filetype for regular PHP files (if not already set)
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = { "*.php" },
    callback = function()
        if not vim.fn.expand("%:p"):match("%.blade%.php$") then
            vim.bo.filetype = "php"
        end
    end,
})

-- Xenith language detection
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    pattern = { "*.xen", "*.xenith" },
    callback = function()
        vim.bo.filetype = "xenith"
    end,
})
