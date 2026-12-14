# 補完
autoload -Uz compinit && compinit -u

# gcloud
[[ -f "$HOMEBREW_PREFIX/share/google-cloud-sdk/completion.zsh.inc" ]] &&
  source "$HOMEBREW_PREFIX/share/google-cloud-sdk/completion.zsh.inc"
