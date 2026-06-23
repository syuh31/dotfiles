export NPM_CONFIG_PREFIX="$HOME/.npm-global"
export PATH="$HOME/.npm-global/bin:$PATH"

export PNPM_HOME="/Users/s_yamamoto-le-techs/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# === ターミナルのタブタイトル ===
# 手動設定 (引数なしでカレントディレクトリ名)
tt() {
  printf '\e]0;%s\a' "${1:-$(basename $PWD)}"
}

# 自動設定: git リポジトリ名 (なければカレントディレクトリ名) をタブ名にする。
# claude 実行中は 👾 を付けて「何を動かしているタブか」を見分けやすくする。
# ※ Claude Code 側のタイトル上書きは settings.json の
#    CLAUDE_CODE_DISABLE_TERMINAL_TITLE=1、Ghostty 側は config の
#    shell-integration-features = no-title で無効化済み。
autoload -U add-zsh-hook

_tab_title_context() {
  local ctx
  ctx=$(git rev-parse --show-toplevel 2>/dev/null) && echo "${ctx:t}" || echo "${PWD:t}"
}

_tab_title_set() {
  printf '\033]2;%s\007' "$(_tab_title_context)"
}

_tab_title_for_cmd() {
  case "$1" in
    claude|claude\ *)
      printf '\033]2;👾 %s\007' "$(_tab_title_context)"
      ;;
  esac
}

add-zsh-hook chpwd   _tab_title_set
add-zsh-hook precmd  _tab_title_set
add-zsh-hook preexec _tab_title_for_cmd

eval "$(zoxide init zsh)"