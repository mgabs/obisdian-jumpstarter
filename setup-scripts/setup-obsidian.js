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

// Create README files for each folder
const folderReadmes = {
  "00-Inbox/": "Quick capture point for new items",
  "01-Daily/": "Daily notes and planning",
  "02-Weekly/": "Weekly planning and review",
  "03-Monthly/": "Monthly planning and review",
  "04-Yearly/": "Yearly planning and review",
  "04-Projects/": "Active project management",
  "05-People/": "People and contact management",
  "06-Meetings/": "Meeting notes and records",
  "07-Knowledge/": "Knowledge base and reference",
  "08-Study/": "Study materials and notes",
  "10-Attachments/": "Images, files, and media",
  "templates/": "Note templates and automation",
  "12-Archive/": "Archived and completed items",
};

Object.entries(folderReadmes).forEach(([folder, description]) => {
  const readmePath = path.join(folder, "README.md");
  if (!fs.existsSync(readmePath)) {
    fs.writeFileSync(
      readmePath,
      `# ${folder.replace("/", "")}\n\n${description}\n`
    );
    console.log(`  ✅ Created README: ${readmePath}`);
  }
});

console.log("\n🔌 Plugin Configuration Summary:");
console.log(`  Core Plugins: 6`);
console.log(`  Community Plugins: 11`);
console.log(`  Total Plugins: 17`);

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
