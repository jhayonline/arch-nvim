return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            local ls = require("luasnip")
            local s = ls.snippet
            local t = ls.text_node
            local i = ls.insert_node

            ls.add_snippets("vue", {

                -- Vue 3 Composition API
                s("vue3", {
                    t({ "<template>", "  <div>" }),
                    t({ "", "    " }), i(1),
                    t({ "", "  </div>", "</template>", "", "<script setup>", "import { ref, onMounted } from 'vue'", "" }),
                    t("// state"),
                    t({ "", "const " }), i(2, "count"), t(" = ref(0)"),

                    t({ "", "", "// methods", "const " }), i(3, "increment"), t(" = () => {"),
                    t({ "", "  " }), i(2), t(".value++"),
                    t({ "", "}", "", "onMounted(() => {" }),
                    t({ "", "  console.log('mounted')" }),
                    t({ "", "})", "", "</script>", "", "<style scoped>", "  " }),
                    i(4),
                    t({ "", "</style>" }),
                }),

                -- Vue 3 TS
                s("vue3ts", {
                    t({ "<template>", "  <div>" }),
                    t({ "", "    " }), i(1),
                    t({ "", "  </div>", "</template>", "", "<script setup lang=\"ts\">",
                        "import { ref, onMounted } from 'vue'", "" }),

                    t("interface Props {"),
                    t({ "", "  " }), i(2, "title: string"),
                    t({ "", "}" }),

                    t({ "", "const props = defineProps<Props>()", "" }),

                    t("const "), i(3, "count"), t(" = ref<number>(0)"),

                    t({ "", "", "const " }), i(4, "increment"), t(" = (): void => {"),
                    t({ "", "  " }), i(3), t(".value++"),
                    t({ "", "}", "", "onMounted(() => {" }),
                    t({ "", "  console.log('mounted')" }),
                    t({ "", "})", "", "</script>", "", "<style scoped>", "  " }),
                    i(5),
                    t({ "", "</style>" }),
                }),

                -- v-for
                s("vfor", {
                    t('<div v-for="('),
                    i(1, "item"),
                    t(", index) in "),
                    i(2, "items"),
                    t('" :key="index">'),
                    t({ "", "  " }),
                    i(3),
                    t({ "", "</div>" }),
                }),

                -- v-if / v-else
                s("vif", {
                    t('<div v-if="'),
                    i(1, "condition"),
                    t('">'),
                    t({ "", "  " }),
                    i(2),
                    t({ "", "</div>", "<div v-else>", "  " }),
                    i(3),
                    t({ "", "</div>" }),
                }),

                -- v-model
                s("vmodel", {
                    t('<input v-model="'),
                    i(1, "value"),
                    t('" type="'),
                    i(2, "text"),
                    t('" />'),
                }),

                -- ref
                s("ref", {
                    t("const "),
                    i(1, "value"),
                    t(" = ref("),
                    i(2, "0"),
                    t(")"),
                }),

                -- computed
                s("computed", {
                    t("const "),
                    i(1, "computedValue"),
                    t(" = computed(() => {"),
                    t({ "", "  return " }),
                    i(2),
                    t({ "", "})" }),
                }),

                -- watch
                s("watch", {
                    t("watch("),
                    i(1, "source"),
                    t(", (newVal, oldVal) => {"),
                    t({ "", "  " }),
                    i(2),
                    t({ "", "})" }),
                }),

                -- composable
                s("composable", {
                    t({ "import { ref, onMounted } from 'vue'", "", "export function use" }),
                    i(1, "Feature"),
                    t("() {"),

                    t({ "", "  const data = ref(null)" }),
                    t({ "", "  const loading = ref(false)" }),

                    t({ "", "", "  const fetchData = async () => {" }),
                    t({ "", "    loading.value = true" }),
                    t({ "", "  }", "" }),

                    t({ "", "  onMounted(() => fetchData())", "", "  return { data, loading }" }),
                    t({ "", "}" }),
                }),

            })
        end,
    },
}
