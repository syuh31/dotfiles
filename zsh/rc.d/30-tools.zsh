# 各種ツールのシェル統合

# direnv
emulate zsh -c "$(direnv hook zsh)"

# Powerlevel10k (見た目の調整は `p10k configure` か dotfiles/zsh/p10k.zsh を編集)
source "$HOMEBREW_PREFIX/share/powerlevel10k/powerlevel10k.zsh-theme"
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

# zsh-autosuggestions
source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# fzf (Ctrl-R の履歴検索、Ctrl-T のファイル選択など)
source <(fzf --zsh)

# zoxide (z コマンド)
eval "$(zoxide init zsh)"
