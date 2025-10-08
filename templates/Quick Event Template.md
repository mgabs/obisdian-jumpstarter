---
type: event
priority: Medium
status: New
eventType: meeting
attendees:
location:
tags: #event #{{date:YYYY}} #{{date:MM}}
---

# {{title}}

## Event Details

**Type**: {{type}}
**Event Type**: {{eventType}}
**Priority**: {{priority}}
**Status**: {{status}}
**Date**: {{date:YYYY-MM-DD}}
**Time**:
**Duration**:
**Location**: {{location}}
**Attendees**: {{attendees}}

## Quick Event Info

### What?

<!-- Brief description of the event -->

### When?

- **Date**: {{date:YYYY-MM-DD}}
- **Time**:
- **Duration**:

### Where?

- **Location**: {{location}}
- **Online**:
- **Meeting Link**:

### Who?

- **Attendees**: {{attendees}}
- **Organizer**:
- **Required**:
- **Optional**:

## Quick Actions

### Set Event Type

- **Meeting**: #meeting
- **Work**: #work
- **Personal**: #personal
- **Health**: #health
- **Social**: #social

### Set Priority

- **High**: 🔴 High priority
- **Medium**: 🟡 Medium priority
- **Low**: 🟢 Low priority

### Add to Calendar

- **Today**: {{date:YYYY-MM-DD}}
- **Tomorrow**: {{date:YYYY-MM-DD, +1d}}
- **This Week**: {{date:YYYY-MM-DD, +3d}}
- **Next Week**: {{date:YYYY-MM-DD, +7d}}

## Preparation

### Before Event

- [ ]
- [ ]

### Materials Needed

- [ ]
- [ ]

## Follow-up

### After Event

- [ ] Create meeting notes
- [ ] Send follow-up email
- [ ] Schedule next meeting
- [ ] Update project status

## Tags

{{tags}}

---

_Created: {{date:YYYY-MM-DD}} {{time:HH:mm}}_
_Template: Quick Event_
