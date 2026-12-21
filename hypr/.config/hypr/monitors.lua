-- 内容はデフォルトと同一だが、hyprland.lua が
-- require("hypr.monitors") するので実体を置く（ないと configerrors になる）。
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
hl.env("GDK_SCALE", "2")
