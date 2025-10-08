# Calendar View & Events Dashboard

## 📅 Calendar View Setup

### Calendar Plugin Configuration

1. **Install Calendar Plugin**

   - Go to Settings → Community plugins
   - Search "Calendar" → Install → Enable
   - Restart Obsidian

2. **Configure Calendar Settings**
   - Go to Settings → Community plugins → Calendar
   - **Calendar root**: `01-Daily/`
   - **Date format**: `YYYY-MM-DD`
   - **Show week numbers**: ON
   - **Show today highlight**: ON
   - **Show activity indicators**: ON

### Calendar View Features

- **Monthly grid view** with all days visible
- **Click any date** to open/create daily note
- **Activity dots** show which days have notes
- **Heat map** shows activity levels
- **Quick navigation** between months
- **Today highlighting** for current date

## 📊 Events Dashboard Integration

### Enhanced Daily Note Template with Events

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

## 🗓️ Weekly Calendar View

### Weekly Overview Template
```markdown
# Week of {{date:YYYY-MM-DD}} - {{date:YYYY-MM-DD, +6d}}

## Weekly Events Overview
```dataview
TASK
WHERE contains(text, "📅") AND due >= date("{{date:YYYY-MM-DD}}") AND due <= date("{{date:YYYY-MM-DD, +6d}}")
SORT due ASC
````

## Daily Breakdown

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

## Weekly Planning

- **Key Events**:
- **Important Deadlines**:
- **Focus Areas**:
- **Preparation Needed**:

## Tags

#weekly #{{date:YYYY}} #{{date:MM}} #planning

````

## 📱 Mobile Calendar Integration

### Mobile Calendar View
- **Touch-friendly interface** for mobile devices
- **Swipe navigation** between months
- **Quick event creation** with voice input
- **Offline access** to calendar data
- **Sync with desktop** version

### Mobile Event Capture
```markdown
# Quick Event Capture

## Event Details
- **Title**:
- **Date**: {{date:YYYY-MM-DD}}
- **Time**:
- **Location**:
- **Type**: #meeting #work #personal
- **Notes**:
- **Attendees**:
- **Preparation**:

## Tags
#event #{{date:YYYY}} #{{date:MM}}
````

## 🔄 Event Management Workflow

### Daily Event Routine

1. **Morning** - Review today's events
2. **Planning** - Check upcoming events
3. **Preparation** - Prepare for important events
4. **Evening** - Review completed events

### Weekly Event Planning

1. **Monday** - Review week's events
2. **Wednesday** - Check mid-week events
3. **Friday** - Plan next week's events
4. **Sunday** - Weekly event review

### Event Categories

- **#meeting** - Work meetings and calls
- **#work** - Work-related events
- **#personal** - Personal appointments and events
- **#health** - Medical appointments and wellness
- **#social** - Social events and gatherings
- **#travel** - Travel and transportation
- **#deadline** - Important deadlines and due dates

## 📊 Event Analytics

### Event Statistics

```dataview
TABLE
  file.name as "Date",
  length(filter(file.tasks, (t) => contains(t.text, "📅"))) as "Events"
FROM "01-Daily"
WHERE file.tasks
SORT file.name DESC
LIMIT 30
```

### Event Type Distribution

```dataview
TABLE
  project as "Event Type",
  length(rows) as "Count"
FROM ""
WHERE contains(text, "📅") AND project
GROUP BY project
SORT "Count" DESC
```

### Monthly Event Overview

```dataview
TASK
WHERE contains(text, "📅") AND due >= date("{{date:YYYY-MM-01}}") AND due <= date("{{date:YYYY-MM-31}}")
SORT due ASC
```

## 🎯 Best Practices

### Event Creation

- **Use consistent format** - Always include 📅 symbol
- **Include date and time** - Use standard format
- **Add relevant tags** - For easy filtering
- **Include location** - When applicable
- **Add attendees** - For meetings

### Event Management

- **Review events daily** - Check upcoming events
- **Update event status** - Mark as completed
- **Archive old events** - Keep calendar clean
- **Link to related notes** - Connect events to projects

### Calendar Optimization

- **Use color coding** - Different colors for event types
- **Set up recurring events** - For regular meetings
- **Create event templates** - For common event types
- **Regular cleanup** - Remove outdated events

This calendar view and events dashboard provides a comprehensive system for managing events alongside your daily notes and tasks in Obsidian.
