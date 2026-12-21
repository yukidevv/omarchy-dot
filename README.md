# omarchy-dot
omarchyのためのdotfiles管理プロジェクト  
極力いじらず退屈なテーマに収束させていくのが目標

## 対象（stow パッケージ）
- alacritty 素朴なテーマで
- systemd google drive用
- bash env-bootstrap（OMARCHY_PATHとPATH）だけ読み、default/bash/rcはうざいので読まない
- hypr Luaの上書きファイルのみ
  - input.lua
  - bindings.lua
  - hyprland.lua 
  - monitors.lua
- tmux
- uwsm
- vim

### stow しないもの
- ロック/スクリーンセーバーの時間 ~/.config/omarchy/shell.json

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
$ stow --simulate */ # dry_run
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
2. 残りの手作業（スクリプト末尾に記載）

# 注意
- systemdはenableせよ。user側で動かすように
- 初回では既存ファイルが被りwarningが出るので事前にバックアップを取得する形で対応せよ
