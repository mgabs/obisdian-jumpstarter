---
topic: Task Dashboard
category: Tasks
created: 2026-03-21
tags: #tasks #dashboard #overview
---

# 🚀 Global Task Dashboard

## 🔴 High Priority & Overdue
```dataview
TASK
FROM !"20-Archive"
WHERE !completed AND (priority = "High" OR due < date(today))
SORT due ASC, priority DESC
```

## 📅 Upcoming (Next 7 Days)
```dataview
TASK
FROM !"20-Archive"
WHERE !completed AND due >= date(today) AND due <= date(today) + dur(7 days)
SORT due ASC
```

## 🏗️ Active Project Tasks
```dataview
TABLE length(filter(file.tasks, (t) => !t.completed)) AS "Pending Tasks"
FROM "02-Projects"
WHERE status = "Active"
SORT length(filter(file.tasks, (t) => !t.completed)) DESC
```

## 📂 Tasks by Project
```dataview
TASK
FROM "02-Projects"
WHERE !completed
GROUP BY file.link
```

## 📋 System & Strategic Tasks
```dataview
TASK
FROM "05-Systems/Tasks"
WHERE !completed
GROUP BY file.link
```

## 📥 Unprocessed Inbox Tasks
```dataview
TASK
FROM "00-Inbox"
WHERE !completed
```
