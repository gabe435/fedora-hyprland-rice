-- ~/.config/hypr/hyprland.lua — Catppuccin Mocha rice (Etapa 2b, 2026-11-27)
-- Cada assunto fica num módulo em ~/.config/hypr/conf/
-- Lista de atalhos: ~/Documents/Atalhos-Hyprland.md  (ou Super + F1)

local dir = os.getenv("HOME") .. "/.config/hypr/"
package.path = dir .. "?.lua;" .. package.path

require("conf.colors")
require("conf.look")
require("conf.input")
require("conf.binds")
require("conf.rules")
require("conf.autostart")
require("conf.gaming")
