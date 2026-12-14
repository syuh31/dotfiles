#!/usr/bin/env bash
# EnterWorktree で「新規 worktree を作る」場合に、手動作成 + 新セッション開始を案内する
# PreToolUse フック。permissionDecision: "ask" を返すため、承認すればそのまま進める。
#
# 既存 worktree に入るだけのケース（tool_input.path 指定）は案内せず素通りさせる。
set -uo pipefail

input=$(cat)

command -v jq >/dev/null 2>&1 || exit 0

# path 指定 = 既存 worktree への移動なので干渉しない
if printf '%s' "$input" | jq -e '.tool_input.path // empty' >/dev/null 2>&1; then
  exit 0
fi

read -r -d '' REASON <<'EOF' || true
worktree はリポジトリ外に手動で作り、新しいセッションを開始することを推奨します。

  git worktree add ../<repo>-<topic> -b <branch> origin/<default-branch>
  cp .claude/settings.local.json ../<repo>-<topic>/.claude/ 2>/dev/null || true
  cd ../<repo>-<topic> && claude

理由:
  - セッション途中で worktree に移ると settings.json / hooks が読み込まれない
    （ウォッチャーは起動時点のディレクトリしか監視しないため）
  - .claude/worktrees/ 配下はフルチェックアウトが入れ子になり、
    docker ビルドコンテキストやファイル走査系ツールを汚す
  - settings.local.json は gitignore されるため新 worktree には存在せず、
    コピーしないと権限プロンプトが増える
  - 別セッションにすれば本当に並行作業できる

使い捨ての軽い作業であれば、このまま承認して EnterWorktree を使っても構いません。
EOF

jq -n --arg reason "$REASON" '{
  hookSpecificOutput: {
    hookEventName: "PreToolUse",
    permissionDecision: "ask",
    permissionDecisionReason: $reason
  }
}'
