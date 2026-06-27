return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            -- Blade snippets
            ls.add_snippets("blade", {
                -- Layout template
                s("layout", {
                    t({ "<!DOCTYPE html>", "<html lang=\"{{ str_replace('_', '-', app()->getLocale()) }}\">", "<head>",
                        "    <meta charset=\"utf-8\">",
                        "    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">",
                        "    <title>{{ $title ?? config('app.name', 'Laravel') }}</title>",
                        "    @vite(['resources/css/app.css', 'resources/js/app.js'])", "</head>", "<body>",
                        "    @include('layouts.navigation')", "    ", "    <main>", "        @yield('content')",
                        "    </main>", "</body>", "</html>" }),
                }),

                -- Section with yield
                s("section", {
                    t("@section('"), i(1, "content"), t("')", "    "), i(2), t({ "", "@endsection" }),
                }),

                -- Yield
                s("yield", {
                    t("@yield('"), i(1, "content"), t("')"),
                }),

                -- Extends layout
                s("extends", {
                    t("@extends('"), i(1, "layouts.app"), t("')"),
                }),

                -- Include
                s("include", {
                    t("@include('"), i(1, "components.alert"), t("')"),
                }),

                -- If statement
                s("if", {
                    t("@if("), i(1, "condition"), t(")", "    "), i(2), t({ "", "@endif" }),
                }),

                -- If else
                s("ifelse", {
                    t("@if("), i(1, "condition"), t(")", "    "), i(2), t({ "", "@else", "    " }), i(3), t({ "",
                    "@endif" }),
                }),

                -- Unless
                s("unless", {
                    t("@unless("), i(1, "condition"), t(")", "    "), i(2), t({ "", "@endunless" }),
                }),

                -- Foreach loop
                s("foreach", {
                    t("@foreach($"), i(1, "items"), t(" as $"), i(2, "item"), t(")", "    "), i(3), t({ "", "@endforeach" }),
                }),

                -- Forelse loop
                s("forelse", {
                    t("@forelse($"), i(1, "items"), t(" as $"), i(2, "item"), t(")", "    "), i(3), t({ "", "@empty",
                    "    " }), i(4), t({ "", "@endforelse" }),
                }),

                -- For loop
                s("for", {
                    t("@for($"), i(1, "i = 0"), t("; $"), i(1), t(" < "), i(2, "10"), t("; $"), i(1), t("++)", "    "), i(3),
                    t({ "", "@endfor" }),
                }),

                -- While loop
                s("while", {
                    t("@while("), i(1, "condition"), t(")", "    "), i(2), t({ "", "@endwhile" }),
                }),

                -- PHP block
                s("php", {
                    t("@php", "    "), i(1), t({ "", "@endphp" }),
                }),

                -- Component
                s("component", {
                    t("<x-"), i(1, "component-name"), t(" />"),
                }),

                -- Component with props
                s("component-props", {
                    t("<x-"), i(1, "component-name"), t(" :"), i(2, "prop"), t("=\"$"), i(3, "value"), t("\" />"),
                }),

                -- CSRF
                s("csrf", {
                    t("@csrf"),
                }),

                -- Method
                s("method", {
                    t("@method('"), i(1, "PUT"), t("')"),
                }),

                -- Errors
                s("errors", {
                    t("@error('"), i(1, "field"), t("')", "    <div class=\"text-red-500\">{{ $message }}</div>",
                    "@enderror"),
                }),

                -- Old value
                s("old", {
                    t("old('"), i(1, "field"), t("')"),
                }),

                -- Auth checks
                s("auth", {
                    t("@auth", "    "), i(1), t({ "", "@endauth" }),
                }),

                s("guest", {
                    t("@guest", "    "), i(1), t({ "", "@endguest" }),
                }),

                -- Can
                s("can", {
                    t("@can('"), i(1, "permission"), t("')", "    "), i(2), t({ "", "@endcan" }),
                }),

                -- Cannot
                s("cannot", {
                    t("@cannot('"), i(1, "permission"), t("')", "    "), i(2), t({ "", "@endcannot" }),
                }),

                -- Push/Stack
                s("push", {
                    t("@push('"), i(1, "scripts"), t("')", "    "), i(2), t({ "", "@endpush" }),
                }),

                s("stack", {
                    t("@stack('"), i(1, "scripts"), t("')"),
                }),

                -- Prepend
                s("prepend", {
                    t("@prepend('"), i(1, "scripts"), t("')", "    "), i(2), t({ "", "@endprepend" }),
                }),

                -- Once
                s("once", {
                    t("@once", "    "), i(1), t({ "", "@endonce" }),
                }),

                -- Production check
                s("production", {
                    t("@production", "    "), i(1), t({ "", "@endproduction" }),
                }),

                -- Verbose environment check
                s("env", {
                    t("@env('"), i(1, "local"), t("')", "    "), i(2), t({ "", "@endenv" }),
                }),

                -- Class conditional
                s("class", {
                    t("@class(['"), i(1, "class-name"), t("' => true, '"), i(2, "other-class"), t("' => $condition])"),
                }),

                -- Style conditional
                s("style", {
                    t("@style(['"), i(1, "color: red"), t("' => $error, '"), i(2, "color: green"), t("' => $success])"),
                }),

                -- Selected
                s("selected", {
                    t("@selected($"), i(1, "value"), t(" == '"), i(2, "option"), t("')"),
                }),

                -- Checked
                s("checked", {
                    t("@checked($"), i(1, "value"), t(" == '"), i(2, "option"), t("')"),
                }),

                -- Disabled
                s("disabled", {
                    t("@disabled($"), i(1, "condition"), t(")"),
                }),

                -- Readonly
                s("readonly", {
                    t("@readonly($"), i(1, "condition"), t(")"),
                }),

                -- Required
                s("required", {
                    t("@required($"), i(1, "condition"), t(")"),
                }),

                -- Vite
                s("vite", {
                    t("@vite(['resources/css/app.css', 'resources/js/app.js'])"),
                }),

                -- Vite React
                s("vite-react", {
                    t("@viteReactRefresh"),
                }),
            })
        end,
    },
}
