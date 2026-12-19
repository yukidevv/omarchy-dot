-- 旧 monitors.conf の有効行と同じ内容（v4 デフォルトと同一）。
-- hyprland.lua が require("hypr.monitors") するので、ファイル自体がないと
-- configerrors になる。デフォルト任せでも実体は置く。
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
hl.env("GDK_SCALE", "2")
