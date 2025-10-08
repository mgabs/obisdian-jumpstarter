# {{date:YYYY-MM-DD}} - {{date:dddd}}

## 📥 Inbox Status

### New Items

```dataview
TABLE WITHOUT ID
  file.link as "Item",
  requester as "Requester",
  project as "Project",
  priority as "Priority",
  deadline as "Deadline"
FROM "00-Inbox"
WHERE contains(status, "New")
SORT deadline ASC
```

### Active Items

```dataview
TABLE WITHOUT ID
  file.link as "Item",
  requester as "Requester",
  project as "Project",
  priority as "Priority",
  deadline as "Deadline"
FROM "00-Inbox"
WHERE contains(status, "Active")
SORT deadline ASC
```

### Inbox Summary

```dataview
TABLE WITHOUT ID
  choice(contains(status, "New"), "🆕", "✅") as "Status",
  length(rows) as "Count"
FROM "00-Inbox"
GROUP BY choice(contains(status, "New"), "New", choice(contains(status, "Active"), "Active", choice(contains(status, "Done"), "Done", "Archived")))
SORT choice(contains(status, "New"), 1, choice(contains(status, "Active"), 2, choice(contains(status, "Done"), 3, 4)))
```

### Quick Actions

- **Quick Add**: `Ctrl/Cmd + Shift + A` (Capture anything)
- **Quick Task**: `Ctrl/Cmd + Shift + T` (Create task)
- **Quick Event**: `Ctrl/Cmd + Shift + E` (Create event)
- **Quick Idea**: `Ctrl/Cmd + Shift + I` (Capture idea)
- **Omnisearch**: `Ctrl/Cmd + Shift + O` (Advanced search)
- **Process Inbox**: Review and move items to appropriate status
- **Open Canvas**: `Ctrl/Cmd + G` then search "Canvas"
- **Open Calendar**: `Ctrl/Cmd + P` then search "Calendar"

## 📅 Calendar & Events

### Today's Events

```dataview
TASK
WHERE contains(text, "📅") AND due = date("{{date:YYYY-MM-DD}}")
SORT text ASC
```

### This Week's Events

```dataview
TASK
WHERE contains(text, "📅") AND due >= date("{{date:YYYY-MM-DD}}") AND due <= date("{{date:YYYY-MM-DD, +7d}}")
SORT due ASC
```

### Upcoming Events (Next 30 Days)

```dataview
TASK
WHERE contains(text, "📅") AND due > date("{{date:YYYY-MM-DD}}") AND due <= date("{{date:YYYY-MM-DD, +30d}}")
SORT due ASC
LIMIT 10
```

### Quick Event Actions

- **Add Event**: `Ctrl/Cmd + Shift + E` (if configured)
- **Open Calendar View**: Click calendar icon in sidebar
- **Create Meeting Note**: Use Meeting Template

## Task Dashboard

### Overdue Tasks

```dataview
TABLE WITHOUT ID
  text as "Task",
  due as "Due Date"
FROM ""
WHERE !completed AND due < date("{{date:YYYY-MM-DD}}")
SORT due ASC
```

### This Week's Tasks

```dataview
TABLE WITHOUT ID
  text as "Task",
  due as "Due Date"
FROM ""
WHERE !completed AND due >= date("{{date:YYYY-MM-DD}}") AND due <= date("{{date:YYYY-MM-DD, +7d}}")
SORT due ASC
```

## 📅 Events Dashboard

### Today's Events

```dataview
TASK
WHERE contains(text, "📅") AND due = date("{{date:YYYY-MM-DD}}")
SORT text ASC
```

### This Week's Events

```dataview
TASK
WHERE contains(text, "📅") AND due >= date("{{date:YYYY-MM-DD}}") AND due <= date("{{date:YYYY-MM-DD, +7d}}")
SORT due ASC
```

### Next Week's Events

```dataview
TASK
WHERE contains(text, "📅") AND due >= date("{{date:YYYY-MM-DD, +7d}}") AND due <= date("{{date:YYYY-MM-DD, +14d}}")
SORT due ASC
```

### Upcoming Events (Next 30 Days)

```dataview
TASK
WHERE contains(text, "📅") AND due > date("{{date:YYYY-MM-DD}}") AND due <= date("{{date:YYYY-MM-DD, +30d}}")
SORT due ASC
LIMIT 10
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

- ## **What went well?**
- ## **What could be improved?**
- ## **Tomorrow's focus:**

## Links

- Related to: [[Project Name]]
- People: [[Person Name]]
- Meetings: [[Meeting Name]]

## Tags

#daily #{{date:YYYY}} #{{date:MM}} #{{date:dddd}}
