---
status: Active
priority: Medium
startDate: { { date:YYYY-MM-DD } }
dueDate:
team:
tags: #project #active
---

# {{title}}

## Project Overview

**Status**: {{status}}
**Priority**: {{priority}}
**Start Date**: {{startDate}}
**Due Date**: {{dueDate}}
**Team**: {{team}}

## Goals & Objectives

- [ ]
- [ ]
- [ ]

## Key Deliverables

- [ ]
- [ ]
- [ ]

## Timeline & Milestones

```mermaid
gantt
    title Project Timeline
    dateFormat  YYYY-MM-DD
    section Phase 1
    Planning           :done,    plan1,  {{startDate}}, 7d
    section Phase 2
    Development        :active,  dev1,   after plan1, 14d
    section Phase 3
    Testing           :         test1,  after dev1, 7d
    section Phase 4
    Launch            :         launch1, after test1, 3d
```

## Project Workflow

```mermaid
graph TD
    A[Project Start] --> B[Planning Phase]
    B --> C[Development Phase]
    C --> D[Testing Phase]
    D --> E[Launch Phase]
    E --> F[Project Complete]

    B --> G[Requirements Gathering]
    B --> H[Resource Allocation]
    C --> I[Code Development]
    C --> J[Documentation]
    D --> K[Unit Testing]
    D --> L[Integration Testing]
    E --> M[Deployment]
    E --> N[User Training]
```

## Resources & Links

- **Project Canvas**: [[{{title}} - Canvas]]
- **Meeting Notes**: [[{{title}} - Meetings]]
- **Documentation**: [[{{title}} - Docs]]

## Tasks & Action Items

### High Priority

```dataview
TASK
FROM ""
WHERE contains(text, "{{title}}") AND contains(priority, "High") AND !completed
SORT due ASC
```

### All Tasks

```dataview
TASK
FROM ""
WHERE contains(text, "{{title}}") AND !completed
SORT priority DESC, due ASC
```

## Notes & Updates

### {{date:YYYY-MM-DD}}

-

## Related Projects

- [[Related Project 1]]
- [[Related Project 2]]

## Archive

- [ ] Project completed
- [ ] Documentation finalized
- [ ] Team notified
- [ ] Moved to archive

---

_Created: {{date:YYYY-MM-DD}}_
_Template: Enhanced Project_
