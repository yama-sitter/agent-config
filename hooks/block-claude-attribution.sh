#!/bin/bash
# PreToolUse (Bash) hook: git commit / gh pr create|edit のメッセージに
# Claude Code の attribution（Co-Authored-By / Generated with Claude Code）が
# 混入していたらブロックする。
#
# skills/git/SKILL.md は attribution を付けない前提だが、
# プロンプト指示だけでは system-reminder との衝突時に守られない場合があるため、
# ハーネスレベルで確実に強制する。
#
# 検査対象: コマンド文字列（-m / --body の中身、ヒアドキュメント展開後）と、
# -F / --file（git commit）・-F / --body-file（gh pr）で指定されたファイルの中身。
# 本文に別コマンド名が含まれても取りこぼさないよう、2種類を独立に判定する。

CMD=$(jq -r '.tool_input.command // empty')

# check <ラベル> <対象コマンドの正規表現> <禁止パターン> <ファイル指定フラグの正規表現>
check() {
  local label=$1 cmd_re=$2 pattern=$3 file_flags=$4 file

  echo "$CMD" | grep -qE "$cmd_re" || return 0

  if echo "$CMD" | grep -qiE "$pattern"; then
    echo "BLOCKED: $label の本文に Claude Code の attribution（Co-Authored-By / Generated with Claude Code）が含まれています。skills/git/SKILL.md の指示により付与禁止です。該当行を削除してから再実行してください。" >&2
    exit 2
  fi

  file=$(echo "$CMD" | grep -oE "${file_flags}[[:space:]]+\S+" | awk '{print $2}' | head -n1)
  [ -n "$file" ] || return 0
  file=${file/#\~/$HOME}
  if [ -f "$file" ] && grep -qiE "$pattern" "$file"; then
    echo "BLOCKED: $label で指定されたファイル ($file) に Claude Code の attribution（Co-Authored-By / Generated with Claude Code）が含まれています。skills/git/SKILL.md の指示により付与禁止です。該当行を削除してから再実行してください。" >&2
    exit 2
  fi
}

check 'git commit' '\bgit\s+(-C\s+\S+\s+)?commit\b' 'co-authored-by' '(-F|--file)'
check 'gh pr create/edit' '\bgh\s+pr\s+(create|edit)\b' 'generated with \[?claude code|🤖' '(-F|--body-file)'

exit 0
