# Task Automation Guide for Obsidian

## Table of Contents

1. [Overview](#overview)
2. [Task Collection Methods](#task-collection-methods)
3. [Dataview Queries for Task Aggregation](#dataview-queries-for-task-aggregation)
4. [Templater Scripts for Automation](#templater-scripts-for-automation)
5. [Daily Template Automation](#daily-template-automation)
6. [Advanced Task Management](#advanced-task-management)
7. [Troubleshooting](#troubleshooting)

## Overview

This guide shows how to automatically collect, organize, and display todos and tasks across your Obsidian vault using Dataview queries and Templater scripts. The system provides:

- **Automatic task collection** from all notes
- **Smart filtering** by date, priority, and project
- **Dynamic daily dashboards** with carryover tasks
- **Project-specific task views**
- **Overdue task alerts**

## Task Collection Methods

### 1. Standard Task Format

Use the Tasks plugin format for maximum compatibility:

```markdown
- [ ] Task description 📅 2024-01-15 🔴 High #project
- [ ] Another task 📅 2024-01-16 🟡 Medium #meeting
- [x] Completed task ✅ 2024-01-14
```

### 2. Task Properties

- **Due Date**: `📅 YYYY-MM-DD`
- **Priority**: `🔴 High`, `🟡 Medium`, `🟢 Low`
- **Recurring**: `🔄 every week`, `🔄 every month`
- **Completion**: `✅` or `- [x]`

### 3. Task Tags

Use consistent tags for filtering:

- `#task` - General tasks
- `#urgent` - Urgent tasks
- `#project` - Project-related tasks
- `#meeting` - Meeting-related tasks
- `#personal` - Personal tasks
- `#work` - Work-related tasks

## Dataview Queries for Task Aggregation

### 1. All Pending Tasks

```dataview
TASK
WHERE !completed
SORT due ASC
```

### 2. Today's Tasks

```dataview
TASK
WHERE !completed AND due = date(today)
SORT priority DESC
```

### 3. Overdue Tasks

```dataview
TASK
WHERE !completed AND due < date(today)
SORT due ASC
```

### 4. High Priority Tasks

```dataview
TASK
WHERE !completed AND contains(priority, "High")
SORT due ASC
```

### 5. Project-Specific Tasks

```dataview
TASK
WHERE !completed AND contains(text, "[[Project Name]]")
SORT due ASC
```

### 6. This Week's Tasks

```dataview
TASK
WHERE !completed AND due >= date(today) AND due <= date(today) + dur(7 days)
SORT due ASC
```

### 7. Tasks by Tag

```dataview
TASK
WHERE !completed AND contains(tags, "#work")
SORT due ASC
```

### 8. Completed Tasks (Last 7 Days)

```dataview
TASK
WHERE completed AND completion >= date(today) - dur(7 days)
SORT completion DESC
```

## Templater Scripts for Automation

### 1. Dynamic Task Collection Script

```javascript
<%*
// Get today's date
const today = tp.date.now("YYYY-MM-DD");
const yesterday = tp.date.now("YYYY-MM-DD", -1);
const tomorrow = tp.date.now("YYYY-MM-DD", 1);
const weekFromNow = tp.date.now("YYYY-MM-DD", 7);

// Create task collection queries
const carryoverQuery = `\`\`\`dataview
TASK
FROM "01-Daily/${yesterday}"
WHERE !completed
SORT priority DESC
\`\`\``;

const todayQuery = `\`\`\`dataview
TASK
WHERE !completed AND due = date("${today}")
SORT priority DESC
\`\`\``;

const overdueQuery = `\`\`\`dataview
TASK
WHERE !completed AND due < date("${today}")
SORT due ASC
\`\`\``;

const weekQuery = `\`\`\`dataview
TASK
WHERE !completed AND due >= date("${today}") AND due <= date("${weekFromNow}")
SORT due ASC
\`\`\``;

// Output the queries
tR += `## Yesterday's Carryover\n${carryoverQuery}\n\n`;
tR += `## Today's Tasks\n${todayQuery}\n\n`;
tR += `## Overdue Tasks\n${overdueQuery}\n\n`;
tR += `## This Week's Tasks\n${weekQuery}\n\n`;
%>
```

### 2. Project Task Summary Script

```javascript
<%*
// Get project name from user input
const projectName = await tp.system.prompt("Enter project name:");
if (projectName) {
    const projectQuery = `\`\`\`dataview
TASK
WHERE !completed AND contains(text, "[[${projectName}]]")
SORT due ASC
\`\`\``;

    tR += `## ${projectName} Tasks\n${projectQuery}\n\n`;
}
%>
```

### 3. Priority Task Dashboard Script

```javascript
<%*
const highPriorityQuery = `\`\`\`dataview
TASK
WHERE !completed AND contains(priority, "High")
SORT due ASC
\`\`\``;

const mediumPriorityQuery = `\`\`\`dataview
TASK
WHERE !completed AND contains(priority, "Medium")
SORT due ASC
\`\`\``;

const lowPriorityQuery = `\`\`\`dataview
TASK
WHERE !completed AND contains(priority, "Low")
SORT due ASC
\`\`\``;

tR += `## High Priority Tasks\n${highPriorityQuery}\n\n`;
tR += `## Medium Priority Tasks\n${mediumPriorityQuery}\n\n`;
tR += `## Low Priority Tasks\n${lowPriorityQuery}\n\n`;
%>
```

## Daily Template Automation

### Enhanced Daily Note Template

````markdown
# {{date:YYYY-MM-DD}} - {{date:dddd}}

## Weather

- Temperature:
- Conditions:
- Mood:

## Task Dashboard

### Yesterday's Carryover

```dataview
TASK
FROM "01-Daily/{{date:YYYY-MM-DD, -1d}}"
WHERE !completed
SORT priority DESC
```
````

### Today's Tasks

```dataview
TASK
WHERE !completed AND due = date("{{date:YYYY-MM-DD}}")
SORT priority DESC
```

### Overdue Tasks

```dataview
TASK
WHERE !completed AND due < date("{{date:YYYY-MM-DD}}")
SORT due ASC
```

### This Week's Tasks

```dataview
TASK
WHERE !completed AND due >= date("{{date:YYYY-MM-DD}}") AND due <= date("{{date:YYYY-MM-DD, +7d}}")
SORT due ASC
```

## Today's Priorities

- [ ]
- [ ]
- [ ]

## Schedule

- **Morning**:
- **Afternoon**:
- **Evening**:

## Meetings

- [ ]
- [ ]

## Quick Tasks

- [ ]
- [ ]
- [ ]

## Notes

-

## Ideas & Thoughts

-

## End of Day Reflection

- **What went well?**
- **What could be improved?**
- **Tomorrow's focus:**

## Links

- Related to: [[Project Name]]
- People: [[Person Name]]
- Meetings: [[Meeting Name]]

## Tags

#daily #{{date:YYYY}} #{{date:MM}} #{{date:dddd}}

````

## Advanced Task Management

### 1. Task Status Tracking
```dataview
TABLE
  file.name as "Note",
  text as "Task",
  due as "Due Date",
  priority as "Priority",
  completion as "Completed"
FROM ""
WHERE contains(text, "- [")
SORT due ASC
````

### 2. Project Progress Dashboard

```dataview
TABLE
  file.name as "Project",
  length(filter(file.tasks, (t) => !t.completed)) as "Pending",
  length(filter(file.tasks, (t) => t.completed)) as "Completed",
  round(length(filter(file.tasks, (t) => t.completed)) / length(file.tasks) * 100) + "%" as "Progress"
FROM "03-Projects"
WHERE file.tasks
SORT "Progress" DESC
```

### 3. Weekly Task Summary

```dataview
TASK
WHERE completion >= date("{{date:YYYY-MM-DD, -7d}}") AND completion <= date("{{date:YYYY-MM-DD}}")
SORT completion DESC
```

### 4. Task Distribution by Project

```dataview
TABLE
  project as "Project",
  length(rows) as "Task Count"
FROM ""
WHERE contains(text, "- [") AND project
GROUP BY project
SORT "Task Count" DESC
```

## Troubleshooting

### Common Issues

1. **Tasks not showing in queries**

   - Check task format: `- [ ] Task description`
   - Verify due date format: `📅 YYYY-MM-DD`
   - Ensure Tasks plugin is enabled

2. **Dataview queries not working**

   - Check syntax and spelling
   - Verify field names match exactly
   - Test with simple queries first

3. **Templater scripts not executing**

   - Enable JavaScript in Templater settings
   - Check script syntax
   - Verify template folder location

4. **Performance issues**
   - Limit query scope with FROM clauses
   - Use specific date ranges
   - Disable unused plugins

### Best Practices

1. **Consistent Task Format**

   - Always use `- [ ]` for tasks
   - Include due dates and priorities
   - Use consistent tags

2. **Regular Maintenance**

   - Review and update queries monthly
   - Clean up completed tasks
   - Archive old projects

3. **Query Optimization**
   - Use specific date ranges
   - Limit query scope
   - Test queries before using in templates

This automation system will transform your Obsidian vault into a powerful task management system that automatically collects, organizes, and displays your todos and tasks across all your notes.
