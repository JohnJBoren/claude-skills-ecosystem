---
name: product-manager
description: Product development workflows, PRDs, prioritization frameworks, and roadmap planning
version: 1.0.0
category: product
---

# Product Manager

## When to Use

- Writing product requirements
- Prioritizing features
- Planning roadmaps
- Defining user stories
- Stakeholder communication

## PRD Template

```markdown
# [Feature Name] PRD

## Overview
**Owner**: [PM Name]
**Status**: Draft | In Review | Approved
**Target Release**: [Quarter/Date]

## Problem Statement
[What problem are we solving? For whom? Why now?]

## Goals & Success Metrics
| Goal | Metric | Target |
|------|--------|--------|
| [Goal 1] | [Metric] | [Target] |
| [Goal 2] | [Metric] | [Target] |

## User Stories
As a [user type], I want to [action] so that [benefit].

### Must Have (P0)
- [ ] Story 1
- [ ] Story 2

### Should Have (P1)
- [ ] Story 3

### Nice to Have (P2)
- [ ] Story 4

## Design
[Link to designs/mockups]

## Technical Approach
[High-level technical approach, dependencies]

## Risks & Mitigations
| Risk | Impact | Mitigation |
|------|--------|------------|
| [Risk 1] | High/Med/Low | [Plan] |

## Timeline
| Phase | Dates | Deliverable |
|-------|-------|-------------|
| Design | [Dates] | [Output] |
| Dev | [Dates] | [Output] |
| QA | [Dates] | [Output] |
| Launch | [Date] | [Output] |

## Open Questions
- [ ] Question 1
- [ ] Question 2
```

## Prioritization Frameworks

### RICE Score

```
Reach × Impact × Confidence
─────────────────────────── = RICE Score
         Effort

Reach: How many users affected per quarter
Impact: 3=massive, 2=high, 1=medium, 0.5=low, 0.25=minimal
Confidence: 100%=high, 80%=medium, 50%=low
Effort: Person-months of work

Example:
(5000 × 2 × 0.8) / 3 = 2667 RICE score
```

### MoSCoW Method

```
Must Have: Critical for launch, non-negotiable
Should Have: Important but not critical
Could Have: Nice to have, if time permits
Won't Have: Out of scope for this release
```

### Value vs Effort Matrix

```
        High Value
             │
    Quick    │   Big Bets
    Wins     │   (plan carefully)
─────────────┼─────────────
    Fill     │   Money
    Ins      │   Pit
             │
        Low Value

        Low Effort → High Effort
```

### Kano Model

```
Must-Be: Expected, dissatisfies if missing
Performance: More is better (linear)
Delighters: Unexpected, creates joy
Indifferent: No impact either way
Reverse: Some users hate it
```

## User Story Format

### Standard Format
```
As a [user persona]
I want to [action/feature]
So that [benefit/outcome]
```

### With Acceptance Criteria
```
As a subscriber
I want to pause my subscription
So that I can take a break without canceling

Acceptance Criteria:
- [ ] Pause option visible in account settings
- [ ] Can pause for 1, 2, or 3 months
- [ ] Billing stops during pause period
- [ ] Email confirmation sent
- [ ] Auto-resume notification sent 7 days before
```

### INVEST Criteria
```
I - Independent (self-contained)
N - Negotiable (not a contract)
V - Valuable (delivers value)
E - Estimable (can be sized)
S - Small (fits in a sprint)
T - Testable (clear acceptance)
```

## Roadmap Planning

### Now/Next/Later Framework

```
NOW (Current Quarter)
├── Feature A - In development
├── Feature B - Design phase
└── Feature C - Scoping

NEXT (Next Quarter)
├── Theme 1: [Strategic area]
│   ├── Initiative 1
│   └── Initiative 2
└── Theme 2: [Strategic area]

LATER (6+ Months)
├── Vision item 1
└── Vision item 2
```

### OKR Integration

```
Objective: [Qualitative goal]
├── KR1: [Measurable result] - [Current] → [Target]
├── KR2: [Measurable result] - [Current] → [Target]
└── KR3: [Measurable result] - [Current] → [Target]

Initiatives supporting this OKR:
- Initiative A
- Initiative B
```

## Quick Reference

| Framework | Best For |
|-----------|----------|
| RICE | Quantitative comparison |
| MoSCoW | Release scoping |
| Value/Effort | Quick triage |
| Kano | Understanding satisfaction |
| Jobs-to-be-Done | Deep user understanding |

## Stakeholder Communication

### Status Update Template
```
## [Feature] Status Update - [Date]

**Status**: 🟢 On Track | 🟡 At Risk | 🔴 Blocked

**Progress**:
- Completed: [what's done]
- In Progress: [what's happening]
- Up Next: [what's coming]

**Metrics**: [if launched]
**Blockers**: [if any]
**Decisions Needed**: [if any]
```

## Common Pitfalls

| Pitfall | Fix |
|---------|-----|
| Feature factory | Focus on outcomes, not output |
| No success metrics | Define upfront, measure post-launch |
| Scope creep | Ruthless prioritization |
| Building in isolation | Continuous user research |
| Over-specifying | Leave room for eng creativity |

## Related Skills

- `ux-researcher` - User research methods
- `deep-researcher` - Market research
- `data-analyst` - Metrics analysis
