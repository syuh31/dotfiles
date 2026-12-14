# claude

Claude Code のユーザー設定を dotfiles で管理する。`~/.claude/` 配下への symlink は
リポジトリ直下の `setup.sh` で張る (対象の一覧も `setup.sh` を参照)。

```sh
~/dotfiles/setup.sh
```

## hooks

`hooks/` もディレクトリごと symlink している。

- `suggest-manual-worktree.sh`: 自作。EnterWorktree で新規 worktree を作るときに手動作成を案内する。
- `herdr-agent-state.sh`: herdr の連携機能が生成・管理するファイル。herdr の更新で上書きされるので
  直接編集しない。herdr は `settings.json` の SessionStart フックを絶対パスで書き戻すことがあるため、
  コミット前に `git diff` で `/Users/` が混入していないか確認する。

## commands

`commands/` 配下の `.md` は全プロジェクトで使えるユーザースラッシュコマンドになる。
ディレクトリごと symlink しているので、ファイルを足せばそのまま増える。

| コマンド | 用途 |
|---|---|
| `/cc-setting` | settings.json を変更し、実際に効いているかを検証する |

プロジェクト側の `.claude/commands/` に**同名**のファイルがあるとそちらが優先され、
ここの定義は隠れる。プロジェクトに置いていたものをここへ移したときは、
移動元を削除すること。

## メモ

- `settings.json` の `CLAUDE_CODE_DISABLE_TERMINAL_TITLE=1` で Claude Code 側の
  ターミナルタイトル上書きを無効化している。タブ名は zsh フック側で設定する
  (`dotfiles/zsh/rc.d/60-tab-title.zsh`)。Ghostty 側も `shell-integration-features = no-title`
  (`dotfiles/ghostty/config`) でタイトル上書きを止めている。
- Claude Code が `settings.json` を書き換える操作 (プラグインの有効化など) を行うと、
  symlink が実ファイルに置き換わることがある。その場合は `setup.sh` を再実行する
  (実ファイルは `settings.json.bak.<日時>` に退避されるので、差分を dotfiles 側に取り込む)。
