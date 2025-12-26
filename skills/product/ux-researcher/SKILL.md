---
name: ux-researcher
description: User research methods, interview guides, usability testing, and persona development
version: 1.0.0
category: product
---

# UX Researcher

## When to Use

- Conducting user interviews
- Running usability tests
- Creating personas and journey maps
- Designing surveys
- Synthesizing research findings

## Research Methods

### When to Use What

| Method | Best For | Sample Size |
|--------|----------|-------------|
| Interviews | Deep understanding, "why" | 5-8 users |
| Usability tests | Finding friction | 5-7 users |
| Surveys | Quantitative data | 100+ responses |
| Card sorting | Information architecture | 15-30 users |
| A/B testing | Comparing options | Statistical significance |
| Diary studies | Behavior over time | 10-15 users |

## User Interview Guide

### Structure

```markdown
## Interview Guide: [Research Topic]

### Intro (5 min)
- Thank participant
- Explain purpose (learning, not testing them)
- Get consent for recording
- "There are no wrong answers"

### Warm-up (5 min)
- Tell me about your role
- How long have you been doing [activity]?
- Walk me through a typical day

### Core Questions (30 min)

**Current Behavior**
- How do you currently [task]?
- Walk me through the last time you [did task]
- What tools do you use for [activity]?

**Pain Points**
- What's the hardest part about [task]?
- What frustrates you about [current solution]?
- If you could wave a magic wand, what would change?

**Goals & Motivations**
- What are you trying to achieve with [task]?
- What does success look like?
- What would make this easier?

### Wrap-up (5 min)
- Is there anything I didn't ask that you expected?
- Any questions for me?
- Thank them, explain next steps
```

### Interview Tips

```
DO:
✅ Ask open-ended questions
✅ Follow up with "why?" and "tell me more"
✅ Let silence work (they'll fill it)
✅ Ask for specific examples
✅ Take notes on emotions, not just words

DON'T:
❌ Ask leading questions
❌ Suggest answers
❌ Talk more than listen
❌ Ask hypotheticals ("would you...")
❌ Show your design too early
```

## Usability Test Script

```markdown
## Usability Test: [Feature/Flow]

### Setup
- Prototype link: [URL]
- Recording: [Tool]
- Participants: [Number]
- Duration: [Time]

### Introduction
"We're testing the design, not you. Think aloud as you go.
If something is confusing, that's valuable feedback."

### Tasks

**Task 1: [Name]**
Scenario: "Imagine you want to [context]. Please [action]."
Success: [What completion looks like]
Observe: [What to watch for]

**Task 2: [Name]**
Scenario: "Now you want to [context]..."

### Post-Task Questions
- How easy or difficult was that? (1-5)
- What did you expect to happen?
- What would you do differently?

### Overall Questions
- What stood out to you?
- What was confusing?
- Would you use this? Why/why not?
```

## Persona Template

```markdown
## [Persona Name]

**Photo**: [Representative image]
**Quote**: "[Characteristic statement]"

### Demographics
- Age: [Range]
- Role: [Job title]
- Experience: [Years in field]
- Tech savvy: [Low/Medium/High]

### Goals
1. [Primary goal]
2. [Secondary goal]
3. [Personal goal]

### Pain Points
1. [Frustration 1]
2. [Frustration 2]
3. [Frustration 3]

### Behaviors
- [How they work]
- [Tools they use]
- [Habits relevant to product]

### Scenario
[Day-in-the-life narrative showing how they'd use product]
```

## Survey Design

### Question Types

```
Rating Scale (quantitative):
"How satisfied are you with X?" (1-5)

Multiple Choice (categorical):
"Which best describes your role?"
□ Manager  □ IC  □ Executive

Open-Ended (qualitative):
"What's the biggest challenge you face with X?"

Ranking (preference):
"Rank these features by importance (1=most)"
```

### Survey Best Practices

```
✅ Keep under 10 minutes
✅ Most important questions first
✅ One concept per question
✅ Balanced scales (equal positive/negative)
✅ Include "Not applicable" option
✅ Mobile-friendly design
✅ Test before sending

❌ Double-barreled questions
❌ Leading language
❌ Required open-ends
❌ Too many questions
❌ Jargon or complex wording
```

## Research Synthesis

### Affinity Mapping

```
1. Write each insight on sticky note
2. Group similar insights together
3. Name each group (theme)
4. Identify patterns across groups
5. Prioritize by frequency/impact
```

### Findings Template

```markdown
## Research Findings: [Study Name]

### Overview
- Method: [Interview/Usability/Survey]
- Participants: [Number, criteria]
- Dates: [When conducted]

### Key Findings

**Finding 1: [Theme]**
- Observation: [What we saw/heard]
- Evidence: [Quotes, data]
- Impact: [High/Medium/Low]
- Recommendation: [Action to take]

**Finding 2: [Theme]**
...

### Recommendations
| Priority | Finding | Action | Owner |
|----------|---------|--------|-------|
| P0 | Finding 1 | [Action] | [Name] |
| P1 | Finding 2 | [Action] | [Name] |

### Raw Data
[Link to recordings, notes, responses]
```

## Quick Reference

| Research Question | Method |
|-------------------|--------|
| "What do users need?" | Interviews, surveys |
| "Can users complete task?" | Usability test |
| "Which design is better?" | A/B test, preference test |
| "How do users behave?" | Analytics, diary study |
| "How should we organize?" | Card sort, tree test |

## Related Skills

- `product-manager` - Acting on research
- `data-analyst` - Quantitative analysis
- `deep-researcher` - Secondary research
