#!/bin/bash
# dotfiles の各設定ファイルをホーム配下に symlink する。
# 何度実行してもよい。symlink でない既存ファイルは <名前>.bak.<日時> に退避してから張る。
set -euo pipefail

DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
TS="$(date +%Y%m%d%H%M%S)"

# link <dotfiles 内の相対パス> <リンクを作る場所>
link() {
  local src="$DOTFILES_DIR/$1" dest="$2"

  if [ ! -e "$src" ]; then
    echo "skip    $dest (元ファイルがない: $src)"
    return
  fi

  mkdir -p "$(dirname "$dest")"

  if [ -L "$dest" ]; then
    if [ "$(readlink "$dest")" = "$src" ]; then
      echo "ok      $dest"
      return
    fi
    rm "$dest"
  elif [ -e "$dest" ]; then
    mv "$dest" "$dest.bak.$TS"
    echo "backup  $dest -> $dest.bak.$TS"
  fi

  ln -s "$src" "$dest"
  echo "link    $dest -> $src"
}

# copy <dotfiles 内の相対パス> <コピー先>
# symlink を読んでくれるか分からないアプリ向け。原本を直したら setup.sh を流し直して反映する。
copy() {
  local src="$DOTFILES_DIR/$1" dest="$2"

  if [ ! -e "$src" ]; then
    echo "skip    $dest (元ファイルがない: $src)"
    return
  fi

  if [ -f "$dest" ] && [ ! -L "$dest" ] && cmp -s "$src" "$dest"; then
    echo "ok      $dest"
    return
  fi

  mkdir -p "$(dirname "$dest")"

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mv "$dest" "$dest.bak.$TS"
    echo "backup  $dest -> $dest.bak.$TS"
  fi

  cp "$src" "$dest"
  echo "copy    $dest <- $src"
}

# zsh
link zsh/zprofile  "$HOME/.zprofile"
link zsh/zshrc     "$HOME/.zshrc"
link zsh/p10k.zsh  "$HOME/.p10k.zsh"

# vim
link vimrc         "$HOME/.vimrc"

# ghostty
link ghostty/config "$HOME/.config/ghostty/config"

# lazygit (macOS の既定の場所と XDG の場所の両方)
link lazygit/config.yml "$HOME/Library/Application Support/lazygit/config.yml"
link lazygit/config.yml "$HOME/.config/lazygit/config.yml"

# Claude Code
link claude/settings.json         "$HOME/.claude/settings.json"
link claude/statusline-command.sh "$HOME/.claude/statusline-command.sh"
link claude/notify.sh             "$HOME/.claude/notify.sh"
link claude/commands              "$HOME/.claude/commands"
link claude/hooks                 "$HOME/.claude/hooks"

# Dropbox の同期除外ルール (Dropbox ルート直下にだけ置ける。端末間で同期されないので各 Mac に置く)
# Dropbox がリンク越しにルールを読むか不明なため symlink ではなくコピーする。
DROPBOX_DIR="$(plutil -extract personal.path raw -o - "$HOME/.dropbox/info.json" 2>/dev/null || true)"
if [ -n "$DROPBOX_DIR" ] && [ -d "$DROPBOX_DIR" ]; then
  copy dropbox/rules.dropboxignore "$DROPBOX_DIR/rules.dropboxignore"
else
  echo "skip    rules.dropboxignore (Dropbox の個人アカウントのフォルダが見つからない)"
fi

echo "done."

# 自動化していない手作業を思い出せるよう、MANUAL.md の見出しを一覧表示する
if [ -f "$DOTFILES_DIR/MANUAL.md" ]; then
  echo
  echo "手作業の項目があります (詳細: $DOTFILES_DIR/MANUAL.md):"
  sed -n 's/^## /  - /p' "$DOTFILES_DIR/MANUAL.md"
fi
