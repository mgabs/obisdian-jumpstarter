---
type: person
tags:
  - person
---
# <% tp.file.title %>

## Overview

- **Full Name**: <% tp.file.title %>
- **Role/Title**:
- **Company**:
- **Last Contact**: {{date:YYYY-MM-DD}}

## Contact Information

- **Email**:
- **Phone**:
- **LinkedIn**:
- **Other**:

## Key Details

- **Professional**:
    - Industry:
    - Skills/Expertise:
- **Personal**:
    - Location:
    - Interests/Hobbies:

## Interactions & Projects

- **Recent Interactions**:
```dataview
   TABLE date as "Date", file.link as "Meeting"
   FROM "02-Projects/Meetings"
   WHERE contains(file.outlinks, link("<% tp.file.title %>"))
   SORT date DESC
```

- **Associated Projects**:
```dataview
LIST
FROM "02-Projects"
WHERE contains(file.outlinks, link("<% tp.file.title %>"))
```
 
## Notes

- Important information, preferences, communication style, etc.