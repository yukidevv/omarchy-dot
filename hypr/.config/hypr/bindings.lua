-- 旧 bindings.conf からの移植分だけを書く。
-- 旧 conf に並んでいたターミナル／ブラウザ／ファイルマネージャ等の割り当ては
-- 全部 Omarchy デフォルトと同一だったので移植しない（デフォルトに任せる）。
-- SUPER + SHIFT + M (Spotify) は v4 デフォルトにあるはずだが、smooth では
-- { omarchy = "spotify" } のバインドが登録されなかった（hyprctl binds に
-- 出てこない）ので、ネイティブ版を直接起動するバインドを自前で足す。

-- スクリーンショットを SUPER + SHIFT + S に置く。
-- v4 デフォルトでは Google Maps の Web アプリが入っているので bind ではなく
-- rebind で置き換える。
o.rebind("SUPER + SHIFT + S", "Screenshot", "omarchy-capture-screenshot")

-- Spotify（ネイティブ版を起動）
o.bind("SUPER + SHIFT + M", "Music", "spotify")
