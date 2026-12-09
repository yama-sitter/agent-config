#!/bin/bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

# $1: リンク先 (リポジトリ内), $2: リンク元 (ホーム配下)
link() {
  local src="$1" target="$2"

  # 既にシンボリックリンクの場合はスキップ
  if [ -L "$target" ]; then
    echo "$target は既にシンボリックリンクです: $(readlink "$target")"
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
link "$REPO_DIR/codex/AGENTS.md" "$HOME/.codex/AGENTS.md"
