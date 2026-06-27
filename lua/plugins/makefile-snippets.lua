return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            ls.add_snippets("make", {

                s("target", {
                    t(""), i(1, "target"), t(":\n\t"), i(2),
                    t("\n"), i(0),
                }),

                s("variable", {
                    t(""), i(1, "VAR"), t(" = "), i(2),
                    t("\n"), i(0),
                }),

                s("ifeq", {
                    t("ifeq ($("), i(1, "VAR"), t("), "), i(2, "value"), t(")"),
                    t("\n\t"), i(3),
                    t("\nendif"),
                }),

                s("ifneq", {
                    t("ifneq ($("), i(1, "VAR"), t("), "), i(2, "value"), t(")"),
                    t("\n\t"), i(3),
                    t("\nendif"),
                }),

                s("ifdef", {
                    t("ifdef "), i(1, "VAR"),
                    t("\n\t"), i(2),
                    t("\nendif"),
                }),

                s("foreach", {
                    t("$(foreach "), i(1, "var"), t(", "), i(2, "list"), t(", "), i(3, "text"), t(")"),
                }),

                s("call", {
                    t("$(call "), i(1, "function"), t(", "), i(2, "param1"), t(", "), i(3, "param2"), t(")"),
                }),

                -- C Makefile template
                s("cc", {
                    t({
                        "CC = gcc",
                        "CFLAGS = -Wall -Wextra -O2",
                        "LDFLAGS =",
                        "",
                        "TARGET = "
                    }), i(1, "program"), t({
                    "",
                    "SRCS = "
                }), i(2, "main.c"), t({
                    "",
                    "OBJS = $(SRCS:.c=.o)",
                    "",
                    "all: $(TARGET)",
                    "",
                    "$(TARGET): $(OBJS)",
                    "\t$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)",
                    "",
                    "%.o: %.c",
                    "\t$(CC) $(CFLAGS) -c $< -o $@",
                    "",
                    "clean:",
                    "\trm -f $(OBJS) $(TARGET)",
                    "",
                    "run: $(TARGET)",
                    "\t./$(TARGET)",
                    "",
                    ".PHONY: all clean run"
                }),
                }),

                -- C++ Makefile
                s("cxx", {
                    t({
                        "CXX = g++",
                        "CXXFLAGS = -Wall -Wextra -O2 -std=c++17",
                        "",
                        "TARGET = "
                    }), i(1, "program"), t({
                    "",
                    "SRCS = "
                }), i(2, "main.cpp"), t({
                    "",
                    "OBJS = $(SRCS:.cpp=.o)",
                    "",
                    "all: $(TARGET)",
                    "",
                    "$(TARGET): $(OBJS)",
                    "\t$(CXX) $(CXXFLAGS) -o $@ $^",
                    "",
                    "%.o: %.cpp",
                    "\t$(CXX) $(CXXFLAGS) -c $< -o $@",
                    "",
                    "clean:",
                    "\trm -f $(OBJS) $(TARGET)",
                    "",
                    "run: $(TARGET)",
                    "\t./$(TARGET)",
                    "",
                    ".PHONY: all clean run"
                }),
                }),

                -- Go Makefile
                s("go", {
                    t({
                        "GO = go",
                        "TARGET = "
                    }), i(1, "binary"), t({
                    "",
                    "",
                    "build:",
                    "\t$(GO) build -o $(TARGET)",
                    "",
                    "test:",
                    "\t$(GO) test ./...",
                    "",
                    "clean:",
                    "\trm -f $(TARGET)",
                    "",
                    "run:",
                    "\t$(GO) run .",
                    "",
                    ".PHONY: build test clean run"
                }),
                }),

                -- Rust Makefile
                s("rust", {
                    t({
                        "CARGO = cargo",
                        "",
                        "build:",
                        "\t$(CARGO) build --release",
                        "",
                        "test:",
                        "\t$(CARGO) test",
                        "",
                        "run:",
                        "\t$(CARGO) run --release",
                        "",
                        "clean:",
                        "\t$(CARGO) clean",
                        "",
                        ".PHONY: build test run clean"
                    }),
                }),

                -- Python Makefile
                s("python", {
                    t({
                        "PYTHON = python3",
                        "VENV = venv",
                        "",
                        "venv:",
                        "\t$(PYTHON) -m venv $(VENV)",
                        "",
                        "install: venv",
                        "\t$(VENV)/bin/pip install -r requirements.txt",
                        "",
                        "test:",
                        "\t$(VENV)/bin/pytest",
                        "",
                        "run:",
                        "\t$(VENV)/bin/python app.py",
                        "",
                        "clean:",
                        "\trm -rf $(VENV)",
                        "",
                        ".PHONY: venv install test run clean"
                    }),
                }),

                -- Help
                s("help", {
                    t({
                        "help:",
                        "\t@echo 'Available targets:'",
                        "\t@echo '  build'",
                        "\t@echo '  clean'",
                        "\t@echo '  run'",
                        "\t@echo '  test'",
                        "",
                        ".PHONY: help"
                    }),
                }),

            })
        end,
    },
}
