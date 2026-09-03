#!/usr/bin/env node

/**
 * Obsidian Vault Setup Script
 * Automates the configuration of the optimized 17-plugin setup
 */

const fs = require("fs");
const path = require("path");

// Load configuration
const config = JSON.parse(fs.readFileSync("obsidian-config.json", "utf8"));

console.log("🚀 Setting up Obsidian Vault with optimized configuration...\n");

// Create folder structure
console.log("📁 Creating folder structure...");
Object.entries(config.folders).forEach(([name, folderPath]) => {
  if (!fs.existsSync(folderPath)) {
    fs.mkdirSync(folderPath, { recursive: true });
    console.log(`  ✅ Created: ${folderPath}`);
  } else {
    console.log(`  ⚠️  Exists: ${folderPath}`);
  }
});

console.log("\n🔌 Plugin Configuration Summary:");
console.log(`  Core Plugins: 15`);
console.log(`  Community Plugins: 17`);
console.log(`  Total Plugins: 32`);

console.log("\n📋 Next Steps:");
console.log("1. Open Obsidian and create a new vault in this directory");
console.log("2. Go to Settings → Community plugins");
console.log('3. Toggle "Community plugins" ON');
console.log("4. Install the plugins listed in the configuration");
console.log(
  "5. Configure each plugin using the settings in obsidian-config.json"
);
console.log("6. Set up hotkeys as specified in the configuration");

console.log("\n📚 Documentation:");
console.log("- Plugin Setup Guide: how-to/PLUGIN_SETUP.md");
console.log("- Quick Add Workflow: how-to/QUICK_ADD_WORKFLOW.md");
console.log("- Obsidian Guide: how-to/OBSIDIAN_GUIDE.md");

console.log("\n✅ Setup script completed!");
console.log(
  "🎯 Your optimized Obsidian vault is ready for maximum productivity!"
);
