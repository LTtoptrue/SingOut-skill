#!/usr/bin/env bash
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${1:-}"
NAME="${2:-SingOut!}"

if [ -z "$TARGET" ]; then
  for c in \
    "$HOME/.doubao/agent_mode/workspace/.user_skills" \
    "$HOME/Library/Application Support/Doubao/agent_mode/workspace/.user_skills" \
    "$HOME/.claude/skills"; do
    if [ -d "$c" ]; then TARGET="$c"; break; fi
  done
fi

if [ -z "$TARGET" ] || [ ! -d "$TARGET" ]; then
  echo "未找到技能目录。请手动指定，例如："
  echo "  ./install.sh \"\$HOME/path/to/workspace/.user_skills\""
  exit 1
fi

DEST="$TARGET/$NAME"
mkdir -p "$DEST"
cp "$HERE/SKILL.md" "$DEST/SKILL.md"
if [ -d "$HERE/references" ]; then
  mkdir -p "$DEST/references"
  cp -R "$HERE/references/." "$DEST/references/"
fi

echo "已安装到：$DEST"
echo '重启客户端或新开会话，然后说一句「用 SingOut 跟我说话」。'