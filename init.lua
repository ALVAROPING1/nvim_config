-- This file simply bootstraps the installation of Lazy.nvim and then calls other files for execution
-- This file doesn't necessarily need to be touched, BE CAUTIOUS editing this file and proceed at your own risk.
local lazypath = vim.env.LAZY or vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.env.LAZY or (vim.uv or vim.loop).fs_stat(lazypath)) then
    local result = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { ("Error cloning lazy.nvim:\n%s\n"):format(result), "ErrorMsg" },
            { "Press any key to exit...",                        "MoreMsg" },
        }, true, {})
        vim.fn.getchar()
        vim.cmd.quit()
    end
end
vim.opt.rtp:prepend(lazypath)

-- Validate that lazy is available
if not pcall(require, "lazy") then
    vim.api.nvim_echo({
        { ("Unable to load lazy from: %s\n"):format(lazypath), "ErrorMsg" },
        { "Press any key to exit...",                          "MoreMsg" },
    }, true, {})
    vim.fn.getchar()
    vim.cmd.quit()
end

local fd = assert(io.open("/etc/os-release"), "r")
vim.g.is_nixos = fd:read("*a"):match("nixos")
fd:close()
require("lazy_setup")
require("polish")
