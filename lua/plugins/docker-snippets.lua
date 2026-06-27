return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            ls.add_snippets("dockerfile", {

                s("from", {
                    t("FROM "), i(1, "ubuntu:22.04"),
                    t(" AS "), i(2, "builder"),
                }),

                s("run", {
                    t("RUN "), i(1, "apt-get update && apt-get install -y"),
                }),

                s("copy", {
                    t("COPY "), i(1, "."), t(" "), i(2, "/app"),
                }),

                s("add", {
                    t("ADD "), i(1, "file.tar.gz"), t(" "), i(2, "/tmp"),
                }),

                s("workdir", {
                    t("WORKDIR "), i(1, "/app"),
                }),

                s("cmd", {
                    t('CMD ["'), i(1, "node"),
                    t('", "'), i(2, "app.js"),
                    t('"]'),
                }),

                s("entrypoint", {
                    t('ENTRYPOINT ["'), i(1, "/usr/bin/app"), t('"]'),
                }),

                s("expose", {
                    t("EXPOSE "), i(1, "8080"),
                }),

                s("env", {
                    t("ENV "), i(1, "NODE_ENV"),
                    t("="), i(2, "production"),
                }),

                s("arg", {
                    t("ARG "), i(1, "VERSION"),
                    t("="), i(2, "latest"),
                }),

                s("label", {
                    t("LABEL "), i(1, "maintainer"),
                    t("="), i(2, "email@example.com"),
                }),

                s("volume", {
                    t('VOLUME ["'), i(1, "/data"), t('"]'),
                }),

                s("user", {
                    t("USER "), i(1, "node"),
                }),

                s("healthcheck", {
                    t("HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 "),
                    t("CMD "), i(1, "curl -f http://localhost/ || exit 1"),
                }),

                s("multistage", {
                    t("# Build stage"),
                    t({ "", "FROM " }), i(1, "golang:1.20-alpine"),
                    t(" AS builder"),
                    t({ "", "WORKDIR /app" }),
                    t({ "", "COPY go.mod go.sum ./" }),
                    t({ "", "RUN go mod download" }),
                    t({ "", "COPY . ." }),
                    t({ "", "RUN go build -o myapp ." }),

                    t({ "", "", "# Runtime stage" }),
                    t({ "", "FROM " }), i(2, "alpine:latest"),
                    t({ "", "WORKDIR /root/" }),
                    t({ "", "COPY --from=builder /app/myapp ." }),
                    t({ "", "EXPOSE 8080" }),
                    t({ "", 'CMD ["./myapp"]' }),
                }),

                s("node", {
                    t({ "FROM node:18-alpine AS builder",
                        "WORKDIR /app",
                        "COPY package*.json ./",
                        "RUN npm ci --only=production",
                        "COPY . .",
                        "RUN npm run build",
                        "",
                        "FROM node:18-alpine",
                        "WORKDIR /app",
                        "COPY --from=builder /app/node_modules ./node_modules",
                        "COPY --from=builder /app/dist ./dist",
                        "COPY --from=builder /app/package*.json ./",
                        "EXPOSE 3000",
                        'CMD ["node", "dist/index.js"]' }),
                }),

                s("python", {
                    t({ "FROM python:3.11-slim",
                        "WORKDIR /app",
                        "COPY requirements.txt .",
                        "RUN pip install --no-cache-dir -r requirements.txt",
                        "COPY . .",
                        "EXPOSE 8000",
                        'CMD ["python", "app.py"]' }),
                }),

                s("nginx", {
                    t({ "FROM nginx:alpine",
                        "COPY nginx.conf /etc/nginx/nginx.conf",
                        "COPY ./html /usr/share/nginx/html",
                        "EXPOSE 80",
                        'CMD ["nginx", "-g", "daemon off;"]' }),
                }),

            })
        end,
    },
}
