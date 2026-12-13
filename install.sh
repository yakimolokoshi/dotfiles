#!/usr/bin/env bash
# dotfiles を使えるようにする。何度実行してもよい。
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

for c in bash git tmux; do
  command -v "$c" >/dev/null || { echo "エラー: $c がありません" >&2; exit 1; }
done

# tmux のプラグイン（導入済みのものはそのまま。更新は tmux の prefix + U）
for p in tpm tmux-resurrect tmux-continuum; do
  dir="$HOME/.tmux/plugins/$p"
  [ -d "$dir" ] || git clone -q --depth 1 "https://github.com/tmux-plugins/$p" "$dir"
done

# リンクを張る。既存のものは日時付きで退避する
link() {
  local src="$repo/$1" dst="$HOME/$2" backup
  [ "$(readlink -f "$dst" || true)" = "$src" ] && return
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    backup="$dst.$(date +%Y%m%d-%H%M%S).bak"
    mv "$dst" "$backup"
    echo "既存の $dst を退避: $backup"
  fi
  ln -s "$src" "$dst"
  echo "リンクを作成: $dst -> $src"
}
link bashrc .bashrc
link tmux.conf .tmux.conf

echo "完了しました。新しい端末から有効です（動作中の tmux は prefix + r で再読み込み）"
