-- デフォルトから変える分だけを書く。それ以外は Omarchy デフォルトのまま。
-- See https://wiki.hypr.land/Configuring/Basics/Variables/#input
hl.config({
  input = {
    kb_layout = "us",

    kb_options = "ctrl:nocaps",

    -- キーリピート
    repeat_rate = 40,
    repeat_delay = 600,

    -- 起動時 numlock オン
    numlock_by_default = true,

    touchpad = {
      -- スクロール速度
      scroll_factor = 0.4,
    },
  },
})

-- ターミナルでのタッチパッドスクロール速度
o.window("(Alacritty|kitty)", { scroll_touchpad = 1.5 })
o.window("com.mitchellh.ghostty", { scroll_touchpad = 0.2 })
