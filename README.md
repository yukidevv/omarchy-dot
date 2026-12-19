# omarchy-dot
omarchyのためのdotfiles管理プロジェクト
極力いじらず退屈なテーマに収束させていくのが目標

## v4 向けメモ（2026-12-19 移植案）
Omarchy v4 で Hyprland の設定が .conf から Lua に変わったので、
それに合わせて差分だけを移植した。方針は従来どおり
「デフォルトは極力いじらない／装飾しない／差分は最小限」。

### 対象（stow パッケージ）
- alacritty … そのまま（テーマ import のない固定色。背景は真っ黒 #000000）
- systemd … rclone で Google Drive マウント。user ユニットには
  network-online.target がなく After ではネットワークを待てないので、
  起動直後の失敗は Restart=on-failure（15秒間隔、5分で10回まで）で再試行。
  マウント先 ~/gdrive は ExecStartPre で作る
- tmux … そのまま
- bash … env-bootstrap（OMARCHY_PATH と PATH）だけ読み、
  default/bash/rc は読まない（Tab が menu-complete になる inputrc や
  alias・関数一式で素の bash の挙動が変わるのがうざいため）。
  あとは自分の分（PS1、EDITOR=vim、alias、nvm、HISTFILESIZE）だけ
- vim … そのまま
- uwsm … そのまま（EDITOR=vim の上書き）
- hypr … .conf 群を廃止し、Lua の上書きファイルだけにした
  - input.lua … US配列、ctrl:nocaps、リピート 40/600、numlock、
    タッチパッド scroll_factor 0.4、ターミナルのスクロール速度
    ※旧 conf の kb_options 二重書きで死んでいた compose:caps は落とした
  - bindings.lua … SUPER+SHIFT+S のスクリーンショットだけ
    （他の割り当ては全部デフォルトと同一だったので移植せず。
    Spotify の SUPER+SHIFT+M は v4 デフォルトに入ったので不要。
    SUPER+SHIFT+S は v4 デフォルトの Google Maps と被るので rebind で置換）
  - monitors.lua … 旧 monitors.conf の有効行（preferred/auto/GDK_SCALE=2）
    そのまま。v4 デフォルトと同一だが、hyprland.lua が
    require("hypr.monitors") するので実体がないと configerrors になる
    （2026-12-19 smooth 復旧で実際に踏んだ）。既存の実ファイルがある
    マシンでは、stow 前に退避してからリンクに置き換える

### stow しないもの（v4 で置き場がなくなった／変えたもの）
- hyprland.conf … v4 は hyprland.lua が本体。被せない
- hypridle.conf … ロック／スクリーンセーバーの時間は
  ~/.config/omarchy/shell.json の idle に移った。ファイルごと被せると
  バーやドックの設定まで潰すので、stow せず手で2値だけ変える:
  "idle": { "screensaver": 300, "lock": 600 }
  （screensaver 5分、ロックはアイドル開始から10分。旧 hypridle の
  300秒＋スクリーンセーバー後の約300秒を v4 の数え方に直したもの）
- waybar … v4 で廃止（独自シェルに置き換え）。旧設定の差分は
  「トレイの drawer を消して Mozc を隠れないようにする」だけだったので
  移植するものなし
- fcitx5 の起動 … 旧 hyprland.conf の exec-once は不要になった。
  v4 は XDG autostart で fcitx5 が上がり、Mozc も Omarchy 側の
  入力メソッド設定にプリセットがある
- looknfeel.lua / autostart.lua … hyprland.lua が require するが
  自分の差分はないので stow しない。ない場合はテンプレートを置く:
  `cp /usr/share/omarchy/config/hypr/{looknfeel,autostart}.lua ~/.config/hypr/`
  （2026-12-19 smooth ではこれがなく configerrors になっていた）
- WiFi の接続プロファイル … git 管理外（NetworkManager 側）。
  再インストール／移行で消えることがあるので、復旧時は
  `nmcli device wifi connect "<SSID>" --ask` で作り直し、
  `connection.autoconnect yes` まで確認する

## ツール
- stow

## 使い方
~~~bash
$ cd ~/omarchy-dot
$ stow alacritty
$ stow systemd
$ stow tmux
$ stow bash
$ stow vim
$ stow uwsm
$ stow hypr

# All
$ stow --simulate */ #dry_run
$ stow */
~~~

# 注意
- Omarchy v4 のマシンでは v4 ブランチを使う。main（.conf 時代）を
  stow すると Lua 方式では読まれない旧 .conf 群が残るだけになる
  （2026-12-19 smooth の移行で実際に起きた）
- systemdはenableせよ。user側で動かすように
- 初回では既存ファイルが被りwarningが出るので事前にバックアップを取得する形で対応せよ
