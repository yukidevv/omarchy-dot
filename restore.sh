#!/usr/bin/env bash
# dot復元用スクリプト
#
# stow前に被る実ファイルを~/config-backup-YYYYMMDD/restore/へ退避
set -euo pipefail

cd "$(dirname "$0")"

BACKUP="$HOME/config-backup-$(date +%Y%m%d)/restore"
mkdir -p "$BACKUP"

# パッケージ一覧（repo 直下のディレクトリ）
packages=()
for d in */; do packages+=("${d%/}"); done

# - 被りの検出と退避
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
