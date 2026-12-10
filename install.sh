#!/bin/bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"

# $1: リンク先 (リポジトリ内), $2: リンク元 (ホーム配下)
link() {
  local src="$1" target="$2"

  # リンクが生きている場合はスキップ
  if [ -L "$target" ] && [ -e "$target" ]; then
    echo "$target は既にシンボリックリンクです: $(readlink "$target")"
    return 0
  fi

  # リンク切れの場合は張り直す（壊す中身が無いので安全）
  if [ -L "$target" ]; then
    echo "リンク切れを張り直します: $target (旧: $(readlink "$target"))"
    ln -sfn "$src" "$target"
    echo "シンボリックリンクを作成しました: $target -> $src"
    return 0
  fi

  # 実体が存在する場合は中断（手動対応を促す）
  if [ -e "$target" ]; then
    echo "エラー: $target が実体として存在します"
    echo "既存の設定をバックアップしてから削除してください:"
    echo "  mv $target ${target}.bak"
    exit 1
  fi

  mkdir -p "$(dirname "$target")"
  ln -s "$src" "$target"
  echo "シンボリックリンクを作成しました: $target -> $src"
}

# Codex と共有するスキル（Codex は ~/.agents/skills を読む）
SHARED_SKILLS=(eli grill-me handoff git agent-memory options trial sub)
CLAUDE_ONLY_SKILLS=(
  kaizen # Claude Code の hooks / settings.json / CLAUDE.md を編集する
  plan-template # Claude Code の Plan Mode と plan-template-inject hook に依存する
  tree # EnterWorktree と .claude/tree-preview-state.json に依存する
  analyze # 未移行
  brainstorm # 未移行
  cowrite # 未移行
  research # 未移行
)

for skill_file in "$REPO_DIR"/skills/*/SKILL.md; do
  [ -f "$skill_file" ] || continue
  skill_dir="${skill_file%/SKILL.md}"
  skill_name="${skill_dir##*/}"
  for s in "${SHARED_SKILLS[@]}" "${CLAUDE_ONLY_SKILLS[@]}"; do
    if [ "$skill_name" = "$s" ]; then
      continue 2
    fi
  done
  echo "エラー: スキル $skill_name が SHARED_SKILLS にも CLAUDE_ONLY_SKILLS にも分類されていません"
  exit 1
done

link "$REPO_DIR" "$HOME/.claude"
link "$REPO_DIR/AGENTS.md" "$CODEX_HOME/AGENTS.md"

for s in "${SHARED_SKILLS[@]}"; do
  link "$REPO_DIR/skills/$s" "$HOME/.agents/skills/$s"
done

# config.toml は Codex が trust_level 等を自動追記するため、リンクせず初回のみコピーする
CODEX_CONFIG="$CODEX_HOME/config.toml"
if [ -L "$CODEX_CONFIG" ] && [ ! -e "$CODEX_CONFIG" ]; then
  echo "エラー: $CODEX_CONFIG はリンク切れです"
  echo "内容を確認し、不要なら削除してから再実行してください:"
  echo "  rm $CODEX_CONFIG"
  exit 1
elif [ -e "$CODEX_CONFIG" ]; then
  echo "$CODEX_CONFIG は既に存在します（コピーしません）"
else
  cp "$REPO_DIR/codex/config.toml" "$CODEX_CONFIG"
  echo "コピーしました: $CODEX_CONFIG"
fi
