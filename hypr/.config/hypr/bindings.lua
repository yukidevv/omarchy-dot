-- 旧 bindings.conf からの移植分だけを書く。
-- 旧 conf に並んでいたターミナル／ブラウザ／ファイルマネージャ等の割り当ては
-- 全部 Omarchy デフォルトと同一だったので移植しない（デフォルトに任せる）。
-- SUPER + SHIFT + M (Spotify) も v4 ではデフォルトに入ったので不要。

-- スクリーンショットを SUPER + SHIFT + S に置く。
-- v4 デフォルトでは Google Maps の Web アプリが入っているので bind ではなく
-- rebind で置き換える。
o.rebind("SUPER + SHIFT + S", "Screenshot", "omarchy-capture-screenshot")
