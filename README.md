# omarchy-dot
omarchyのためのdotfiles管理プロジェクト。極力いじらず退屈なテーマに収束させていくのが目標

## 対象（stow パッケージ）
~~~bash
.
├── README.md
├── alacritty
├── bash
├── hypr
├── restore.sh
├── systemd
├── tmux
├── uwsm
└── vim
~~~

## 使い方
~~~bash
$ git clone https://github.com/yukidevv/omarchy-dot.git ~/omarchy-dot
$ cd ~/omarchy-dot
$ bash restore.sh
$ stow --simulate */ # dry_run
$ stow */

# rcloneの設定でgdriveのマウントを行う
$ systemctl --user daemon-reload || true
$ systemctl --user enable rclone-gdrive.service || true

# rclone configでremoteを作り直した後に以下を実施する
$ systemctl --user start rclone-gdrive.service
~~~
