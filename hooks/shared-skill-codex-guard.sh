#!/bin/bash
# 共有スキルの Markdown に Claude 固有のツール名がある行を検査する。
# 対象外: Codex 側にシンボリックリンクがないスキルと Markdown 以外のファイル。

PAYLOAD=$(cat)
FILE=$(printf '%s' "$PAYLOAD" | jq -r '.tool_input.file_path // empty')
[[ "$FILE" == *.md ]] || exit 0
FILE=$(realpath -- "$FILE" 2>/dev/null) || exit 0

SHARED=false
for LINK in "$HOME"/.agents/skills/*; do
  [ -L "$LINK" ] || continue
  TARGET=$(realpath -- "$LINK" 2>/dev/null) || continue
  if [[ "$FILE" == "${TARGET%/}/"* ]]; then
    SHARED=true
    break
  fi
done
[ "$SHARED" = true ] || exit 0

VIOLATIONS=$(grep -nE 'AskUserQuestion|Agent tool|general-purpose|EnterPlanMode|ExitPlanMode|Plan Mode|Skill tool' "$FILE" | grep -v 'Codex:')
[ -n "$VIOLATIONS" ] || exit 0

{
  echo 'このスキルは Codex と共有されています。Claude 固有のツール名を書く行には、(Claude Code: …; Codex: …) の形で同じ行に Codex での手順を併記してください。'
  printf '%s\n' "$VIOLATIONS"
} >&2

exit 2
