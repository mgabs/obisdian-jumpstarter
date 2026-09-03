#!/bin/bash
# Creates the vault folder structure (mirrors AGENTS.md / how-to/VAULT_STRUCTURE.md).
set -e
folders=(
  00-Inbox 01-Daily 02-Projects 03-Canvas
  04-Knowledge 04-Knowledge/attachments
  05-Systems/Tasks 05-Systems/Calendar 05-Systems/People 05-Systems/Obsidian 05-Systems/Tags 05-Systems/Attachments
  09-Templates 09-Templates/Examples 20-Archive
)
for f in "${folders[@]}"; do
  [ -d "$f" ] && echo "  ⚠️  Exists: $f/" || { mkdir -p "$f"; echo "  ✅ Created: $f/"; }
done
[ -f .gitignore ] || printf '.obsidian/workspace*.json\n.trash/\n.DS_Store\nThumbs.db\n' > .gitignore
echo "✅ Folder setup completed. Next: ./setup-scripts/setup-obsidian.sh"
