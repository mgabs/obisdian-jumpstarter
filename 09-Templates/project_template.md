---
status: Active
priority: Medium
startDate: {{date:YYYY-MM-DD}}
dueDate:
tags: #project/active
---

# {{title}}

**Owner::** [[Your Name]]
**Mandate::** [[Strategic Pillar]]
**Status::** #project/active

## Overview

- **Status**: {{status}}
- **Priority**: {{priority}}
- **Start Date**: {{startDate}}
- **Due Date**: {{dueDate}}

## Goals & Deliverables

- Define project scope
- Achieve key milestone 1
- Deliver final product

## Timeline

```mermaid
gantt
    title Project Timeline
    dateFormat  YYYY-MM-DD
    section Planning
    Phase 1    :done,    p1, {{startDate}}, 7d
    section Execution
    Phase 2    :active,  p2, after p1, 14d
    section Completion
    Phase 3    :         p3, after p2, 7d
```

## Key Resources

- **Project Canvas**: [[{{title}} Canvas]]
- **Documentation**: [[{{title}} Docs]]

## Related Meetings

```dataview
LIST FROM "02-Projects/Meetings" WHERE project = this.file.link
```

## Tasks

### All Project Tasks

```dataview
TASK
WHERE contains(text, "{{title}}") OR contains(tags, "{{title}}") AND !completed
SORT priority DESC, due ASC
```

## Notes & Updates

### {{date:YYYY-MM-DD}}

-

## Tags

#project #{{status}} #{{title}}
