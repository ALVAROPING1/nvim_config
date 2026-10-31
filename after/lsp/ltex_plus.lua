-- Config for the ltex-plus (language/grammar) language server

local words = {}
for i = 1, 1000 do
    words[i] = "Dummy" .. i - 1
end
vim.list_extend(words, { "Dummies" })

---@diagnostic disable: missing-fields
---@type vim.lsp.Config
return {
    filetypes = { "tex", "latex", "typst" },
    ---@module "lspconfig"
    ---@type lspconfig.settings.ltex
    settings = {
        ltex = {
            language = "es",
            additionalRules = { motherTongue = "es" },
            completionEnabled = true,
            dictionary = { es = words },
        },
    },
}
