#!/usr/bin/env bash
# install.sh — copy UI skills into ~/.claude/skills/
# Usage: bash scripts/install.sh

set -e

SKILLS_DIR="$(cd "$(dirname "$0")/../skills" && pwd)"
TARGET_DIR="$HOME/.claude/skills"

if [ ! -d "$TARGET_DIR" ]; then
  echo "Creating $TARGET_DIR"
  mkdir -p "$TARGET_DIR"
fi

echo "Installing UI skills to $TARGET_DIR..."
echo ""

for skill_dir in "$SKILLS_DIR"/*/; do
  skill_name="$(basename "$skill_dir")"
  dest="$TARGET_DIR/$skill_name"

  if [ -d "$dest" ]; then
    echo "  updating  $skill_name"
  else
    echo "  installing $skill_name"
  fi

  cp -r "$skill_dir" "$TARGET_DIR/"
done

echo ""
echo "Done. Skills installed:"
for skill_dir in "$SKILLS_DIR"/*/; do
  skill_name="$(basename "$skill_dir")"
  echo "  /$(echo "$skill_name" | tr '-' '-')"
done

echo ""
echo "Next steps:"
echo "  1. Run /ui-init in any project to set up Playwright, axe-core, and your token home"
echo "  2. Run /design-grill to establish visual direction before touching any UI"
echo "  3. Then: /uiux → /uicolor → /animate → /copy → /a11y → /tokens → /landing"
