# Mermaid Diagrams - Examples & Reference

## 📊 Flowchart Examples

### Basic Flowchart

```mermaid
graph TD
    A[Start] --> B{Decision}
    B -->|Yes| C[Action 1]
    B -->|No| D[Action 2]
    C --> E[End]
    D --> E
```

### Process Flow

```mermaid
flowchart LR
    A[Input] --> B[Process]
    B --> C[Validate]
    C -->|Valid| D[Output]
    C -->|Invalid| E[Error]
    E --> B
```

## 📅 Gantt Chart Examples

### Project Timeline

```mermaid
gantt
    title Project Timeline
    dateFormat  YYYY-MM-DD
    section Planning
    Requirements    :done,    req1, 2024-01-01, 7d
    Design          :done,    des1, after req1, 5d
    section Development
    Frontend        :active,  dev1, after des1, 10d
    Backend         :         dev2, after des1, 12d
    section Testing
    Unit Tests      :         test1, after dev1, 3d
    Integration     :         test2, after dev2, 4d
    section Launch
    Deployment      :         deploy, after test2, 2d
```

### Daily Schedule

```mermaid
gantt
    title Daily Schedule
    dateFormat  HH:mm
    section Morning
    Exercise        :done,    ex1, 07:00, 1h
    Breakfast       :done,    br1, 08:00, 30m
    section Work
    Meeting 1       :active,  mt1, 09:00, 1h
    Deep Work       :         dw1, 10:00, 2h
    Lunch           :         lu1, 12:00, 1h
    section Afternoon
    Meeting 2       :         mt2, 13:00, 1h
    Admin Tasks     :         ad1, 14:00, 1h
    section Evening
    Review          :         rv1, 17:00, 30m
```

## 🔄 Sequence Diagram Examples

### System Interaction

```mermaid
sequenceDiagram
    participant U as User
    participant F as Frontend
    participant B as Backend
    participant D as Database

    U->>F: Login Request
    F->>B: Authenticate
    B->>D: Check Credentials
    D-->>B: User Data
    B-->>F: Auth Token
    F-->>U: Success Response
```

### API Workflow

```mermaid
sequenceDiagram
    participant C as Client
    participant A as API
    participant S as Service
    participant DB as Database

    C->>A: POST /api/data
    A->>S: Process Request
    S->>DB: Save Data
    DB-->>S: Confirmation
    S-->>A: Success Response
    A-->>C: 201 Created
```

## 🏗️ Class Diagram Examples

### System Architecture

```mermaid
classDiagram
    class User {
        +String name
        +String email
        +login()
        +logout()
    }

    class Project {
        +String title
        +Date deadline
        +create()
        +update()
    }

    class Task {
        +String description
        +Boolean completed
        +assign()
        +complete()
    }

    User ||--o{ Project : owns
    Project ||--o{ Task : contains
```

## 🔀 State Diagram Examples

### Process States

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Review
    Review --> Approved
    Review --> Rejected
    Approved --> Published
    Rejected --> Draft
    Published --> [*]
```

### User Journey

```mermaid
stateDiagram-v2
    [*] --> NotLoggedIn
    NotLoggedIn --> LoggedIn : login
    LoggedIn --> NotLoggedIn : logout
    LoggedIn --> Active : start session
    Active --> Idle : timeout
    Idle --> Active : activity
    Idle --> LoggedIn : manual logout
```

## 📈 Pie Chart Examples

### Task Distribution

```mermaid
pie title Task Distribution
    "Completed" : 40
    "In Progress" : 30
    "Pending" : 20
    "Blocked" : 10
```

### Project Budget

```mermaid
pie title Project Budget Allocation
    "Development" : 50
    "Testing" : 20
    "Design" : 15
    "Management" : 10
    "Other" : 5
```

## 🎯 Git Graph Examples

### Branch Workflow

```mermaid
gitgraph
    commit id: "Initial"
    branch develop
    checkout develop
    commit id: "Feature A"
    commit id: "Feature B"
    checkout main
    merge develop
    commit id: "Release v1.0"
```

## 💡 Best Practices

### Diagram Design

- **Keep it simple** - Don't overcomplicate diagrams
- **Use meaningful names** - Clear, descriptive labels
- **Consistent styling** - Use similar colors and shapes
- **Logical flow** - Follow natural reading patterns

### Performance Tips

- **Limit complexity** - Avoid overly complex diagrams
- **Use subgraphs** - Break down large diagrams
- **Optimize syntax** - Use efficient Mermaid syntax
- **Test rendering** - Check diagrams before sharing

### Common Syntax

- **Nodes**: `A[Rectangle]`, `B{Rhombus}`, `C((Circle))`
- **Edges**: `-->`, `-.->`, `==>`, `-.-`
- **Labels**: `A -->|label| B`
- **Subgraphs**: `subgraph title ... end`

## 🔧 Troubleshooting

### Common Issues

- **Syntax errors**: Check Mermaid syntax documentation
- **Rendering problems**: Verify code block language is `mermaid`
- **Performance**: Reduce diagram complexity
- **Export issues**: Use proper export settings

### Resources

- **Mermaid Documentation**: [mermaid-js.github.io](https://mermaid-js.github.io/)
- **Live Editor**: [mermaid.live](https://mermaid.live/)
- **Obsidian Help**: Check Obsidian documentation for Mermaid support

---

_Template: Mermaid Examples_
_Created: {{date:YYYY-MM-DD}}_
