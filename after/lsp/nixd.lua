-- Config for the nixd (nix) language server
---@diagnostic disable: missing-fields
---@type vim.lsp.Config
return {
    ---@module "lspconfig"
    ---@type lspconfig.settings.nixd
    settings = {
        nixd = {
            options = {
                nixos = { expr = "(builtins.getFlake (toString ./.)).nixosConfigurations.nixos.options" },
            },
        },
    },
}
