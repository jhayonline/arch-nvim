-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Map jk to exit insert mode (like ESC)
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode with jk" })

-- Go specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = "go",
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = true, desc = "Go to Implementation" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Type information
        vim.keymap.set("n", "<leader>tt", vim.lsp.buf.type_definition, { buffer = true, desc = "Type Definition" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })

        -- Organize imports
        vim.keymap.set("n", "<leader>oi", function()
            vim.lsp.buf.execute_command({ command = "gopls.commands.organize_imports", arguments = { vim.uri_from_bufnr(0) } })
        end, { buffer = true, desc = "Organize Imports" })
    end,
})

-- C/C++ specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "c", "cpp", "h", "hpp" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = true, desc = "Go to Implementation" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Type information
        vim.keymap.set("n", "<leader>tt", vim.lsp.buf.type_definition, { buffer = true, desc = "Type Definition" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })

        -- Switch between header and source files
        vim.keymap.set("n", "<leader>sh", function()
            local current_file = vim.fn.expand("%:r")
            local current_ext = vim.fn.expand("%:e")
            local header_exts = { "h", "hpp", "hxx", "hh" }
            local source_exts = { "c", "cpp", "cxx", "cc" }

            local target_ext = ""
            if vim.tbl_contains(header_exts, current_ext) then
                target_ext = source_exts[1] -- Default to .cpp
            elseif vim.tbl_contains(source_exts, current_ext) then
                target_ext = header_exts[1] -- Default to .h
            end

            if target_ext ~= "" then
                local target_file = current_file .. "." .. target_ext
                if vim.fn.filereadable(target_file) == 1 then
                    vim.cmd("edit " .. target_file)
                else
                    vim.notify("Could not find " .. target_file, "warn")
                end
            end
        end, { buffer = true, desc = "Switch Header/Source" })

        -- Build commands (requires compile_commands.json)
        vim.keymap.set("n", "<leader>cb", function()
            vim.lsp.buf.execute_command({ command = "clangd.workspaceSymbol", arguments = {} })
            vim.cmd("make")
        end, { buffer = true, desc = "Build Project" })
    end,
})

-- Java specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "java" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = true, desc = "Go to Implementation" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Type information
        vim.keymap.set("n", "<leader>tt", vim.lsp.buf.type_definition, { buffer = true, desc = "Type Definition" })

        -- Organize imports
        vim.keymap.set("n", "<leader>oi", function()
            vim.lsp.buf.code_action({ context = { only = { "source.organizeImports" } } })
        end, { buffer = true, desc = "Organize Imports" })

        -- Go to superclass
        vim.keymap.set("n", "<leader>gs", function()
            vim.lsp.buf.code_action({ context = { only = { "java.action.gotoSuperclass" } } })
        end, { buffer = true, desc = "Go to Superclass" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })

        -- Generate toString/hashCode/equals
        vim.keymap.set("n", "<leader>gt", function()
            vim.lsp.buf.code_action({ context = { only = { "source.generate.toString" } } })
        end, { buffer = true, desc = "Generate toString" })

        vim.keymap.set("n", "<leader>gh", function()
            vim.lsp.buf.code_action({ context = { only = { "source.generate.hashCodeEquals" } } })
        end, { buffer = true, desc = "Generate hashCode/equals" })

        vim.keymap.set("n", "<leader>gc", function()
            vim.lsp.buf.code_action({ context = { only = { "source.generate.constructors" } } })
        end, { buffer = true, desc = "Generate Constructors" })

        vim.keymap.set("n", "<leader>gg", function()
            vim.lsp.buf.code_action({ context = { only = { "source.generate.getters" } } })
        end, { buffer = true, desc = "Generate Getters" })

        vim.keymap.set("n", "<leader>gs", function()
            vim.lsp.buf.code_action({ context = { only = { "source.generate.setters" } } })
        end, { buffer = true, desc = "Generate Setters" })

        vim.keymap.set("n", "<leader>ga", function()
            vim.lsp.buf.code_action({ context = { only = { "source.generate.all" } } })
        end, { buffer = true, desc = "Generate All (Getters/Setters/Constructor)" })
    end,
})

-- C# specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "cs" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = true, desc = "Go to Implementation" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Type information
        vim.keymap.set("n", "<leader>tt", vim.lsp.buf.type_definition, { buffer = true, desc = "Type Definition" })

        -- Organize imports
        vim.keymap.set("n", "<leader>oi", function()
            vim.lsp.buf.code_action({ context = { only = { "source.organizeImports" } } })
        end, { buffer = true, desc = "Organize Imports" })

        -- Build project (if you have a solution file)
        vim.keymap.set("n", "<leader>cb", function()
            vim.cmd("terminal dotnet build")
        end, { buffer = true, desc = "Build Project" })

        vim.keymap.set("n", "<leader>cr", function()
            vim.cmd("terminal dotnet run")
        end, { buffer = true, desc = "Run Project" })

        vim.keymap.set("n", "<leader>ct", function()
            vim.cmd("terminal dotnet test")
        end, { buffer = true, desc = "Run Tests" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})


-- Python specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "python" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = true, desc = "Go to Implementation" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Type information
        vim.keymap.set("n", "<leader>tt", vim.lsp.buf.type_definition, { buffer = true, desc = "Type Definition" })

        -- Organize imports (using isort)
        vim.keymap.set("n", "<leader>oi", function()
            vim.cmd(":!isort %")
        end, { buffer = true, desc = "Organize Imports" })

        -- Run Python script
        vim.keymap.set("n", "<leader>pr", function()
            vim.cmd(":!python3 %")
        end, { buffer = true, desc = "Run Python Script" })

        -- Run Python script with arguments
        vim.keymap.set("n", "<leader>pa", function()
            local args = vim.fn.input("Arguments: ")
            vim.cmd(":!python3 % " .. args)
        end, { buffer = true, desc = "Run Python with Args" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })

        -- Toggle virtual environment
        vim.keymap.set("n", "<leader>vs", "<cmd>VenvSelect<CR>", { buffer = true, desc = "Select Venv" })
    end,
})

-- Zig specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "zig" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = true, desc = "Go to Implementation" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Type information
        vim.keymap.set("n", "<leader>tt", vim.lsp.buf.type_definition, { buffer = true, desc = "Type Definition" })

        -- Zig build commands
        vim.keymap.set("n", "<leader>zb", function()
            vim.cmd("terminal zig build")
        end, { buffer = true, desc = "Zig Build" })

        vim.keymap.set("n", "<leader>zr", function()
            vim.cmd("terminal zig build run")
        end, { buffer = true, desc = "Zig Run" })

        vim.keymap.set("n", "<leader>zt", function()
            vim.cmd("terminal zig build test")
        end, { buffer = true, desc = "Zig Test" })

        vim.keymap.set("n", "<leader>zc", function()
            vim.cmd("terminal zig build check")
        end, { buffer = true, desc = "Zig Check" })

        vim.keymap.set("n", "<leader>zf", function()
            vim.cmd("!zig fmt %")
        end, { buffer = true, desc = "Zig Format" })

        -- Run current file
        vim.keymap.set("n", "<leader>zr", function()
            vim.cmd("terminal zig run %")
        end, { buffer = true, desc = "Zig Run Current File" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})


-- Elixir specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "elixir", "eex", "heex" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = true, desc = "Go to Implementation" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Type information
        vim.keymap.set("n", "<leader>tt", vim.lsp.buf.type_definition, { buffer = true, desc = "Type Definition" })

        -- Mix commands (Elixir build tool)
        vim.keymap.set("n", "<leader>mc", function()
            vim.cmd("terminal mix compile")
        end, { buffer = true, desc = "Mix Compile" })

        vim.keymap.set("n", "<leader>mr", function()
            vim.cmd("terminal mix run")
        end, { buffer = true, desc = "Mix Run" })

        vim.keymap.set("n", "<leader>mt", function()
            vim.cmd("terminal mix test")
        end, { buffer = true, desc = "Mix Test" })

        vim.keymap.set("n", "<leader>md", function()
            vim.cmd("terminal mix deps.get")
        end, { buffer = true, desc = "Mix Get Dependencies" })

        vim.keymap.set("n", "<leader>mu", function()
            vim.cmd("terminal mix deps.update")
        end, { buffer = true, desc = "Mix Update Dependencies" })

        vim.keymap.set("n", "<leader>ms", function()
            vim.cmd("terminal mix deps.compile")
        end, { buffer = true, desc = "Mix Compile Dependencies" })

        vim.keymap.set("n", "<leader>mh", function()
            vim.cmd("terminal mix hex.info")
        end, { buffer = true, desc = "Hex Info" })

        -- Run specific test
        vim.keymap.set("n", "<leader>mT", function()
            local file = vim.fn.expand("%")
            vim.cmd("terminal mix test " .. file)
        end, { buffer = true, desc = "Mix Test Current File" })

        -- Run test under cursor
        vim.keymap.set("n", "<leader>mtc", function()
            local line = vim.fn.line(".")
            vim.cmd("terminal mix test --line " .. line)
        end, { buffer = true, desc = "Mix Test Current Line" })

        -- Phoenix framework commands (if using Phoenix)
        vim.keymap.set("n", "<leader>ps", function()
            vim.cmd("terminal mix phx.server")
        end, { buffer = true, desc = "Phoenix Server" })

        vim.keymap.set("n", "<leader>pr", function()
            vim.cmd("terminal mix phx.routes")
        end, { buffer = true, desc = "Phoenix Routes" })

        vim.keymap.set("n", "<leader>pg", function()
            vim.cmd("terminal mix phx.gen.html")
        end, { buffer = true, desc = "Phoenix Generate" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})


-- CSS specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "css", "scss", "less", "sass" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })

        -- Format document
        vim.keymap.set("n", "<leader>cf", function()
            vim.lsp.buf.format({ async = true })
        end, { buffer = true, desc = "Format CSS" })
    end,
})

-- Tailwind CSS specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "tailwind", "css", "scss", "javascriptreact", "typescriptreact", "html", "php" },
    callback = function()
        -- Tailwind class sorting
        vim.keymap.set("n", "<leader>ts", function()
            vim.cmd("!tailwindcss-class-sort %")
        end, { buffer = true, desc = "Sort Tailwind Classes" })

        -- Show Tailwind documentation
        vim.keymap.set("n", "<leader>td", function()
            vim.lsp.buf.hover()
        end, { buffer = true, desc = "Tailwind Docs" })
    end,
})


-- Assembly specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "asm", "assembly", "nasm", "masm", "gas" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Build and run assembly
        vim.keymap.set("n", "<leader>ab", function()
            local file = vim.fn.expand("%:r")
            local ext = vim.fn.expand("%:e")

            if ext == "asm" or ext == "s" then
                -- Assemble with nasm
                vim.cmd("terminal nasm -f elf64 " ..
                    vim.fn.expand("%") .. " -o " .. file .. ".o && ld " .. file .. ".o -o " .. file)
            elseif ext == "nasm" then
                vim.cmd("terminal nasm -f elf64 " ..
                    vim.fn.expand("%") .. " -o " .. file .. ".o && ld " .. file .. ".o -o " .. file)
            else
                vim.notify("Unknown assembly file type", "warn")
            end
        end, { buffer = true, desc = "Build Assembly" })

        vim.keymap.set("n", "<leader>ar", function()
            local file = vim.fn.expand("%:r")
            vim.cmd("terminal ./" .. file)
        end, { buffer = true, desc = "Run Assembly" })

        vim.keymap.set("n", "<leader>ad", function()
            local file = vim.fn.expand("%:r")
            vim.cmd("terminal gdb ./" .. file)
        end, { buffer = true, desc = "Debug Assembly" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})


-- SQL specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "sql" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Execute SQL queries
        vim.keymap.set("n", "<leader>se", function()
            -- Execute current query
            vim.cmd(":DBExecRange")
        end, { buffer = true, desc = "Execute SQL" })

        vim.keymap.set("v", "<leader>se", function()
            -- Execute selected query
            vim.cmd(":DBExecRange")
        end, { buffer = true, desc = "Execute Selected SQL" })

        -- Connect to database
        vim.keymap.set("n", "<leader>sc", function()
            vim.ui.input({ prompt = "Connection string: " }, function(input)
                if input then
                    vim.cmd("DB " .. input)
                end
            end)
        end, { buffer = true, desc = "Connect to Database" })

        -- Show table schema
        vim.keymap.set("n", "<leader>ss", function()
            local word = vim.fn.expand("<cword>")
            vim.cmd("DBUIExec " .. word)
        end, { buffer = true, desc = "Show Schema" })

        -- Format SQL
        vim.keymap.set("n", "<leader>sf", function()
            vim.lsp.buf.format({ async = true })
        end, { buffer = true, desc = "Format SQL" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})

-- Markdown specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "markdown", "md", "mdown", "mkd", "mkdn" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })

        -- Table formatting
        vim.keymap.set("n", "<leader>tf", function()
            -- Format markdown table
            vim.cmd("normal gqip")
        end, { buffer = true, desc = "Format Table" })

        -- Toggle todo items
        vim.keymap.set("n", "<leader>tx", function()
            -- Toggle checkbox
            local line = vim.fn.getline(".")
            if line:match("- %[ \\]") then
                vim.fn.setline(".", line:gsub("- %[ \\]", "- [x]"))
            elseif line:match("- %[x\\]") then
                vim.fn.setline(".", line:gsub("- %[x\\]", "- [ ]"))
            end
        end, { buffer = true, desc = "Toggle Todo" })

        -- Go to previous/next heading
        vim.keymap.set("n", "[[", function()
            vim.cmd("normal ?^#\\+\\s")
        end, { buffer = true, desc = "Previous Heading" })

        vim.keymap.set("n", "]]", function()
            vim.cmd("normal /^#\\+\\s")
        end, { buffer = true, desc = "Next Heading" })

        -- Increase/Decrease heading level
        vim.keymap.set("n", "<leader>hh", function()
            local line = vim.fn.getline(".")
            local new_line = line:gsub("^#+", function(match)
                return match .. "#"
            end)
            vim.fn.setline(".", new_line)
        end, { buffer = true, desc = "Increase Heading" })

        vim.keymap.set("n", "<leader>hl", function()
            local line = vim.fn.getline(".")
            local new_line = line:gsub("^#+", function(match)
                if #match > 1 then
                    return match:sub(1, -2)
                end
                return match
            end)
            vim.fn.setline(".", new_line)
        end, { buffer = true, desc = "Decrease Heading" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})

-- JSON/YAML/TOML specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "json", "jsonc", "yaml", "yml", "toml" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Format document
        vim.keymap.set("n", "<leader>ff", function()
            vim.lsp.buf.format({ async = true })
        end, { buffer = true, desc = "Format File" })

        -- Validate JSON
        vim.keymap.set("n", "<leader>jv", function()
            vim.cmd("%!jq .")
        end, { buffer = true, desc = "Validate JSON" })

        -- Pretty print JSON
        vim.keymap.set("n", "<leader>jp", function()
            vim.cmd("%!jq '.'")
        end, { buffer = true, desc = "Pretty Print JSON" })

        -- Minify JSON
        vim.keymap.set("n", "<leader>jm", function()
            vim.cmd("%!jq -c '.'")
        end, { buffer = true, desc = "Minify JSON" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})

-- Bash/Shell specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "sh", "bash", "zsh", "ksh" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Run script
        vim.keymap.set("n", "<leader>br", function()
            local file = vim.fn.expand("%")
            vim.cmd("terminal bash " .. file)
        end, { buffer = true, desc = "Run Bash Script" })

        -- Run with arguments
        vim.keymap.set("n", "<leader>ba", function()
            local file = vim.fn.expand("%")
            local args = vim.fn.input("Arguments: ")
            vim.cmd("terminal bash " .. file .. " " .. args)
        end, { buffer = true, desc = "Run with Arguments" })

        -- Check syntax
        vim.keymap.set("n", "<leader>bc", function()
            vim.cmd("terminal bash -n " .. vim.fn.expand("%"))
        end, { buffer = true, desc = "Check Syntax" })

        -- Shellcheck current file
        vim.keymap.set("n", "<leader>bs", function()
            vim.cmd("terminal shellcheck " .. vim.fn.expand("%"))
        end, { buffer = true, desc = "Run ShellCheck" })

        -- Format document
        vim.keymap.set("n", "<leader>ff", function()
            vim.lsp.buf.format({ async = true })
        end, { buffer = true, desc = "Format Script" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})

-- Dockerfile specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "dockerfile" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Docker build commands
        vim.keymap.set("n", "<leader>db", function()
            vim.cmd("terminal docker build -t " .. vim.fn.input("Image name: ") .. " .")
        end, { buffer = true, desc = "Docker Build" })

        vim.keymap.set("n", "<leader>dr", function()
            local image = vim.fn.input("Image name: ")
            vim.cmd("terminal docker run -it " .. image)
        end, { buffer = true, desc = "Docker Run" })

        vim.keymap.set("n", "<leader>dp", function()
            vim.cmd("terminal docker ps -a")
        end, { buffer = true, desc = "Docker PS" })

        vim.keymap.set("n", "<leader>di", function()
            vim.cmd("terminal docker images")
        end, { buffer = true, desc = "Docker Images" })

        vim.keymap.set("n", "<leader>dc", function()
            local container = vim.fn.input("Container ID/Name: ")
            vim.cmd("terminal docker exec -it " .. container .. " /bin/sh")
        end, { buffer = true, desc = "Docker Exec" })

        vim.keymap.set("n", "<leader>dl", function()
            local container = vim.fn.input("Container ID/Name: ")
            vim.cmd("terminal docker logs " .. container)
        end, { buffer = true, desc = "Docker Logs" })

        vim.keymap.set("n", "<leader>drm", function()
            local container = vim.fn.input("Container ID/Name: ")
            vim.cmd("terminal docker rm " .. container)
        end, { buffer = true, desc = "Docker Remove Container" })

        vim.keymap.set("n", "<leader>drmi", function()
            local image = vim.fn.input("Image name: ")
            vim.cmd("terminal docker rmi " .. image)
        end, { buffer = true, desc = "Docker Remove Image" })

        -- Docker Compose commands
        vim.keymap.set("n", "<leader>dcu", function()
            vim.cmd("terminal docker-compose up -d")
        end, { buffer = true, desc = "Docker Compose Up" })

        vim.keymap.set("n", "<leader>dcd", function()
            vim.cmd("terminal docker-compose down")
        end, { buffer = true, desc = "Docker Compose Down" })

        vim.keymap.set("n", "<leader>dcl", function()
            vim.cmd("terminal docker-compose logs -f")
        end, { buffer = true, desc = "Docker Compose Logs" })

        vim.keymap.set("n", "<leader>dcb", function()
            vim.cmd("terminal docker-compose build")
        end, { buffer = true, desc = "Docker Compose Build" })

        vim.keymap.set("n", "<leader>dcr", function()
            vim.cmd("terminal docker-compose restart")
        end, { buffer = true, desc = "Docker Compose Restart" })

        vim.keymap.set("n", "<leader>dcps", function()
            vim.cmd("terminal docker-compose ps")
        end, { buffer = true, desc = "Docker Compose PS" })

        -- Format Dockerfile
        vim.keymap.set("n", "<leader>ff", function()
            vim.lsp.buf.format({ async = true })
        end, { buffer = true, desc = "Format Dockerfile" })

        -- Run hadolint
        vim.keymap.set("n", "<leader>dh", function()
            vim.cmd("terminal hadolint " .. vim.fn.expand("%"))
        end, { buffer = true, desc = "Run Hadolint" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})

-- React specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "javascriptreact", "typescriptreact", "jsx", "tsx" },
    callback = function()
        -- Open component file quickly
        vim.keymap.set("n", "<leader>go", function()
            local word = vim.fn.expand("<cword>")
            vim.cmd("find " .. word .. ".jsx")
        end, { buffer = true, desc = "Go to Component" })

        -- Rename component and file
        vim.keymap.set("n", "<leader>rc", function()
            local old_name = vim.fn.expand("%:t:r")
            local new_name = vim.fn.input("New component name: ", old_name)
            if new_name and new_name ~= "" then
                -- Rename in file
                vim.cmd("%s/" .. old_name .. "/" .. new_name .. "/g")
                -- Rename file
                local new_file = new_name .. "." .. vim.fn.expand("%:e")
                vim.cmd("saveas! " .. new_file)
                vim.cmd("!rm " .. vim.fn.expand("%"))
            end
        end, { buffer = true, desc = "Rename Component" })

        -- Extract to new component
        vim.keymap.set("v", "<leader>ex", function()
            local selected = vim.fn.getreg('"')
            local comp_name = vim.fn.input("Component name: ")
            if comp_name and comp_name ~= "" then
                -- Create new component file
                local comp_content = [[import React from 'react';

const ]] .. comp_name .. [[ = () => {
  return (
    ]] .. selected .. [[
  );
};

export default ]] .. comp_name .. [[;
]]
                vim.cmd("new " .. comp_name .. ".jsx")
                vim.cmd("normal i" .. comp_content)
                vim.cmd("write")
                vim.cmd("bdelete")
                -- Replace selection with component import
                vim.cmd("normal i<" .. comp_name .. " />")
            end
        end, { buffer = true, desc = "Extract to Component" })
    end,
})

-- Vue specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "vue" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { buffer = true, desc = "Go to Implementation" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = true, desc = "Rename Symbol" })
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = true, desc = "Code Actions" })

        -- Type information
        vim.keymap.set("n", "<leader>tt", vim.lsp.buf.type_definition, { buffer = true, desc = "Type Definition" })

        -- Organize imports
        vim.keymap.set("n", "<leader>oi", function()
            vim.lsp.buf.code_action({ context = { only = { "source.organizeImports" } } })
        end, { buffer = true, desc = "Organize Imports" })

        -- Format document
        vim.keymap.set("n", "<leader>ff", function()
            vim.lsp.buf.format({ async = true })
        end, { buffer = true, desc = "Format Vue File" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})


-- Blade specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "blade", "blade.php" },
    callback = function()
        -- LSP keymaps
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })

        -- Format Blade file
        vim.keymap.set("n", "<leader>bf", function()
            vim.lsp.buf.format({ async = true })
        end, { buffer = true, desc = "Format Blade" })

        -- Go to layout/component
        vim.keymap.set("n", "<leader>gl", function()
            local word = vim.fn.expand("<cword>")
            -- Try to find layout or component
            vim.cmd("find resources/views/layouts/" .. word .. ".blade.php")
        end, { buffer = true, desc = "Go to Layout" })

        -- Extract to component
        vim.keymap.set("v", "<leader>ec", function()
            local selected = vim.fn.getreg('"')
            local comp_name = vim.fn.input("Component name: ")
            if comp_name and comp_name ~= "" then
                -- Create component file
                local comp_content = [[<div>
  ]] .. selected .. [[
</div>]]
                vim.cmd("new resources/views/components/" .. comp_name .. ".blade.php")
                vim.cmd("normal i" .. comp_content)
                vim.cmd("write")
                vim.cmd("bdelete")
                -- Replace selection with component
                vim.cmd("normal i<x-" .. comp_name .. "></x-" .. comp_name .. ">")
            end
        end, { buffer = true, desc = "Extract to Component" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})

-- Makefile specific keymaps
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "make", "makefile", "mk" },
    callback = function()
        -- LSP keymaps (if make_ls is available)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = true, desc = "Go to Definition" })
        vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = true, desc = "Find References" })
        vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = true, desc = "Hover Documentation" })

        -- Build current Makefile
        vim.keymap.set("n", "<leader>mk", function()
            vim.cmd("terminal make")
        end, { buffer = true, desc = "Make Build" })

        -- Build specific target
        vim.keymap.set("n", "<leader>mt", function()
            local target = vim.fn.input("Target: ")
            if target and target ~= "" then
                vim.cmd("terminal make " .. target)
            end
        end, { buffer = true, desc = "Make Target" })

        -- Clean build
        vim.keymap.set("n", "<leader>mc", function()
            vim.cmd("terminal make clean")
        end, { buffer = true, desc = "Make Clean" })

        -- Show available targets
        vim.keymap.set("n", "<leader>ml", function()
            vim.cmd("terminal make -qp | grep -E '^[a-zA-Z0-9_-]+:' | cut -d: -f1 | sort -u")
        end, { buffer = true, desc = "List Targets" })

        -- Run with specific jobs count
        vim.keymap.set("n", "<leader>mj", function()
            local jobs = vim.fn.input("Number of jobs: ", "4")
            vim.cmd("terminal make -j" .. jobs)
        end, { buffer = true, desc = "Make with Jobs" })

        -- Debug build (with verbose output)
        vim.keymap.set("n", "<leader>md", function()
            vim.cmd("terminal make -d")
        end, { buffer = true, desc = "Make Debug" })

        -- Format Makefile
        vim.keymap.set("n", "<leader>mf", function()
            vim.lsp.buf.format({ async = true })
        end, { buffer = true, desc = "Format Makefile" })

        -- Go to previous/next diagnostic
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { buffer = true, desc = "Previous Diagnostic" })
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { buffer = true, desc = "Next Diagnostic" })
    end,
})
