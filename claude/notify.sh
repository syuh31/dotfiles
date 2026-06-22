#!/bin/bash

input=$(cat)
cwd=$(echo "$input" | jq -r '.cwd')
project=$(basename "$cwd")
notification_type=$(echo "$input" | jq -r '.notification_type')

case "$notification_type" in
  "permission_prompt")
    message="許可待ち"
    sound="Ping"
    ;;
  "idle_prompt")
    message="入力待ち"
    sound="Purr"
    ;;
  "stop")
    message="タスク完了"
    sound="Glass"
    ;;
  *)
    message="通知"
    sound=""
    ;;
esac

if [ -n "$sound" ]; then
  osascript -e "display notification \"$message\" with title \"Claude Code\" subtitle \"$project\" sound name \"$sound\""
else
  osascript -e "display notification \"$message\" with title \"Claude Code\" subtitle \"$project\""
fi
