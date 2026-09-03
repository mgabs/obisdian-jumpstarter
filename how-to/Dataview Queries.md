# Dataview Queries Reference

This document compiles various Dataview queries used in this vault for quick reference.

## 1. Get All Tasks

Lists all tasks (checked or unchecked) from across the entire vault.

```dataview
TASK
FROM ""
```

## 2. Get All Events (Tasks containing 📅)

Lists all tasks that contain the '📅' emoji, which are typically used to mark events.

```dataview
TASK
WHERE contains(text, "📅")
```

## 3. Get All Files Tagged #meeting

Lists all markdown files that have the `#meeting` tag in their front matter or inline.

```dataview
LIST
FROM #meeting
```

## 4. Get All Meetings (from 02-Projects/Meetings folder)

Lists all markdown files located in the `02-Projects/Meetings` folder.

```dataview
LIST
FROM "02-Projects/Meetings"
```

## 5. Get All Meetings (Tagged #meeting OR in 02-Projects/Meetings folder)

Lists all files that are either tagged with `#meeting` or are located in the `02-Projects/Meetings` folder.

```dataview
LIST
FROM #meeting OR "02-Projects/Meetings"
```

## 6. Get All Meetings Containing 'X'

Lists all markdown files in the `02-Projects/Meetings` folder that contain the character 'X' anywhere in their content.

```dataview
LIST
FROM "02-Projects/Meetings"
WHERE contains(file.content, "X")
```