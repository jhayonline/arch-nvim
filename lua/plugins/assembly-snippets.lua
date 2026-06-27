return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            -- NASM/Assembly snippets
            ls.add_snippets("asm", {

                s("hello", {
                    t({
                        "section .data",
                        "    msg db 'Hello, World!', 0xa",
                        "    len equ $ - msg",
                        "",
                        "section .text",
                        "    global _start",
                        "",
                        "_start:",
                        "    mov rax, 1          ; sys_write",
                        "    mov rdi, 1          ; stdout",
                        "    mov rsi, msg        ; message address",
                        "    mov rdx, len        ; message length",
                        "    syscall",
                        "",
                        "    mov rax, 60         ; sys_exit",
                        "    xor rdi, rdi        ; exit code 0",
                        "    syscall",
                    }),
                }),

                s("loop", {
                    t("    mov rcx, "), i(1, "10"),
                    t({ "", "loop_start:", "    ; loop body", "    " }),
                    i(2),
                    t({ "", "    loop loop_start" }),
                }),

                s("proc", {
                    t("procedure_name:"),
                    t({ "", "    push rbp", "    mov rbp, rsp", "    ; function body", "    " }),
                    i(1),
                    t({ "", "    pop rbp", "    ret" }),
                }),

                s("if", {
                    t("    cmp "), i(1, "rax"),
                    t(", "), i(2, "0"),
                    t({ "", "    je .else", "", ".if:", "    " }),
                    i(3),
                    t({ "", "    jmp .endif", "", ".else:", "    " }),
                    i(4),
                    t({ "", ".endif:" }),
                }),

                s("section", {
                    t("section ."), i(1, "text"),
                    t({ "", "    " }), i(2),
                }),

                s("extern", {
                    t("extern "), i(1, "function_name"),
                }),

                s("global", {
                    t("global "), i(1, "symbol_name"),
                }),

            })

            -- GAS (GNU Assembler) snippets
            ls.add_snippets("gas", {

                s("hello", {
                    t({
                        ".section .data",
                        "msg: .asciz \"Hello, World!\\n\"",
                        "",
                        ".section .text",
                        ".globl _start",
                        "",
                        "_start:",
                        "    movq $1, %rax          # sys_write",
                        "    movq $1, %rdi          # stdout",
                        "    movq $msg, %rsi        # message address",
                        "    movq $14, %rdx         # message length",
                        "    syscall",
                        "",
                        "    movq $60, %rax         # sys_exit",
                        "    xorq %rdi, %rdi        # exit code 0",
                        "    syscall",
                    }),
                }),

                s("loop", {
                    t("    movq $"), i(1, "10"),
                    t({ ", %rcx", "loop_start:", "    # loop body", "    " }),
                    i(2),
                    t({ "", "    loop loop_start" }),
                }),

            })
        end,
    },
}
