# 🧠 Obsidian Vault Jumpstarter

Folder layout, templates, plugin list and LLM instructions cloned from a working daily-driver vault. Clone, run one script, open in Obsidian.

## Quick Start

```bash
./setup-scripts/setup-all.sh        # macOS/Linux (Windows: setup-all.bat)
# then: Obsidian → Open folder as vault → Settings → Community plugins → install the 17 listed in setup-scripts/obsidian-config.json
```

Manual path: `how-to/OBSIDIAN_GUIDE.md` → `how-to/PLUGIN_SETUP.md`.

## Structure

```
00-Inbox/          # Rapid capture, process within 48h
01-Daily/          # One note per day (YYYY-MM-DD dddd.md, via Periodic Notes)
02-Projects/       # Active, finite endeavours; status: Active drives dashboards
03-Canvas/         # Canvas / Excalidraw / Draw.io workspaces
04-Knowledge/      # Evergreen reference; media in attachments/
05-Systems/        # Vault machinery
  Tasks/           #   Global Dashboard + system task lists
  Calendar/        #   Event/meeting notes (YYYY-MM-DD - Title.md) + Calendar Dashboard
  People/          #   One note per person (#Person/Name anchor)
  Obsidian/        #   Copy of how-to/ inside the vault
  Tags/  Attachments/
09-Templates/      # Templater/QuickAdd templates; Examples/ holds sample notes
20-Archive/        # Completed/historical; dashboards exclude it
AGENTS.md          # Rules for LLM agents working in the vault
how-to/            # Setup guides and workflows
setup-scripts/     # Folder + plugin setup, obsidian-config.json
```

Full conventions (frontmatter, inline `Owner::`/`Mandate::`/`Status::` fields, task format, tag taxonomy): **[AGENTS.md](AGENTS.md)** and **[how-to/VAULT_STRUCTURE.md](how-to/VAULT_STRUCTURE.md)**.

## Plugins

**Community (17):** Dataview, Dataview Autocompletion, Templater, Tasks, Tasks Calendar Wrapper, Calendar, Periodic Notes, QuickAdd, Omnisearch, Outliner, Tag Wrangler, Click Hint, Excalidraw, Draw.io, PlantUML, Mermaid Tools, Local REST API.

**Core:** File explorer, Quick switcher, Graph, Canvas, Outgoing links, Tag pane, Footnotes, Page preview, Command palette, Slash commands, Bookmarks, Slides, File recovery, Bases. Core *Daily notes* is off; Periodic Notes owns daily notes.

Plugin IDs and folder settings: `setup-scripts/obsidian-config.json`.

## Templates (`09-Templates/`)

| Template | For |
|---|---|
| `daily_note_template` | auto via Periodic Notes |
| `meeting_template`, `event_template`, `quick_event_template` | meetings / calendar events → `05-Systems/Calendar/` |
| `project_template` | new project (Owner/Mandate/Status, gantt, task query) |
| `person_template`, `quick_person` | new person → `05-Systems/People/` |
| `knowledge_template`, `study_template` | evergreen articles → `04-Knowledge/` |
| `inbox_item_template`, `quick_task_template`, `quick_idea_template`, `quick_add_template` | capture → `00-Inbox/` |
| `scrum_epic_template`, `scrum_feature_template`, `canvas_template`, `weekly_calendar_template`, `journal_template` | as named |

## Documentation

- [Obsidian Guide](how-to/OBSIDIAN_GUIDE.md) · [Vault Structure](how-to/VAULT_STRUCTURE.md) · [Plugin Setup](how-to/PLUGIN_SETUP.md) · [Config Files](how-to/CONFIG_README.md)
- [QuickAdd Workflow](how-to/QUICK_ADD_WORKFLOW.md) · [Task Automation](how-to/TASK_AUTOMATION_GUIDE.md) · [Dataview Queries](how-to/Dataview%20Queries.md) · [Calendar View](how-to/CALENDAR_VIEW.md)
- [Workflows](how-to/WORKFLOWS.md) · [Canvas Features](how-to/CANVAS_FEATURES.md) · [Feature Demo](how-to/VAULT_FEATURES_DEMONSTRATION.md) · [Example Tasks](how-to/EXAMPLE_TASK_USAGE.md)
- [Update Log](how-to/UPDATE_LOG.md)

Sample content (Avengers-themed) lives in the numbered folders and `09-Templates/Examples/` — delete it once you start.

**License**: MIT
