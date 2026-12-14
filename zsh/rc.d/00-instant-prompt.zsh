# Powerlevel10k の instant prompt。~/.zshrc のできるだけ先頭で読み込む必要がある。
# 入力待ちや出力を伴う処理はこれより前に置く。direnv の export は出力を伴うので先に実行する。
emulate zsh -c "$(direnv export zsh)"

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
