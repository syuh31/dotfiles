# PATH の設定。後に書いたものほど先頭に来る (優先される)。
# Homebrew の PATH は ~/.zprofile の brew shellenv で設定済み。

: ${HOMEBREW_PREFIX:=/opt/homebrew}

# Android SDK
export ANDROID_HOME="$HOME/Library/Android/sdk"
[[ -d "$ANDROID_HOME/bin" ]] && path=("$ANDROID_HOME/bin" $path)
export ANDROID_TOOL_PATH="$ANDROID_HOME/platform-tools"
[[ -d "$ANDROID_TOOL_PATH" ]] && path=("$ANDROID_TOOL_PATH" $path)

# Go (go env GOPATH の既定値。毎回 go コマンドを起動しないよう固定値にしている)
path+=("${GOPATH:-$HOME/go}/bin")

# PostgreSQL 15
path=("$HOMEBREW_PREFIX/opt/postgresql@15/bin" $path)

# dotfiles 内のスクリプト
path=("$HOME/dotfiles/input-switcher/mac" $path)

# npm (グローバルインストール先をホーム配下にする)
export NPM_CONFIG_PREFIX="$HOME/.npm-global"
path=("$NPM_CONFIG_PREFIX/bin" $path)

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
path=("$PNPM_HOME" $path)

# uv tool などのインストール先
path=("$HOME/.local/bin" $path)

# LM Studio CLI (lms)
path+=("$HOME/.lmstudio/bin")

# 重複を除く
typeset -U path PATH
