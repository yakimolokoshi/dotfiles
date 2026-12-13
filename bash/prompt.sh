# プロンプト: ホスト名:パス [ブランチ]$

parse_git_branch() {
  git branch --no-color 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ [\1]/'
}

_set_prompt() {
  local reset='\[\e[00m\]' red='\[\e[31m\]' cyan='\[\e[36m\]'
  # 30文字以上のパスは途中を ... で省略する
  local path='$(echo "\w" | sed -e "/^.\{30,\}$/s/^\([^\/]*\/[^\/]*\/[^\/]*\/\).*\(\/[^\/]*\/[^\/]*\)$/\1...\2/")'
  PS1="$cyan\h:$reset$path$red"'$(parse_git_branch)'"$reset\$"
}
_set_prompt
unset -f _set_prompt
