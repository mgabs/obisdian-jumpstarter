# Task Automation Example Usage

## How to Use the Task Automation System

### 1. Creating Tasks with Proper Format

#### Basic Task Format

```markdown
- [ ] Complete project proposal 📅 2024-01-15 🔴 High #project
- [ ] Call client about requirements 📅 2024-01-16 🟡 Medium #meeting
- [ ] Review code changes 📅 2024-01-17 🟢 Low #work
```

#### Task with Recurring Schedule

```markdown
- [ ] Weekly team standup 🔄 every week 📅 2024-01-15 #meeting
- [ ] Monthly budget review 🔄 every month 📅 2024-01-31 #work
```

#### Completed Task

```markdown
- [x] Send project update email ✅ 2024-01-14
```

### 2. Daily Note with Automated Task Collection

When you create a daily note using the template, it will automatically show:

#### Yesterday's Carryover

- Tasks from yesterday's daily note that weren't completed
- Sorted by priority (High, Medium, Low)

#### Today's Tasks

- All tasks due today across your entire vault
- Sorted by priority

#### Overdue Tasks

- All tasks past their due date
- Sorted by how overdue they are

#### This Week's Tasks

- All tasks due in the next 7 days
- Sorted by due date

### 3. Project-Specific Task Management

#### In Project Notes

```markdown
# Website Redesign - Active

## Project Tasks

- [ ] Create wireframes 📅 2024-01-15 🔴 High #project
- [ ] Get client approval 📅 2024-01-16 🟡 Medium #meeting
- [ ] Start development 📅 2024-01-17 🟢 Low #work
```

#### In Meeting Notes

```markdown
# 2024-01-15 - Client Meeting

## Action Items

- [ ] Update project timeline 📅 2024-01-16 🔴 High #project
- [ ] Send design mockups 📅 2024-01-17 🟡 Medium #work
- [ ] Schedule follow-up meeting 📅 2024-01-18 🟢 Low #meeting
```

### 4. Using Dataview Queries in Other Notes

#### Project Dashboard

````markdown
# Project Dashboard

## All Project Tasks

```dataview
TASK
WHERE contains(text, "#project")
SORT due ASC
```
````

## High Priority Tasks

```dataview
TASK
WHERE contains(priority, "High") AND !completed
SORT due ASC
```

````

#### Weekly Review
```markdown
# Weekly Review - Week of 2024-01-15

## Completed This Week
```dataview
TASK
WHERE completed AND completion >= date("2024-01-15") AND completion <= date("2024-01-21")
SORT completion DESC
````

## Next Week's Focus

```dataview
TASK
WHERE !completed AND due >= date("2024-01-22") AND due <= date("2024-01-28")
SORT priority DESC
```

````

### 5. Task Management Workflow

#### Morning Routine
1. Open daily note
2. Review yesterday's carryover tasks
3. Check today's tasks and overdue items
4. Set 3 priorities for the day
5. Add any quick tasks

#### Throughout the Day
1. Add tasks as they come up
2. Use Quick Add for rapid capture
3. Update task status as you complete them
4. Add due dates and priorities

#### Evening Routine
1. Mark completed tasks
2. Review what was accomplished
3. Plan tomorrow's priorities
4. Process any new tasks from the day

### 6. Advanced Task Queries

#### Tasks by Person
```dataview
TASK
WHERE contains(text, "[[John Smith]]")
SORT due ASC
````

#### Tasks by Tag

```dataview
TASK
WHERE contains(tags, "#urgent")
SORT due ASC
```

#### Tasks Due This Month

```dataview
TASK
WHERE !completed AND due >= date("2024-01-01") AND due <= date("2024-01-31")
SORT due ASC
```

#### Completed Tasks This Week

```dataview
TASK
WHERE completed AND completion >= date(today) - dur(7 days)
SORT completion DESC
```

### 7. Task Automation Benefits

#### Automatic Collection

- No need to manually copy tasks between notes
- Tasks from all notes appear in daily dashboard
- Consistent task format across entire vault

#### Smart Filtering

- See only relevant tasks for today
- Identify overdue items immediately
- Filter by project, priority, or person

#### Progress Tracking

- Visual progress indicators
- Completion statistics
- Project status overviews

#### Time Management

- Weekly task planning
- Priority-based task ordering
- Deadline awareness

### 8. Best Practices

#### Task Creation

- Always include due dates
- Use consistent priority levels
- Add relevant tags
- Be specific in descriptions

#### Task Maintenance

- Review and update regularly
- Mark completed tasks immediately
- Archive old projects
- Clean up completed tasks

#### Query Optimization

- Use specific date ranges
- Limit query scope when possible
- Test queries before using in templates
- Regular query maintenance

This automation system transforms Obsidian into a powerful task management tool that automatically collects, organizes, and displays your todos and tasks across all your notes, making it easy to stay organized and productive.
