# Quick Add Workflow Guide

## 🚀 Overview

Quick Add is your rapid capture system for getting thoughts, tasks, events, and ideas into Obsidian with minimal friction. This guide covers the complete workflow from capture to organization.

## 📋 Available Templates

### 1. Quick Add Template

**Purpose**: General purpose capture for any type of content
**Use When**: You're not sure what type of content you're capturing
**Hotkey**: `Ctrl/Cmd + Shift + A`

**Features**:

- Auto-populated date, time, type, priority
- Quick action checklists
- Move to appropriate folder options
- Smart tagging system

### 2. Quick Task Template

**Purpose**: Task-specific capture with project integration
**Use When**: You have a specific task to capture
**Hotkey**: `Ctrl/Cmd + Shift + T`

**Features**:

- Task-specific fields (priority, due date, project)
- Subtask creation
- Context prompts (why, dependencies, resources)
- Quick priority and due date setting

### 3. Quick Event Template

**Purpose**: Event-specific capture with calendar integration
**Use When**: You have an event, meeting, or appointment
**Hotkey**: `Ctrl/Cmd + Shift + E`

**Features**:

- Event-specific fields (type, attendees, location)
- Quick event type setting
- Calendar integration
- Preparation checklists

### 4. Quick Idea Template

**Purpose**: Idea-specific capture with development tracking
**Use When**: You have an idea or concept to capture
**Hotkey**: `Ctrl/Cmd + Shift + I`

**Features**:

- Idea-specific fields (category, priority)
- Problem/solution framework
- Implementation planning
- Development tracking

## 🔄 Complete Workflow

### Step 1: Capture

1. **Choose the right template** based on content type
2. **Use hotkey** for quick access
3. **Fill in basic information** (title, type, priority)
4. **Add content** in the main section
5. **Save** to inbox

### Step 2: Process (Daily)

1. **Review inbox** during daily planning
2. **Categorize content** using quick actions
3. **Move to appropriate folders**:
   - Projects → `02-Projects/`
   - Knowledge → `04-Knowledge/`
   - People → `05-Systems/People/`
   - Meetings → `02-Projects/Meetings/`

### Step 3: Organize

1. **Add proper tags** for filtering
2. **Link to related content** using `[[]]`
3. **Create follow-up tasks** if needed
4. **Update project status** if applicable

### Step 4: Review (Weekly)

1. **Review processed items** for completeness
2. **Archive completed items** to `20-Archive/`
3. **Update project status** based on new information
4. **Clean up inbox** for next week

## 🎯 Best Practices

### Capture Phase

- **Capture immediately** - Don't wait to organize
- **Use the right template** - Match content to template type
- **Be specific with titles** - Make them searchable
- **Add context** - Why is this important?

### Processing Phase

- **Process daily** - Don't let inbox pile up
- **Use quick actions** - Built-in checklists guide you
- **Link everything** - Connect to related content
- **Set priorities** - Use the priority system

### Organization Phase

- **Move to right folders** - Use the folder structure
- **Add proper tags** - For easy filtering later
- **Create follow-ups** - Turn ideas into actions
- **Update projects** - Keep project status current

## 🔧 Configuration

### Plugin Settings

1. Go to Settings → Community plugins → Quick Add
2. Configure:
   - **Default folder**: `00-Inbox/`
   - **Default template**: `Quick Add Template`
   - **Hotkey**: `Ctrl/Cmd + Shift + A`
   - **Enable template selection**: ON
   - **Show template preview**: ON

### Custom Hotkeys

Set up additional hotkeys for specific templates:

- **Quick Task**: `Ctrl/Cmd + Shift + T`
- **Quick Event**: `Ctrl/Cmd + Shift + E`
- **Quick Idea**: `Ctrl/Cmd + Shift + I`

### Template Customization

1. **Edit templates** in `09-Templates/` folder
2. **Add custom fields** as needed
3. **Update quick actions** for your workflow
4. **Test templates** before using

## 📊 Inbox Management

### Daily Inbox Review

1. **Morning review** - Check new items
2. **Categorize items** - Use quick actions
3. **Move to folders** - Organize by type
4. **Create follow-ups** - Turn into tasks

### Weekly Inbox Cleanup

1. **Review all items** - Ensure nothing missed
2. **Archive completed** - Move to archive
3. **Update projects** - Link to project notes
4. **Clean up tags** - Remove unused tags

### Inbox Analytics

```dataview
TABLE WITHOUT ID
  choice(contains(type, "task"), "Task", choice(contains(type, "event"), "Event", choice(contains(type, "idea"), "Idea", "General"))) as "Type",
  length(rows) as "Count"
FROM "00-Inbox"
GROUP BY choice(contains(type, "task"), "Task", choice(contains(type, "event"), "Event", choice(contains(type, "idea"), "Idea", "General")))
SORT "Count" DESC
```

## 🚨 Common Issues

### Templates Not Working

- **Check file location** - Ensure templates are in `09-Templates/` folder
- **Verify syntax** - Check template variable syntax
- **Restart plugin** - Disable and re-enable Quick Add

### Hotkeys Not Working

- **Check conflicts** - Look for conflicting hotkeys
- **Verify plugin enabled** - Ensure Quick Add is enabled
- **Check system shortcuts** - Avoid system-level conflicts

### Content Not Saving

- **Check folder permissions** - Ensure write access
- **Verify template syntax** - Check for syntax errors
- **Check plugin status** - Ensure plugin is working

## 📈 Advanced Usage

### Custom Templates

Create specialized templates for your specific needs:

- **Quick Meeting**: Meeting-specific capture
- **Quick Project**: Project-specific capture
- **Quick Study**: Study material capture

### Integration with Other Plugins

- **Tasks Plugin**: Convert quick adds to tasks
- **Calendar Plugin**: Convert quick adds to events
- **Dataview**: Query quick add content

### Automation

- **Templater**: Use Templater for dynamic content
- **QuickAdd**: Use QuickAdd for complex workflows
- **Hotkeys**: Set up custom hotkeys for common actions

## 🎉 Success Metrics

### Capture Efficiency

- **Time to capture** - Should be under 30 seconds
- **Template usage** - Use appropriate templates
- **Inbox size** - Keep under 20 items

### Processing Efficiency

- **Daily processing** - Process inbox daily
- **Organization rate** - 80%+ items properly organized
- **Follow-up rate** - 60%+ items have follow-ups

### Content Quality

- **Searchability** - Items should be easily findable
- **Linkage** - Items should be connected to related content
- **Completeness** - Items should have sufficient context

This Quick Add workflow ensures you can capture anything quickly while maintaining organization and follow-through.
