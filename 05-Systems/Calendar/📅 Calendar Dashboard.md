# 📅 Calendar Dashboard

## 🗓️ Current Week Overview

### This Week's Events

```dataview
LIST
FROM !"20-Archive"
WHERE contains(text, "📅") 
SORT due ASC
```

### This Week's Tasks

```dataview
TASK
FROM !"20-Archive"
WHERE !completed AND due >= date(today) AND due <= date(today) + dur(7 days)
SORT due ASC
```

## 📊 Weekly Statistics

### Events by Day

```dataview
TABLE
  file.name as "Day",
  length(filter(file.tasks, (t) => contains(t.text, "📅"))) as "Events",
  length(filter(file.tasks, (t) => !t.completed)) as "Tasks"
FROM "01-Daily"
WHERE file.name >= date(today) AND file.name <= date(today) + dur(7 days)
SORT file.name ASC
```

### Event Types This Week

```dataview
TABLE
  project as "Event Type",
  length(rows) as "Count"
FROM !"20-Archive"
WHERE contains(text, "📅") AND due >= date(today) AND due <= date(today) + dur(7 days) AND project
GROUP BY project
SORT "Count" DESC
```

## 📅 Monthly Calendar View

### This Month's Events

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "📅") AND due >= date(today) - dur(30 days) AND due <= date(today) + dur(30 days)
SORT due ASC
```

### Monthly Event Distribution

```dataview
TABLE
  file.name as "Date",
  length(filter(file.tasks, (t) => contains(t.text, "📅"))) as "Events"
FROM "01-Daily"
WHERE file.name >= date(today) - dur(30 days) AND file.name <= date(today) + dur(30 days)
SORT file.name ASC
```

## 🎯 Upcoming Events

### Next 7 Days

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "📅") AND due > date(today) AND due <= date(today) + dur(7 days)
SORT due ASC
```

### Next 30 Days

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "📅") AND due > date(today) AND due <= date(today) + dur(30 days)
SORT due ASC
LIMIT 20
```

### Overdue Events

```dataview
TASK
FROM !"09-Templates" AND !"20-Archive"
WHERE contains(text, "📅") AND due < date(today) AND !completed 
SORT due ASC
```

## 📋 Event Categories

### Work Events

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "📅") AND contains(tags, "#work")
SORT due ASC
```

### Personal Events

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "📅") AND contains(tags, "#personal")
SORT due ASC
```

### Meeting Events

```dataview
TASK
FROM !"20-Archive" AND !"09-Templates"
WHERE contains(text, "📅") AND contains(tags, "#meeting")
SORT due ASC
```

### Health Events

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "📅") AND contains(tags, "#health")
SORT due ASC
```

### Social Events

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "📅") AND contains(tags, "#social")
SORT due ASC
```

## 📈 Event Analytics

### Events This Month

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "📅") AND due >= date(today) - dur(30 days) AND due <= date(today)
SORT due DESC
```

### Most Active Days

```dataview
TABLE
  file.name as "Date",
  length(filter(file.tasks, (t) => contains(t.text, "📅"))) as "Events"
FROM "01-Daily"
WHERE file.name >= date(today) - dur(30 days) AND file.name <= date(today)
SORT "Events" DESC
LIMIT 10
```

### Event Type Distribution

```dataview
TABLE
  project as "Event Type",
  length(rows) as "Count",
  round(length(rows) / length(rows) * 100) + "%" as "Percentage"
FROM !"20-Archive"
WHERE contains(text, "📅") AND due >= date(today) - dur(30 days) AND due <= date(today) AND project
GROUP BY project
SORT "Count" DESC
```

## 🔄 Recurring Events

### Weekly Recurring

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "🔄") AND contains(text, "week")
SORT text ASC
```

### Monthly Recurring

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "🔄") AND contains(text, "month")
SORT text ASC
```

### Daily Recurring

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "🔄") AND contains(text, "day")
SORT text ASC
```

## 📱 Quick Actions

### Add New Event

- **Quick Add**: `Ctrl/Cmd + Shift + A`
- **Template**: Event Template
- **Format**: `- [ ] Event Name 📅 YYYY-MM-DD HH:mm #category`

### Event Templates

- **Meeting**: `- [ ] Meeting Name 📅 2024-01-15 14:00 #meeting`
- **Appointment**: `- [ ] Appointment 📅 2024-01-16 10:30 #personal`
- **Deadline**: `- [ ] Project Deadline 📅 2024-01-20 17:00 #work`
- **Social**: `- [ ] Dinner with Friends 📅 2024-01-22 19:00 #social`

## 🎯 Calendar Best Practices

### Event Creation

- **Always use 📅 symbol** for events
- **Include date and time** in consistent format
- **Add relevant tags** for categorization
- **Include location** when applicable
- **Add attendees** for meetings

### Event Management

- **Review events daily** in morning routine
- **Update event status** as they occur
- **Archive completed events** regularly
- **Link events to related notes** and projects

### Calendar Optimization

- **Use color coding** for different event types
- **Set up recurring events** for regular meetings
- **Create event templates** for common types
- **Regular cleanup** of outdated events

## 📊 Performance Metrics

### Events Completed This Month

```dataview
TASK
FROM !"20-Archive"
WHERE contains(text, "📅") AND completed AND completion >= date(today) - dur(30 days)
SORT completion DESC
```

### Event Completion Rate

```dataview
TABLE
  "Total Events" as "Metric",
  length(filter(file.tasks, (t) => contains(t.text, "📅"))) as "Value"
FROM "01-Daily"
WHERE file.name >= date(today) - dur(30 days) AND file.name <= date(today)
```

### Most Productive Days

```dataview
TABLE
  file.name as "Date",
  length(filter(file.tasks, (t) => t.completed)) as "Completed Tasks"
FROM "01-Daily"
WHERE file.name >= date(today) - dur(30 days) AND file.name <= date(today)
SORT "Completed Tasks" DESC
LIMIT 10
```

---

**Last Updated**: {{date:YYYY-MM-DD HH:mm}}
**Next Review**: {{date:YYYY-MM-DD, +7d}}

## Tags

#calendar #dashboard #events #planning #analytics
