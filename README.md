# omarchy-dot
omarchyのためのdotfiles管理プロジェクト
極力いじらず退屈なテーマに収束させていくのが目標

## 対象（stow パッケージ）
- alacritty … テーマ import のない固定色。背景は真っ黒 #000000
- systemd … rclone で Google Drive マウント。user ユニットには
  network-online.target がなく After ではネットワークを待てないので、
  起動直後の失敗は Restart=on-failure（15秒間隔、5分で10回まで）で再試行。
  マウント先 ~/gdrive は ExecStartPre で作る
- bash … env-bootstrap（OMARCHY_PATH と PATH）だけ読み、
  default/bash/rc は読まない（Tab が menu-complete になる inputrc や
  alias・関数一式で素の bash の挙動が変わるのがうざいため）。
  あとは自分の分（PS1、EDITOR=vim、alias、nvm、HISTFILESIZE）だけ
- uwsm … EDITOR=vim の上書き
- hypr … Lua の上書きファイルのみ
  - input.lua … US配列、ctrl:nocaps、リピート 40/600、numlock、
    タッチパッド scroll_factor 0.4、ターミナルのスクロール速度
  - bindings.lua … SUPER+SHIFT+S をスクリーンショットに rebind
    （デフォルトは Google Maps の Web アプリ）、
    SUPER+SHIFT+M で Spotify（ネイティブ版）を起動
  - monitors.lua … preferred/auto、GDK_SCALE=2。
    hyprland.lua が require("hypr.monitors") するので、
    内容がデフォルトと同一でも実体がないと configerrors になる

### stow しないもの
- ロック／スクリーンセーバーの時間 … ~/.config/omarchy/shell.json の
  idle で設定する。ファイル自体がシェルの状態ファイルなので
  stow せず、手で2値だけ変える:
  "idle": { "screensaver": 300, "lock": 600 }
  （screensaver 5分、ロックはアイドル開始から10分）
- fcitx5 の起動 … XDG autostart で上がる。Mozc は Omarchy 側の
  入力メソッド設定にプリセットがある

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

## 環境の戻し方（再構築）

前提：Omarchy 4 を新規インストールした直後の状態から、自分の環境に戻す手順。

1. dotfiles を取得して restore.sh を実行する
   ~~~bash
   $ git clone https://github.com/yukidevv/omarchy-dot.git ~/omarchy-dot
   $ cd ~/omarchy-dot
   $ bash restore.sh
   ~~~
   前提が新規インストール直後なので、被る実ファイルは初期デフォルトと
   みなして repo 側を優先する。実ファイルは消さず
   `~/config-backup-YYYYMMDD/restore/` へ退避し、repo との diff は
   同じ場所の diffs.txt に残る。stow と rclone unit の enable
   まで自動でやる
2. 残りの手作業（スクリプト末尾にも表示される）
   - rclone の remote を作り直す（認証情報は git 管理外、やり直し前提）。
     マウント対象は `gdrive:sync` フォルダのみ

# 注意
- systemdはenableせよ。user側で動かすように
- 初回では既存ファイルが被りwarningが出るので事前にバックアップを取得する形で対応せよ
