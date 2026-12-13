# dotfiles の bash 設定の入口。~/.bashrc からリンクして使う

case ":$PATH:" in
  *":$HOME/bin:"*) ;;
  *) PATH+=":$HOME/bin" ;;
esac
export EDITOR=vim

# 対話シェル以外（scp やスクリプトなど）では、ここで終える
case $- in
  *i*) ;;
  *) return ;;
esac

# リンク元をたどって、このリポジトリの場所を求める
_dotfiles="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

. "$_dotfiles/bash/common.sh"
. "$_dotfiles/bash/git.sh"
. "$_dotfiles/bash/prompt.sh"

# その端末だけの設定（Git には載せない）
[ -f ~/.bashrc.local ] && . ~/.bashrc.local

# tmux への自動接続を含むため、最後に読み込む
[[ "$(</proc/version)" == *[Mm]icrosoft* ]] && . "$_dotfiles/bash/wsl.sh"

unset _dotfiles
