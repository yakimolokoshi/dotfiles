# WSL だけの設定

export DISPLAY=:0.0
export PLANTUML_LIMIT_SIZE=65536

alias clip='clip.exe'
alias ares='cmd.exe /c "C:\script\ares\_ares.py"'

# よく使うフォルダ（例: cd $work）
script=/mnt/c/script
work=/mnt/d/work

# $tmp: 今日の作業フォルダ。日付が変わっても追従するよう、プロンプトのたびに更新する
set_tmp() {
  printf -v tmp '/mnt/d/temporary/tmp_%(%Y%m%d)T' -1
}
case "$PROMPT_COMMAND" in
  *set_tmp*) ;;
  *) PROMPT_COMMAND="set_tmp${PROMPT_COMMAND:+; $PROMPT_COMMAND}" ;;
esac

# 端末を開いたら、動作中の tmux に接続する
# -d: 他の端末の接続を切り離し、表示幅をこの端末に合わせる
if [ -t 0 ] && [ -z "$TMUX" ] && [ "$SHLVL" -le 2 ]; then
  tmux attach -d
fi
