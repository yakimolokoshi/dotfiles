# Git の短縮コマンド
alias g='git'
alias gst='git status'
alias gco='git checkout'
alias gb='git branch'
alias gsh='git show'

# 差分
alias gd='git diff'
alias gdc='git diff --cached'
alias gdn='git diff --no-prefix'
alias git_diff='git difftool'

# 履歴
alias gl='git log'
alias git_log='git log --oneline --decorate --graph --all'
alias glt='git_log'
alias gll='git log --graph --date-order -C -M --pretty=format:"<%h> %ad [%cn] %Cgreen%d%Creset %s" --all --date=short'
alias glo='git log --date=short --name-status --no-merges --pretty=format:"%h %ad %an %cd %cn %s "'
