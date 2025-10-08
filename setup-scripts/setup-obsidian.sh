#!/bin/bash

# Obsidian Vault Setup Script for macOS/Linux
# Automates the configuration of the optimized 17-plugin setup

echo "🚀 Setting up Obsidian Vault with optimized configuration..."
echo ""

# Create folder structure
echo "📁 Creating folder structure..."

# Define folders from config
folders=(
    "00-Inbox/"
    "01-Daily/"
    "02-Weekly/"
    "03-Monthly/"
    "04-Yearly/"
    "04-Projects/"
    "05-People/"
    "06-Meetings/"
    "07-Knowledge/"
    "08-Study/"
    "10-Attachments/"
    "templates/"
    "12-Archive/"
)

for folder in "${folders[@]}"; do
    if [ ! -d "$folder" ]; then
        mkdir -p "$folder"
        echo "  ✅ Created: $folder"
    else
        echo "  ⚠️  Exists: $folder"
    fi
done

# Create README files for each folder
declare -A folder_readmes=(
    ["00-Inbox/"]="Quick capture point for new items"
    ["01-Daily/"]="Daily notes and planning"
    ["02-Weekly/"]="Weekly planning and review"
    ["03-Monthly/"]="Monthly planning and review"
    ["04-Yearly/"]="Yearly planning and review"
    ["04-Projects/"]="Active project management"
    ["05-People/"]="People and contact management"
    ["06-Meetings/"]="Meeting notes and records"
    ["07-Knowledge/"]="Knowledge base and reference"
    ["08-Study/"]="Study materials and notes"
    ["10-Attachments/"]="Images, files, and media"
    ["templates/"]="Note templates and automation"
    ["12-Archive/"]="Archived and completed items"
)

for folder in "${!folder_readmes[@]}"; do
    readme_path="${folder}README.md"
    if [ ! -f "$readme_path" ]; then
        folder_name=$(echo "$folder" | sed 's|/||g')
        echo "# $folder_name" > "$readme_path"
        echo "" >> "$readme_path"
        echo "${folder_readmes[$folder]}" >> "$readme_path"
        echo "" >> "$readme_path"
        echo "  ✅ Created README: $readme_path"
    fi
done

echo ""
echo "🔌 Plugin Configuration Summary:"
echo "  Core Plugins: 6"
echo "  Community Plugins: 11"
echo "  Total Plugins: 17"

echo ""
echo "📋 Next Steps:"
echo "1. Open Obsidian and create a new vault in this directory"
echo "2. Go to Settings → Community plugins"
echo "3. Toggle 'Community plugins' ON"
echo "4. Install the plugins listed in the configuration"
echo "5. Configure each plugin using the settings in obsidian-config.json"
echo "6. Set up hotkeys as specified in the configuration"

echo ""
echo "📚 Documentation:"
echo "- Plugin Setup Guide: how-to/PLUGIN_SETUP.md"
echo "- Quick Add Workflow: how-to/QUICK_ADD_WORKFLOW.md"
echo "- Obsidian Guide: how-to/OBSIDIAN_GUIDE.md"

echo ""
echo "✅ Setup script completed!"
echo "🎯 Your optimized Obsidian vault is ready for maximum productivity!"
