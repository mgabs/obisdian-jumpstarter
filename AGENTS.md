# Notes Vault — LLM Instructions

Obsidian vault. Personal knowledge/task system. Read this before creating, moving, or querying notes.

## Folder Layout (authoritative — ignore older numbering in legacy docs)

| Folder | Purpose | Rules |
|---|---|---|
| `00-Inbox/` | Rapid capture, temporary | Process to a real folder within 48h. Should be near-empty. |
| `01-Daily/` | One note per day | Filename `YYYY-MM-DD dddd.md` (e.g. `2026-08-17 Monday.md`). Created via Periodic Notes from `09-Templates/daily_note_template.md`. |
| `02-Projects/` | Active, finite endeavours | One note per project; subfolder if the project has satellite notes. Frontmatter `status: Active` drives dashboards. |
| `03-Canvas/` | Visual workspaces (Canvas / Excalidraw / Draw.io) | Currently empty. |
| `04-Knowledge/` | Evergreen reference, guides, bookmarks | Media in `04-Knowledge/attachments/`. |
| `05-Systems/` | Vault machinery | `Tasks/` (dashboards + system task lists), `Calendar/` (event notes `YYYY-MM-DD - Title.md`), `People/` (one note per person), `Obsidian/` (setup guides), `Tags/`, `Attachments/`. |
| `09-Templates/` | Templater/QuickAdd templates | `Examples/` holds sample filled notes. Don't put real content here. |
| `20-Archive/` | Completed / historical | Dashboards exclude this folder (`FROM !"20-Archive"`). Never query it unless asked about history. |

## Note Conventions

**Frontmatter** (YAML) on most typed notes: `status`, `priority`, `tags`, `created`/`startDate`, `dueDate`, `topic`/`category` (knowledge), `eventType`/`date`/`location` (events). Tags also repeated in a trailing `## Tags` section — keep both in sync.

**Inline Dataview fields** (`Key:: value`) are the "Signals & Anchors" retrieval layer — prefer filtering on these over full-text search:
- `Owner:: [[Person]]` — who is accountable
- `Mandate:: [[Strategic Pillar]]` — why the work exists
- `Status:: Active|Handover|Stalled|Completed`
- `Rationale::` — prefix for decisions
- `Role:: [[Role]]` — person → function
- Person notes carry `#Person/FirstNameLastName` tag as their anchor.

**Tasks** use the Tasks plugin in **dataview format**: `- [ ] text (due:: YYYY-MM-DD) (priority:: High)`, completion stamped as `[completion:: YYYY-MM-DD]`. Emoji format (📅) appears in older notes — don't convert, but write new tasks in dataview format. Priority values: `High|Medium|Low`.

**Links**: wiki-links `[[Note]]`. `alwaysUpdateLinks` is on — move files via Obsidian/MCP tools, not raw `mv`, to keep links intact.

**Naming**: Title Case, spaces allowed. Meetings/events: `YYYY-MM-DD - Topic.md`. People: `FirstName LastName.md`.

**Tag taxonomy** (hierarchical where useful): `#project/active`, `#meeting`, `#knowledge`, `#daily`, `#task`, `#inbox`, `#event`, `#Person/Name`. Daily notes auto-tag `#YYYY #WW #MM #MMMM #dddd`.

## Dashboards (Dataview-driven, don't hand-edit results)

- `05-Systems/Tasks/Global Dashboard.md` — overdue/high, next 7 days, per-project, inbox. Any task with `due::` anywhere outside `20-Archive` shows up here.
- `05-Systems/Tasks/System Tasks.md` — maintenance tasks for the vault itself.
- `05-Systems/Tasks/Q<quarter><year>.md` — quarterly plan for the current role/focus.
- `05-Systems/Calendar/📅 Calendar Dashboard.md` — events.
- Daily note embeds inbox tasks + project milestones due within 14 days.

## Plugins That Matter

Dataview (queries + inline fields), Tasks (dataview task format), Templater (`{{date}}`/`<% tp %>`), Periodic Notes (daily), QuickAdd (capture → Inbox/Calendar/People), Calendar, Omnisearch, Excalidraw, Draw.io, PlantUML, Mermaid, Tag Wrangler, **Local REST API** (backs the `obsidian` MCP server — preferred write path for agents).

## Templates → Use When

| Template | For |
|---|---|
| `daily_note_template` | auto via Periodic Notes |
| `meeting_template` | meetings (has `project`, `meetingType`, decisions, action items) |
| `project_template` | new project (Owner/Mandate/Status fields, gantt, task query) |
| `person_template` / `quick_person` | new person |
| `knowledge_template` | evergreen article |
| `event_template` / `quick_event_template` | calendar events |
| `inbox_item_template`, `quick_task_template`, `quick_idea_template` | capture |
| `scrum_epic_template`, `scrum_feature_template`, `study_template`, `canvas_template`, `weekly_calendar_template`, `journal_template` | as named |

## Agent Rules

1. **Search before create** — check `04-Knowledge/` and `02-Projects/` for an existing note; append rather than duplicate.
2. **New content goes to `00-Inbox/`** unless the destination is unambiguous.
3. **Use templates** for typed notes; fill frontmatter + `Owner::`/`Mandate::`/`Status::` where applicable.
4. **Never edit `20-Archive/`** or `09-Templates/Examples/`.
5. **Prefer Obsidian MCP tools** (`search_notes`, `create_note`, `move_note`, `execute_dataview_query`) over shell — they preserve links and respect the vault index.
6. **No personal data in meta/instruction files** (this file, `how-to/`, templates).
7. **Conflicts**: if a guide in `05-Systems/Obsidian/` disagrees with this file, this file wins.
