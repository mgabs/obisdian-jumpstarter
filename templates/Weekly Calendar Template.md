# Week of {{date:YYYY-MM-DD}} - {{date:YYYY-MM-DD, +6d}}

## 📅 Weekly Overview

### Calendar View

- **Open Calendar**: Click calendar icon in sidebar
- **This Week**: {{date:YYYY-MM-DD}} to {{date:YYYY-MM-DD, +6d}}
- **Next Week**: {{date:YYYY-MM-DD, +7d}} to {{date:YYYY-MM-DD, +13d}}

### Weekly Events Summary

```dataview
TABLE WITHOUT ID
  due as "Date",
  text as "Event",
  choice(contains(text, "🔴"), "High", choice(contains(text, "🟡"), "Medium", "Low")) as "Priority"
FROM ""
WHERE contains(text, "📅") AND due >= date("{{date:YYYY-MM-DD}}") AND due <= date("{{date:YYYY-MM-DD, +6d}}")
SORT due ASC
```

## 📊 Daily Breakdown

### Monday - {{date:YYYY-MM-DD}}

```dataview
TASK
WHERE contains(text, "📅") AND due = date("{{date:YYYY-MM-DD}}")
SORT text ASC
```

### Tuesday - {{date:YYYY-MM-DD, +1d}}

```dataview
TASK
WHERE contains(text, "📅") AND due = date("{{date:YYYY-MM-DD, +1d}}")
SORT text ASC
```

### Wednesday - {{date:YYYY-MM-DD, +2d}}

```dataview
TASK
WHERE contains(text, "📅") AND due = date("{{date:YYYY-MM-DD, +2d}}")
SORT text ASC
```

### Thursday - {{date:YYYY-MM-DD, +3d}}

```dataview
TASK
WHERE contains(text, "📅") AND due = date("{{date:YYYY-MM-DD, +3d}}")
SORT text ASC
```

### Friday - {{date:YYYY-MM-DD, +4d}}

```dataview
TASK
WHERE contains(text, "📅") AND due = date("{{date:YYYY-MM-DD, +4d}}")
SORT text ASC
```

### Saturday - {{date:YYYY-MM-DD, +5d}}

```dataview
TASK
WHERE contains(text, "📅") AND due = date("{{date:YYYY-MM-DD, +5d}}")
SORT text ASC
```

### Sunday - {{date:YYYY-MM-DD, +6d}}

```dataview
TASK
WHERE contains(text, "📅") AND due = date("{{date:YYYY-MM-DD, +6d}}")
SORT text ASC
```

## 🎯 Weekly Planning

### Key Events

-
-
-

### Important Deadlines

-
-
-

### Focus Areas

-
-
-

### Preparation Needed

-
-
-

## 📈 Weekly Analytics

### Event Distribution by Type

```dataview
TABLE WITHOUT ID
  choice(contains(text, "#meeting"), "Meeting", choice(contains(text, "#work"), "Work", choice(contains(text, "#personal"), "Personal", "Other"))) as "Type",
  length(rows) as "Count"
FROM ""
WHERE contains(text, "📅") AND due >= date("{{date:YYYY-MM-DD}}") AND due <= date("{{date:YYYY-MM-DD, +6d}}")
GROUP BY choice(contains(text, "#meeting"), "Meeting", choice(contains(text, "#work"), "Work", choice(contains(text, "#personal"), "Personal", "Other")))
SORT "Count" DESC
```

### Busiest Days

```dataview
TABLE WITHOUT ID
  due as "Date",
  length(rows) as "Event Count"
FROM ""
WHERE contains(text, "📅") AND due >= date("{{date:YYYY-MM-DD}}") AND due <= date("{{date:YYYY-MM-DD, +6d}}")
GROUP BY due
SORT "Event Count" DESC
```

## 🔄 Quick Actions

### Event Management

- **Add Event**: `Ctrl/Cmd + Shift + E` (if configured)
- **Create Meeting Note**: Use Meeting Template
- **Open Calendar View**: Click calendar icon
- **Sync with External Calendar**: Configure calendar sync

### Weekly Review

- **Review Completed Events**: Check off completed items
- **Plan Next Week**: Prepare for upcoming events
- **Update Event Status**: Mark events as completed/cancelled
- **Archive Old Events**: Move completed events to archive

## 📝 Notes

### Weekly Highlights

-

### Challenges Faced

-

### Lessons Learned

-

### Next Week Focus

-

## 🔗 Related

### Projects

- [[Project 1]]
- [[Project 2]]

### People

- [[Person 1]]
- [[Person 2]]

### Meetings

- [[Weekly Team Meeting]]
- [[Project Review]]

## Tags

#weekly #{{date:YYYY}} #{{date:MM}} #planning #calendar

---

_Created: {{date:YYYY-MM-DD}}_
_Template: Weekly Calendar_
