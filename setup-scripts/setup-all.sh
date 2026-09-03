#!/bin/bash

# Master Obsidian Vault Setup Script
# Runs all setup scripts in the correct order

echo "🚀 Starting Complete Obsidian Vault Setup..."
echo "=============================================="
echo ""

# Check if we're in the right directory
if [ ! -f "README.md" ]; then
    echo "❌ Error: Please run this script from the vault root directory"
    echo "   (The directory containing README.md)"
    exit 1
fi

# Step 1: Set up folder structure
echo "📁 Step 1: Setting up folder structure..."
echo "----------------------------------------"
if [ -f "setup-scripts/setup-folders.sh" ]; then
    ./setup-scripts/setup-folders.sh
    echo ""
else
    echo "❌ Error: setup-scripts/setup-folders.sh not found"
    exit 1
fi

# Step 2: Set up plugins and configuration
echo "🔌 Step 2: Setting up plugins and configuration..."
echo "------------------------------------------------"
if [ -f "setup-scripts/setup-obsidian.sh" ]; then
    ./setup-scripts/setup-obsidian.sh
    echo ""
else
    echo "❌ Error: setup-scripts/setup-obsidian.sh not found"
    exit 1
fi

# Step 3: Verify setup
echo "✅ Step 3: Verifying setup..."
echo "----------------------------"

# Check if main folders exist
required_folders=(
    "00-Inbox"
    "01-Daily"
    "09-Templates"
    "how-to"
    "setup-scripts"
)

missing_folders=()
for folder in "${required_folders[@]}"; do
    if [ ! -d "$folder" ]; then
        missing_folders+=("$folder")
    fi
done

if [ ${#missing_folders[@]} -eq 0 ]; then
    echo "  ✅ All required folders created successfully"
else
    echo "  ❌ Missing folders: ${missing_folders[*]}"
    exit 1
fi

# Check if configuration files exist
required_files=(
    "setup-scripts/obsidian-config.json"
    "09-Templates/daily_note_template.md"
    "how-to/PLUGIN_SETUP.md"
)

missing_files=()
for file in "${required_files[@]}"; do
    if [ ! -f "$file" ]; then
        missing_files+=("$file")
    fi
done

if [ ${#missing_files[@]} -eq 0 ]; then
    echo "  ✅ All required files present"
else
    echo "  ❌ Missing files: ${missing_files[*]}"
    exit 1
fi

# Final summary
echo ""
echo "🎉 Setup Complete!"
echo "=================="
echo ""
echo "📊 Summary:"
echo "  • Folders created: $(find . -maxdepth 1 -type d | wc -l | tr -d ' ')"
echo "  • Configuration files: $(find setup-scripts -name "*.json" | wc -l | tr -d ' ')"
echo "  • Setup scripts: $(find setup-scripts -name "setup-*" | wc -l | tr -d ' ')"
echo "  • Templates: $(find 09-Templates -name "*.md" | wc -l | tr -d ' ')"
echo "  • Documentation: $(find how-to -name "*.md" | wc -l | tr -d ' ')"
echo ""
echo "🎯 Next Steps:"
echo "1. Open Obsidian"
echo "2. Create a new vault in this directory"
echo "3. Go to Settings → Community plugins"
echo "4. Toggle 'Community plugins' ON"
echo "5. Install the 17 community plugins listed in setup-scripts/obsidian-config.json"
echo "6. Configure each plugin using the provided settings"
echo ""
echo "📚 Documentation:"
echo "  • Plugin Setup: how-to/PLUGIN_SETUP.md"
echo "  • Quick Add Workflow: how-to/QUICK_ADD_WORKFLOW.md"
echo "  • Configuration Files: how-to/CONFIG_README.md"
echo ""
echo "🚀 Your optimized Obsidian vault is ready for maximum productivity!"
echo ""
echo "Happy note-taking! 📝"
