# {{date:dddd}} - Daily Note

### 📥 Inbox  Pending Items
```dataview
   TABLE T.text, T.status, T.link
   FROM "00-Inbox"
   FLATTEN file.tasks as T
   WHERE !T.completed
```

## 📅 Upcoming Project Milestones
```dataview
TABLE dueDate AS "Due Date", priority AS "Priority"
FROM "02-Projects"
WHERE !completed AND dueDate >= date(today) AND dueDate <= date(today) + dur(14 days)
SORT dueDate ASC
```

## 🎯 Today's Priorities

- [ ] 

## Journal 

- [ ] 📅 **Morning Routine & Reflection**
- [ ] 📅 **Daily Review & Backlog Triage**


## 📝 Notes & Reflection

- What went well today?
- What could be improved?
- Tomorrow's focus:


## Tags

#daily #{{date:YYYY}} #{{date:WW}} #{{date:MM}} #{{date:MMMM}} #{{date:dddd}}
