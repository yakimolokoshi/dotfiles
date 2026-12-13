# プロンプト: ホスト名:パス [ブランチ]$

# 色はここだけで決める。端末ごとに変える場合は ~/.bashrc.local に同じ形で書く
#   30黒 31赤 32緑 33黄 34青 35紫 36水色 37白 0標準（'1;32' のように 1; を付けると太字）
PS1_COLOR_HOST='36'     # ホスト名
PS1_COLOR_PATH='0'      # パス
PS1_COLOR_BRANCH='31'   # Git のブランチ

parse_git_branch() {
  git branch --no-color 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ [\1]/'
}

_set_prompt() {
  local reset='\[\e[0m\]'
  # 色の変数は表示のたびに読むので、値を変えるとすぐ反映される
  local host='\[\e[${PS1_COLOR_HOST}m\]'
  local dir='\[\e[${PS1_COLOR_PATH}m\]'
  local branch='\[\e[${PS1_COLOR_BRANCH}m\]'
  # 30文字以上のパスは途中を ... で省略する
  local path='$(echo "\w" | sed -e "/^.\{30,\}$/s/^\([^\/]*\/[^\/]*\/[^\/]*\/\).*\(\/[^\/]*\/[^\/]*\)$/\1...\2/")'
  PS1="$host\h:$reset$dir$path$reset$branch"'$(parse_git_branch)'"$reset\$"
}
_set_prompt
unset -f _set_prompt
