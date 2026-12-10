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

link "$REPO_DIR" "$HOME/.claude"
link "$REPO_DIR/AGENTS.md" "$CODEX_HOME/AGENTS.md"

# Codex と共有するスキル（Codex は ~/.agents/skills を読む）
SHARED_SKILLS=(eli grill-me handoff git agent-memory options trial sub)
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
