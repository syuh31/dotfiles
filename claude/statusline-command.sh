#!/bin/sh
input=$(cat)
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // empty')
model=$(echo "$input" | jq -r '.model.display_name // empty')
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
cost=$(echo "$input" | jq -r '.cost.total_cost_usd // empty')
rate5h=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
rate7d=$(echo "$input" | jq -r '.rate_limits.seven_day.used_percentage // empty')

dir=$(basename "$cwd")
user=$(whoami)

parts="${user} ${dir}"

if [ -n "$model" ]; then
  parts="${parts} | ${model}"
fi

if [ -n "$used" ]; then
  parts="${parts} | ctx: $(printf '%.0f' "$used")%"
fi

if [ -n "$cost" ]; then
  parts="${parts} | \$$(printf '%.2f' "$cost")"
fi

if [ -n "$rate5h" ]; then
  parts="${parts} | 5h: $(printf '%.0f' "$rate5h")%"
fi

if [ -n "$rate7d" ]; then
  parts="${parts} | 7d: $(printf '%.0f' "$rate7d")%"
fi

printf "%s" "$parts"
