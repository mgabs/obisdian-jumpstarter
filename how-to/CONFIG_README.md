# Obsidian Configuration Files

This directory contains automated configuration files for setting up the optimized Obsidian vault with 17 essential plugins.

## 📁 Configuration Files

### `obsidian-config.json`

Complete configuration file containing all plugin settings, hotkeys, and folder structure.

**Includes:**

- Core plugin settings (6 plugins)
- Community plugin settings (11 plugins)
- Hotkey configurations
- Folder structure definitions
- Template paths

### Setup Scripts

#### `setup-obsidian.sh` (macOS/Linux)

```bash
./setup-obsidian.sh
```

#### `setup-obsidian.ps1` (Windows)

```powershell
.\setup-obsidian.ps1
```

#### `setup-obsidian.js` (Node.js)

```bash
node setup-obsidian.js
```

## 🚀 Quick Start

### Option 1: Automated Setup

1. Run the appropriate setup script for your OS
2. Open Obsidian and create a new vault in this directory
3. Follow the setup instructions displayed by the script

### Option 2: Manual Setup

1. Open Obsidian and create a new vault in this directory
2. Go to Settings → Community plugins
3. Toggle "Community plugins" ON
4. Install plugins listed in `obsidian-config.json`
5. Configure each plugin using the provided settings

## 🔧 Configuration Details

### Core Plugins (6)

- **Daily Notes**: Automated daily note creation
- **Command Palette**: Quick access to commands
- **Graph View**: Visual note connections
- **Outgoing Links**: See where notes link to
- **Backlinks**: See what links to current note
- **Tag Pane**: Visual tag management

### Community Plugins (17)

- **Dataview** + **Dataview Autocompletion**: queries and inline fields
- **Templater**: templates in `09-Templates/`
- **Tasks** + **Tasks Calendar Wrapper**: dataview task format, calendar view
- **Calendar**, **Periodic Notes**: daily notes (`YYYY-MM-DD dddd`)
- **QuickAdd**: capture → Inbox / Calendar / People
- **Omnisearch**, **Outliner**, **Tag Wrangler**, **Click Hint**
- **Excalidraw**, **Draw.io**, **PlantUML**, **Mermaid Tools**: diagrams
- **Local REST API**: backs the `obsidian` MCP server (agent write path)

## 📋 Hotkeys

| Action          | Hotkey                 |
| --------------- | ---------------------- |
| Command Palette | `Ctrl/Cmd + P`         |
| Graph View      | `Ctrl/Cmd + G`         |
| Outgoing Links  | `Ctrl/Cmd + Shift + O` |
| Backlinks       | `Ctrl/Cmd + Shift + B` |
| Tag Pane        | `Ctrl/Cmd + Shift + T` |
| Quick Add       | `Ctrl/Cmd + Shift + A` |
| Omnisearch      | `Ctrl/Cmd + Shift + O` |

## 📁 Folder Structure

```
00-Inbox/              # Rapid capture (process within 48h)
01-Daily/              # One note per day
02-Projects/           # Active projects
03-Canvas/             # Visual workspaces
04-Knowledge/          # Evergreen reference (media in attachments/)
05-Systems/            # Tasks, Calendar, People, Obsidian, Tags, Attachments
09-Templates/          # Templates (+ Examples/)
20-Archive/            # Completed / historical
```

## 🎯 Benefits

- **Optimized Performance**: 17 essential plugins (reduced from 22)
- **No Conflicts**: Removed duplicate functionality
- **Streamlined Setup**: Automated configuration
- **Maximum Productivity**: Focus on essential features
- **Easy Maintenance**: Fewer plugins to manage

## 📚 Documentation

- **Plugin Setup Guide**: `how-to/PLUGIN_SETUP.md`
- **Quick Add Workflow**: `how-to/QUICK_ADD_WORKFLOW.md`
- **Obsidian Guide**: `how-to/OBSIDIAN_GUIDE.md`

## 🔄 Updates

To update the configuration:

1. Modify `obsidian-config.json`
2. Run the setup script again
3. Update plugin settings in Obsidian

## 🆘 Troubleshooting

### Common Issues

1. **Scripts not running**: Check file permissions
2. **Plugins not loading**: Restart Obsidian
3. **Settings not saving**: Check file permissions
4. **Performance issues**: Disable unused plugins

### Support

- Check the documentation in `how-to/` folder
- Review plugin settings in `obsidian-config.json`
- Ensure all required folders exist

---

**Created**: 2024-01-15
**Version**: 1.0
**Plugins**: 17 (6 Core + 11 Community)
