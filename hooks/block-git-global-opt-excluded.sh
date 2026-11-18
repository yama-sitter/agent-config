#!/bin/bash
# PreToolUse (Bash) hook: git のグローバルオプション（-C / -c / --git-dir など）付きで
# sandbox.excludedCommands 対象のサブコマンドを呼ぶ Bash 呼び出しをブロックする
#
# excludedCommands は "git commit *" のようにコマンド先頭から照合するため、
# `git -C <path> commit ...` や `git -c k=v commit ...` はマッチせずサンドボックス内で実行される。
# その結果 SSH 署名鍵（~/.ssh は読み取り拒否）やネットワークが使えず、
# "Couldn't load public key" / "failed to write commit object" などの分かりにくい失敗になる。
# 除外対象でないサブコマンド（status / log / diff など）はサンドボックス内で問題なく動くのでブロックしない。
# cd との連結は block-excluded-cmd-mix.sh が扱う。

CMD=$(jq -r '.tool_input.command // empty')
[ -z "$CMD" ] && exit 0
printf '%s' "$CMD" | grep -qE '(^|[^[:alnum:]_-])git[[:space:]]+-' || exit 0

# excludedCommands を全スコープから集める（block-excluded-cmd-mix.sh と同じ）
PROJ="${CLAUDE_PROJECT_DIR:-$PWD}"
PATTERNS=()
for f in "$HOME/.claude/settings.json" "$PROJ/.claude/settings.json" "$PROJ/.claude/settings.local.json" \
  "/Library/Application Support/ClaudeCode/managed-settings.json"; do
  [ -f "$f" ] || continue
  while IFS= read -r p; do
    [ -n "$p" ] && PATTERNS+=("$p")
  done < <(jq -r '.sandbox.excludedCommands[]? // empty' "$f" 2>/dev/null)
done
[ ${#PATTERNS[@]} -eq 0 ] && exit 0

# Bash(...) 権限ルールと同じ構文で照合する（block-excluded-cmd-mix.sh と同じ）
match_pat() {
  local seg=$1 pat=$2 rest
  [[ $pat == *':*' ]] && pat="${pat%:\*} *"
  if [[ $pat != *'*'* ]]; then
    [[ $seg == "$pat" ]]
    return
  fi
  rest=${pat%' *'}
  if [[ $pat == *' *' && $rest != *'*'* && $seg == "$rest" ]]; then
    return 0
  fi
  # shellcheck disable=SC2053
  [[ $seg == $pat ]]
}

# 引用符内を Q に置き換えてからセグメントに分割する（-m "a; b" やスペース入りパスの誤分割を防ぐ）
S=$(printf '%s' "${CMD//$'\\\n'/ }" | tr '\n' ';' | sed -E "s/'[^']*'/Q/g; s/\"[^\"]*\"/Q/g")

HITS=()
while IFS= read -r seg; do
  seg=$(printf '%s' "$seg" | tr -s '[:space:]' ' ' | sed -E 's/^ //; s/ $//')
  read -ra T <<<"$seg"
  [ "${T[0]}" = git ] || continue
  # 先頭のグローバルオプションを読み飛ばす（引数を別トークンで取るものは 2 つ分）
  i=1
  while [ $i -lt ${#T[@]} ] && [[ ${T[$i]} == -* ]]; do
    case "${T[$i]}" in
      -C | -c | --git-dir | --work-tree | --namespace | --config-env) i=$((i + 2)) ;;
      *) i=$((i + 1)) ;;
    esac
  done
  [ $i -eq 1 ] && continue
  [ $i -ge ${#T[@]} ] && continue
  stripped="git ${T[*]:$i}"
  for p in "${PATTERNS[@]}"; do
    if match_pat "$stripped" "$p"; then
      HITS+=("$seg")
      break
    fi
  done
done < <(printf '%s\n' "$S" | perl -pe 's/&&|\|\||\|&|;|\||&|\$\(|[()`]/\n/g')

[ ${#HITS[@]} -eq 0 ] && exit 0

{
  echo "BLOCKED: git のグローバルオプション（-C / -c / --git-dir など）がサブコマンドより前にあるため sandbox.excludedCommands にマッチせず、サンドボックス内で実行されます（SSH 署名失敗 \"Couldn't load public key\" / ネットワーク拒否の原因）。"
  echo "該当: $(printf '[%s] ' "${HITS[@]}")"
  echo "対処: グローバルオプションを外し、カレントディレクトリ（リポジトリルート）から単独の Bash 呼び出しで実行してください（例: git commit -m \"...\"）。-C の対象がカレントディレクトリ以外のリポジトリなら、cd との連結もサンドボックス内実行になるため、「! git -C <path> <subcommand> ...」でユーザーに実行を依頼してください。"
} >&2
exit 2
