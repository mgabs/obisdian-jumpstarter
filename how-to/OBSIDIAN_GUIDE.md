# Obsidian Productivity System - Complete Setup Guide

> **🎯 Goal**: Transform Obsidian into a comprehensive productivity system for notes, planning, and task management across 7 key use cases.

## 📋 Table of Contents

1. [🚀 Getting Started](#-getting-started)
2. [📁 Vault Structure & Organization](#-vault-structure--organization)
3. [⚙️ Core Plugins Setup](#️-core-plugins-setup)
4. [🔌 Essential Community Plugins](#-essential-community-plugins)
5. [📝 Use Case Workflows](#-use-case-workflows)
6. [🔗 Linking Strategies](#-linking-strategies)
7. [📱 Mobile & Cross-Platform Setup](#-mobile--cross-platform-setup)
8. [🤖 Automation & Task Management](#-automation--task-management)

## 🚀 Getting Started

### Step 1: Installation

1. **Download Obsidian**

   - Go to [obsidian.md](https://obsidian.md)
   - Download for your platform (Windows, macOS, Linux, iOS, Android)
   - Install the application

2. **Create Your Vault**
   - Open Obsidian
   - Click "Create vault"
   - Choose a location you can easily access and backup
   - Name your vault (e.g., "My Productivity System")

### Step 2: Initial Configuration

1. **Enable Safe Mode** (temporarily)

   - Go to Settings → About
   - Toggle "Safe mode" ON
   - This prevents community plugins while you learn basics

2. **Configure Appearance**

   - Go to Settings → Appearance
   - Choose a theme (recommend "Minimal" or "Things")
   - Adjust font size and line height to your preference

3. **Set Up Editor**

   - Go to Settings → Editor
   - Enable "Strict line breaks"
   - Enable "Show line numbers"
   - Enable "Show frontmatter"

4. **Configure Files & Links**
   - Go to Settings → Files & Links
   - Enable "Use [[Wikilinks]]"
   - Enable "Automatically update internal links"
   - Set "New link format" to "Shortest path when possible"

## 📁 Vault Structure & Organization

### Step 3: Create Folder Structure

Create these 11 folders in your vault root directory:

```
📁 00-Inbox/              # Quick capture area
📁 01-Daily/              # Daily notes
📁 02-Journals/           # Personal journals
📁 03-Projects/           # Active projects
📁 04-People/             # People profiles
📁 05-Meetings/           # Meeting notes
📁 06-Knowledge/          # Knowledge base
📁 07-Study/              # Study materials
📁 08-Archive/            # Completed items
📁 09-Templates/          # Note templates
📁 10-Attachments/        # Images, PDFs, etc.
📁 11-Databases/          # Structured data
📁 12-Canvas/             # Visual workspaces and canvases
```

**Why this structure?**

- **Numbered prefixes** ensure consistent ordering
- **Logical grouping** by content type and workflow
- **Scalable design** that grows with your needs
- **Clear purposes** for each folder

### Naming Conventions

- **Daily Notes**: `YYYY-MM-DD` (e.g., `2024-01-15`)
- **Projects**: `Project Name - Status` (e.g., `Website Redesign - Active`)
- **People**: `FirstName LastName` (e.g., `John Smith`)
- **Meetings**: `YYYY-MM-DD - Meeting Topic` (e.g., `2024-01-15 - Team Standup`)
- **Knowledge**: `Topic - Category` (e.g., `JavaScript - Programming`)

### Tag System

- `#active` - Currently active items
- `#project` - Project-related content
- `#meeting` - Meeting notes
- `#study` - Study materials
- `#personal` - Personal content
- `#work` - Work-related content
- `#idea` - Ideas and concepts
- `#reference` - Reference materials

## ⚙️ Core Plugins Setup

### Step 4: Enable Essential Core Plugins

These are built-in plugins that provide the foundation for your productivity system.

#### 1. Daily Notes

**What it does**: Automatically creates daily note templates with consistent formatting.

**Setup Steps**:

1. Go to Settings → Core plugins
2. Find "Daily notes" and toggle it ON
3. Click the gear icon to configure:
   - **Date format**: `YYYY-MM-DD`
   - **New file location**: `01-Daily/`
   - **Template file location**: `09-Templates/Daily Note Template`
4. Click "Save" to apply settings

#### 2. Templates

**What it does**: Inserts pre-made templates into notes with a single hotkey.

**Setup Steps**:

1. Go to Settings → Core plugins
2. Find "Templates" and toggle it ON
3. Click the gear icon to configure:
   - **Template folder location**: `09-Templates/`
   - **Date format**: `YYYY-MM-DD`
   - **Time format**: `HH:mm`
4. Set hotkey: `Ctrl/Cmd + T`

#### 3. Graph View

**What it does**: Creates a visual representation of note connections and relationships.

**Setup Steps**:

1. Go to Settings → Core plugins
2. Find "Graph view" and toggle it ON
3. Open graph view with `Ctrl/Cmd + G`
4. Configure display options:
   - **Show attachments**: ON
   - **Show orphans**: ON
   - **Show arrows**: ON

#### 4. Outgoing Links

**What it does**: Shows all links from the current note to other notes.

**Setup Steps**:

1. Go to Settings → Core plugins
2. Find "Outgoing links" and toggle it ON
3. Links will appear in the right sidebar

#### 5. Backlinks

**What it does**: Shows all notes that link to the current note.

**Setup Steps**:

1. Go to Settings → Core plugins
2. Find "Backlinks" and toggle it ON
3. Backlinks will appear in the right sidebar

#### 6. Tag Pane

**What it does**: Provides a visual interface for browsing and managing tags.

**Setup Steps**:

1. Go to Settings → Core plugins
2. Find "Tag pane" and toggle it ON
3. Tags will appear in the left sidebar

## 🔌 Essential Community Plugins

### Step 5: Install Community Plugins

**Important**: Disable Safe Mode first!

1. Go to Settings → About
2. Toggle "Safe mode" OFF
3. Go to Settings → Community plugins
4. Toggle "Community plugins" ON

#### 1. Dataview

**What it does**: Query and display data from your notes using SQL-like syntax.

**Why essential**: Automatically aggregates tasks, creates dynamic lists, and builds dashboards.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Dataview"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Dataview
2. Configure settings:
   - **Enable JavaScript**: ON
   - **Enable inline queries**: ON
   - **Enable inline JavaScript**: ON

#### 2. Templater

**What it does**: Advanced template system with dynamic content, variables, and user input.

**Why essential**: Creates smart templates with dynamic dates, user prompts, and file operations.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Templater"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Templater
2. Set template folder: `09-Templates/`
3. Configure settings:
   - **Enable System Commands**: ON
   - **Enable User System Commands**: ON
   - **Enable JavaScript**: ON

#### 3. Tasks

**What it does**: Advanced task management with due dates, priorities, and automatic aggregation.

**Why essential**: Provides powerful todo management with automatic aggregation and filtering.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Tasks"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Tasks
2. Configure settings:
   - **Global filter**: `#task`
   - **Remove global filter from description**: ON
   - **Use filename as fallback for heading**: ON

#### 4. Calendar

**What it does**: Visual calendar for daily notes with quick navigation.

**Why essential**: Provides intuitive navigation between daily notes and visual representation of activity.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Calendar"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Calendar
2. Configure settings:
   - **Calendar root**: `01-Daily/`
   - **Date format**: `YYYY-MM-DD`
   - **Show week numbers**: ON
   - **Show today highlight**: ON

#### 5. Periodic Notes

**What it does**: Create weekly, monthly, and yearly notes with templates.

**Why essential**: Extends daily notes for longer-term planning and reflection.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Periodic Notes"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Periodic Notes
2. Configure settings:
   - **Weekly notes**: Enable, format `YYYY-[W]WW`, folder `02-Journals/`
   - **Monthly notes**: Enable, format `YYYY-MM`, folder `02-Journals/`
   - **Yearly notes**: Enable, format `YYYY`, folder `02-Journals/`

#### 6. Quick Add

**What it does**: Rapidly capture thoughts and create notes with minimal friction.

**Why essential**: Reduces friction in note creation and enables rapid capture of ideas and tasks.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Quick Add"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Quick Add
2. Configure settings:
   - **Default folder**: `00-Inbox/`
   - **Default template**: `Quick Note Template`
   - **Hotkey**: `Ctrl/Cmd + Shift + A`

#### 7. Kanban

**What it does**: Visual project boards with drag-and-drop functionality.

**Why essential**: Provides visual project management and task organization.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Kanban"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Kanban
2. Configure settings:
   - **Default board location**: `03-Projects/`
   - **Default board template**: `Kanban Template`
   - **Enable drag and drop**: ON

#### 8. Excalidraw

**What it does**: Hand-drawn style diagrams and sketches with collaborative editing.

**Why essential**: Visual thinking and diagramming for complex concepts.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Excalidraw"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Excalidraw
2. Configure settings:
   - **Default folder**: `09-Attachments/`
   - **Enable auto-save**: ON
   - **Enable collaborative editing**: ON

#### 9. Better Command Palette

**What it does**: Enhanced command palette with fuzzy search, categories, and custom commands.

**Why essential**: Improves navigation and command discovery for power users.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Better Command Palette"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Better Command Palette
2. Configure settings:
   - **Enable fuzzy search**: ON
   - **Show command categories**: ON
   - **Enable custom commands**: ON

#### 10. Dataview Autocomplete

**What it does**: Provides autocomplete suggestions for Dataview queries and field names.

**Why essential**: Improves Dataview query writing efficiency and reduces syntax errors.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Dataview Autocomplete"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Dataview Autocomplete
2. Configure settings:
   - **Enable field autocomplete**: ON
   - **Enable function autocomplete**: ON
   - **Show suggestions on typing**: ON

#### 11. Git (Obsidian Git)

**What it does**: Version control integration with Git for tracking changes and collaboration.

**Why essential**: Enables version control, backup, and collaboration for team workflows.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Obsidian Git"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Obsidian Git
2. Configure settings:
   - **Auto-save interval**: 20 minutes
   - **Auto-pull interval**: 5 minutes
   - **Auto-push**: ON
   - **Commit message**: "vault backup: {{date}}"

#### 12. Outliner

**What it does**: Enhanced outline navigation with drag-and-drop, folding, and keyboard shortcuts.

**Why essential**: Improves note navigation and organization for long documents.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Outliner"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Outliner
2. Configure settings:
   - **Enable drag and drop**: ON
   - **Enable keyboard shortcuts**: ON
   - **Show outline in sidebar**: ON

#### 13. QueryDash

**What it does**: Advanced query builder for Dataview with visual interface and saved queries.

**Why essential**: Makes complex Dataview queries accessible through visual interface.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "QueryDash"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → QueryDash
2. Configure settings:
   - **Enable visual builder**: ON
   - **Save queries**: ON
   - **Query templates**: ON

#### 9. Database Folder

**What it does**: Create structured databases from folders with table views and filtering.

**Why essential**: Organizes structured data visually and enables powerful data management.

**Installation Steps**:

1. Go to Settings → Community plugins
2. Click "Browse" to open the community plugins browser
3. Search for "Database Folder"
4. Click "Install" then "Enable"
5. Restart Obsidian

**Configuration**:

1. Go to Settings → Community plugins → Database Folder
2. Configure settings:
   - **Default folder**: `11-Databases/`
   - **Enable table views**: ON
   - **Enable filtering**: ON

## 📝 Use Case Workflows

### 1. Daily Notes

**Purpose**: Capture daily activities, tasks, and reflections

**Workflow**:

1. Open daily note (auto-created or via Calendar)
2. Review yesterday's tasks
3. Plan today's priorities
4. Capture thoughts throughout day
5. End-of-day reflection

**Template Elements**:

- Date and weather
- Yesterday's carryover tasks
- Today's priorities
- Meeting schedule
- Notes section
- End-of-day reflection

### 2. Journals

**Purpose**: Personal reflection and emotional processing

**Workflow**:

1. Create journal entry (weekly or as needed)
2. Use journaling prompts
3. Link to related daily notes
4. Review periodically for patterns

**Template Elements**:

- Mood and energy level
- Gratitude list
- Challenges faced
- Lessons learned
- Goals and aspirations

### 3. Projects

**Purpose**: Track and manage active projects

**Workflow**:

1. Create project note with template
2. Break down into tasks
3. Set milestones and deadlines
4. Regular progress updates
5. Archive when complete

**Template Elements**:

- Project overview
- Goals and objectives
- Timeline and milestones
- Task list
- Resources and links
- Progress tracking

### 4. People

**Purpose**: Maintain relationships and contact information

**Workflow**:

1. Create person profile
2. Add contact information
3. Track interactions
4. Note important details
5. Link to related meetings/notes

**Template Elements**:

- Contact information
- Role and relationship
- Interaction history
- Important notes
- Related projects/meetings

### 5. Meeting Notes

**Purpose**: Capture and follow up on meetings

**Workflow**:

1. Create meeting note before meeting
2. Add agenda and attendees
3. Take notes during meeting
4. Extract action items
5. Follow up on tasks

**Template Elements**:

- Meeting details
- Attendees
- Agenda
- Notes
- Action items
- Next steps

### 6. Knowledge Hub

**Purpose**: Build and organize knowledge base

**Workflow**:

1. Capture information as you learn
2. Link related concepts
3. Create MOCs (Maps of Content)
4. Regular review and organization
5. Share and reference

**Template Elements**:

- Topic overview
- Key concepts
- Related topics
- Resources
- Examples
- Questions to explore

### 7. Study

**Purpose**: Organize learning materials and track progress

**Workflow**:

1. Create study notes for topics
2. Use active recall techniques
3. Create practice questions
4. Track progress
5. Review and reinforce

**Template Elements**:

- Learning objectives
- Key concepts
- Examples and practice
- Questions and answers
- Progress tracking
- Review schedule

## 🔗 Linking Strategies

### Internal Linking

- Use `[[Note Name]]` for internal links
- Create meaningful link text: `[[Project Management]]` not `[[project-management]]`
- Link to sections: `[[Note Name#Section]]`

### MOCs (Maps of Content)

- Create index notes for major topics
- Use bullet points and links
- Keep updated as you add content

### Graph View Optimization

- Use consistent naming
- Create hub notes for major topics
- Regular cleanup of orphaned notes

## 📱 Mobile & Cross-Platform Setup

### Mobile Apps

1. Install Obsidian mobile app
2. Sync with cloud service (Obsidian Sync or third-party)
3. Configure mobile-specific settings
4. Use mobile-optimized templates

### Sync Options

1. **Obsidian Sync** (recommended): Official, reliable, secure
2. **Git**: Free, requires technical knowledge
3. **Cloud Storage**: iCloud, Google Drive, Dropbox (manual sync)

## 🤖 Automation & Task Management

### Dataview Queries for Task Management

#### All Pending Tasks

```dataview
TASK
WHERE !completed
SORT due ASC
```

#### Today's Tasks

```dataview
TASK
WHERE !completed AND due = date(today)
SORT priority DESC
```

#### Project Tasks

```dataview
TASK
WHERE !completed AND contains(text, "[[Project Name]]")
SORT due ASC
```

#### Overdue Tasks

```dataview
TASK
WHERE !completed AND due < date(today)
SORT due ASC
```

### Templater Scripts

#### Daily Note with Tasks

````javascript
<%*
const today = tp.date.now("YYYY-MM-DD");
const yesterday = tp.date.now("YYYY-MM-DD", -1);
%>
# <% today %>

## Yesterday's Carryover
```dataview
TASK
FROM "01-Daily/<% yesterday %>"
WHERE !completed
````

## Today's Priorities

- [ ]
- [ ]
- [ ]

## Notes

-

## End of Day Reflection

- What went well?
- What could be improved?
- Tomorrow's focus:

```

### Task Management Workflow
1. **Capture**: Use Quick Add for rapid task entry
2. **Organize**: Assign to projects and set priorities
3. **Review**: Daily and weekly task reviews
4. **Complete**: Mark tasks as done
5. **Archive**: Move completed items to archive

## 🎉 Next Steps

After completing this setup:

1. **Practice daily** - Use the system for 1-2 weeks
2. **Refine workflows** - Adjust based on your needs
3. **Add advanced features** - Explore more plugins and automation
4. **Share knowledge** - Help others set up their systems

## 📚 Additional Resources

- **[VAULT_STRUCTURE.md](./VAULT_STRUCTURE.md)** - Detailed folder organization
- **[PLUGIN_SETUP.md](./PLUGIN_SETUP.md)** - Complete plugin configuration
- **[TASK_AUTOMATION_GUIDE.md](./TASK_AUTOMATION_GUIDE.md)** - Advanced task management
- **[WORKFLOWS.md](./WORKFLOWS.md)** - Detailed workflow routines
- **[EXAMPLE_TASK_USAGE.md](./EXAMPLE_TASK_USAGE.md)** - Practical examples
- **[CALENDAR_VIEW.md](./CALENDAR_VIEW.md)** - Calendar view and events dashboard

This comprehensive guide provides everything needed to transform Obsidian into a powerful productivity system. Start with the core plugins and gradually add community plugins as you become comfortable with the system.
```
