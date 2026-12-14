# キーバインド

# 単語単位でカーソル移動 (ターミナル側で送るエスケープシーケンスに合わせている)
bindkey "\e[1;9C" forward-word
bindkey "\e[1;9D" backward-word

# Ctrl-X Ctrl-E で入力中のコマンドをエディタで編集する
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line
