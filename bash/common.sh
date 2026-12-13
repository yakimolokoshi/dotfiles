# どの環境でも使う設定

# 入力
set -o vi
bind 'set completion-ignore-case on'

# 履歴
HISTCONTROL=ignoreboth   # 重複と、空白で始まる行は残さない
HISTSIZE=1000
HISTFILESIZE=2000
shopt -s histappend      # 上書きせずに追記する

# コマンドのたびに画面サイズを更新する
shopt -s checkwinsize

# less で圧縮ファイルなども読めるようにする
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# 色
[ -x /usr/bin/dircolors ] && eval "$(dircolors -b)"
alias ls='ls -i --color=auto'   # -i: i ノード番号を表示
alias grep='grep --color=auto'

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# 補完
if ! shopt -oq posix && [ -f /usr/share/bash-completion/bash_completion ]; then
  . /usr/share/bash-completion/bash_completion
fi

# 端末間で文字を渡す（例: 片方で rcv、もう片方で snd こんにちは）
snd() {
  [ -p ~/pipe ] || mkfifo ~/pipe || return
  echo "$1" > ~/pipe
}
rcv() {
  [ -p ~/pipe ] || mkfifo ~/pipe || return
  cat ~/pipe
}

# 色見本
color_sample() {
  local fore mode back
  for fore in {30..37}; do
    printf '\e[%sm \\e[%sm \e[m\n' "$fore" "$fore"
    for mode in 1 4 5; do
      printf '\e[%s;%sm \\e[%s;%sm \e[m' "$fore" "$mode" "$fore" "$mode"
      for back in {40..47}; do
        printf '\e[%s;%s;%sm \\e[%s;%s;%sm \e[m' "$fore" "$back" "$mode" "$fore" "$back" "$mode"
      done
      echo
    done
    echo
  done
}
