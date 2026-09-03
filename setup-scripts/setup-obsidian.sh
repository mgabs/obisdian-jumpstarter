#!/bin/bash
# macOS/Linux: folder structure + plugin checklist. Settings live in obsidian-config.json.
set -e
"$(dirname "$0")/setup-folders.sh"
echo ""
echo "🔌 Community plugins to install (17):"
python3 -c 'import json;print("  " + "\n  ".join(json.load(open("setup-scripts/obsidian-config.json"))["communityPluginIds"]))' 2>/dev/null \
  || grep -A20 '"communityPluginIds"' setup-scripts/obsidian-config.json
echo ""
echo "📋 Next: open Obsidian → Settings → Community plugins → install the list above,"
echo "   then apply the folder settings from setup-scripts/obsidian-config.json."
echo "📚 Docs: how-to/PLUGIN_SETUP.md, how-to/QUICK_ADD_WORKFLOW.md, how-to/OBSIDIAN_GUIDE.md"
