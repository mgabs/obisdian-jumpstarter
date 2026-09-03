# 2021-01-01 - Friday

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

```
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
WHERE contains(text, "📅") AND due = date("2021-01-01")
SORT text ASC
```

### This Week's Events

```dataview
TASK
WHERE contains(text, "📅") AND due >= date("2021-01-01") AND due <= date("2021-01-07")
SORT due ASC
```

### Upcoming Events (Next 30 Days)

```dataview
TASK
WHERE contains(text, "📅") AND due > date("2021-01-01") AND due <= date("2021-01-31")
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
WHERE !completed AND due < date("2021-01-01")
SORT due ASC
```

### This Week's Tasks

```dataview
TABLE WITHOUT ID
  text as "Task",
  due as "Due Date"
FROM ""
WHERE !completed AND due >= date("2021-01-01") AND due <= date("2021-01-07")
SORT due ASC
```

## 📅 Events Dashboard

### Today's Events

```dataview
TASK
WHERE contains(text, "📅") AND due = date("2021-01-01")
SORT text ASC
```

### This Week's Events

```dataview
TASK
WHERE contains(text, "📅") AND due >= date("2021-01-01") AND due <= date("2021-01-07")
SORT due ASC
```

### Next Week's Events

```dataview
TASK
WHERE contains(text, "📅") AND due >= date("2021-01-08") AND due <= date("2021-01-14")
SORT due ASC
```

### Upcoming Events (Next 30 Days)

```dataview
TASK
WHERE contains(text, "📅") AND due > date("2021-01-01") AND due <= date("2021-01-31")
SORT due ASC
LIMIT 10
```

## Today's Priorities

- [x] Attend Avengers Strategy Meeting 📅 2021-01-01 10:00 #meeting [completion:: 2025-10-09]
- [ ] Test new super suit prototype 🔴 High #work
- [ ] Patrol downtown area for crime 🟡 Medium #work

## Today's Events

- [x] Avengers Strategy Meeting 📅 2021-01-01 10:00 #meeting #work [completion:: 2026-03-24]
- [x] Tech Review with Tony Stark 📅 2021-01-01 14:00 #meeting #work [completion:: 2026-03-24]
- [x] Evening Patrol 📅 2021-01-01 20:00 #work #patrol [completion:: 2026-03-24]

## Schedule

- **Morning**: Avengers Strategy Meeting with Iron Man and Hulk
- **Afternoon**: Super suit testing and training
- **Evening**: Night patrol and crime prevention

## Meetings

- [x] Avengers Strategy Meeting 📅 2021-01-01 10:00 #meeting [completion:: 2026-03-24]
- [x] Tech Review with Tony Stark 📅 2021-01-01 14:00 #meeting [completion:: 2026-03-24]

## Quick Tasks

- [ ] Update crime database with new intel
- [ ] Check on Aunt May's safety
- [ ] Review police scanner reports

## Notes

- Iron Man mentioned new threat intelligence about a potential supervillain alliance
- Hulk seems more controlled lately, good progress on anger management
- Need to coordinate with other street-level heroes for better coverage

## Ideas & Thoughts

- Consider creating a neighborhood watch program with enhanced capabilities
- Maybe suggest a training program for new heroes
- Should discuss better communication protocols with the team

## Daily Workflow

```mermaid
graph TD
    A[Morning Routine] --> B[Avengers Meeting]
    B --> C[Tech Review]
    C --> D[Super Suit Testing]
    D --> E[Training Session]
    E --> F[Evening Patrol]
    F --> G[End of Day Review]

    B --> H[Strategy Discussion]
    C --> I[Stark Industries Tech]
    D --> J[Web-Shooter Testing]
    E --> K[Combat Training]
    F --> L[Crime Prevention]
```

## End of Day Reflection

- **What went well?**
  - Great meeting with the team, everyone was focused and collaborative
  - Successfully tested the new web-shooters, much more accurate now
  - Prevented three muggings and one attempted robbery
- **What could be improved?**
  - Need to work on time management between patrol and meetings
  - Should have prepared better questions for the tech review
- **Tomorrow's focus:**
  - Follow up on the supervillain intelligence
  - Test the new suit's stealth mode
  - Check in with local police precinct

## Links

- Related to: [[Example Avengers Initiative - Active]]
- People: [[Example - Tony Stark]], [[Bruce Banner]], [[Aunt May]]
- Meetings: [[Example  - Avengers Strategy Meeting]]
- Meeting Diagram: ![Strategy Meeting Flow](../../05-Systems/Attachments/2021-01-01-Avengers-Strategy-Meeting.drawio)

## Tags

#daily #2021 #01 #friday #superhero #avengers
