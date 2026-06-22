# claude

Claude Code のユーザー設定を dotfiles で管理する。`~/.claude/` 配下に symlink を張る。

```sh
ln -snf ~/dotfiles/claude/settings.json          ~/.claude/settings.json
ln -snf ~/dotfiles/claude/statusline-command.sh  ~/.claude/statusline-command.sh
ln -snf ~/dotfiles/claude/notify.sh              ~/.claude/notify.sh
```

## メモ

- `settings.json` の `CLAUDE_CODE_DISABLE_TERMINAL_TITLE=1` で Claude Code 側の
  ターミナルタイトル上書きを無効化している。タブ名は zsh フック側で設定する
  (`dotfiles/zshrc`)。Ghostty 側も `shell-integration-features = no-title`
  (`dotfiles/ghostty/config`) でタイトル上書きを止めている。
- Claude Code が `settings.json` を書き換える操作 (プラグインの有効化など) を行うと、
  symlink が実ファイルに置き換わることがある。その場合は上記 `ln` を再実行する。
