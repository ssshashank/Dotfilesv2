-- Companion cat bridge: reacts to LSP diagnostics in realtime.
-- See ~/Documents/Projects/Companion/integrations/nvim/lua/companion.lua
vim.opt.rtp:append(vim.fn.expand("~/Documents/Projects/Companion/integrations/nvim"))
require("companion")
