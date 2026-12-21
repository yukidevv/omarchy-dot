#!/usr/bin/env bash
# 環境の戻し方（再構築）用スクリプト。
#
# 前提：Omarchy 4 を新規インストールした直後で、この repo が
# ~/omarchy-dot に clone されていること。前提がまっさらな環境
# なので、被る実ファイルは初期デフォルトとみなし、repo 側を
# 優先する。実ファイルは消さずに退避し、diff も残す。
#
# やること：
#   1. 被る実ファイルを ~/config-backup-YYYYMMDD/restore/ へ退避
#      （repo との diff は同じ場所の diffs.txt に保存）
#   2. stow で全パッケージをリンク
#   3. rclone-gdrive ユニットを enable
# 残りの手作業は末尾に表示する。
set -euo pipefail

cd "$(dirname "$0")"

BACKUP="$HOME/config-backup-$(date +%Y%m%d)/restore"
mkdir -p "$BACKUP"

# パッケージ一覧（repo 直下のディレクトリ）
packages=()
for d in */; do packages+=("${d%/}"); done

# 1. 被りの検出と退避
#    パッケージ内の各ファイルについて、配置先に「この repo への
#    リンクでない実体」があれば退避する。ディレクトリ自体は
#    stow が中に入って処理するので対象外。
: >"$BACKUP/diffs.txt"
for pkg in "${packages[@]}"; do
  while IFS= read -r -d '' f; do
    rel="${f#"$pkg"/}"
    target="$HOME/$rel"
    if [[ -L "$target" ]]; then
      # 既にこの repo のファイルへのリンクなら何もしない
      [[ "$(readlink -f "$target")" == "$(readlink -f "$f")" ]] && continue
    elif [[ ! -e "$target" ]]; then
      continue
    fi
    {
      echo "=== $rel"
      diff "$target" "$f" || true
    } >>"$BACKUP/diffs.txt"
    mkdir -p "$BACKUP/$(dirname "$rel")"
    mv "$target" "$BACKUP/$rel"
    echo "退避: $rel"
  done < <(find "$pkg" -type f -print0)
done

# 2. stow
stow "${packages[@]}"

# 3. rclone unit
#    remote 作成（認証）が済むまで start しない。先に --now すると
#    認証エラーで Restart ループに入る
systemctl --user daemon-reload || true
systemctl --user enable rclone-gdrive.service || true

cat <<'EOF'
残りの手作業:
- rclone config で remote を作り直す（マウント対象は gdrive:sync）。
  作ったら systemctl --user start rclone-gdrive.service
- 退避したファイルと diff: バックアップ先の diffs.txt を参照
EOF
