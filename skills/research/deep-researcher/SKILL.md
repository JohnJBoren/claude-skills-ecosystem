---
name: deep-researcher
description: Comprehensive research workflows for analyzing topics, synthesizing information, and producing structured findings
version: 1.0.0
category: research
---

# Deep Researcher

## When to Use

- Investigating complex technical topics
- Comparing technologies, frameworks, or approaches
- Synthesizing information from multiple sources
- Creating comprehensive analysis reports
- Identifying knowledge gaps and next steps

## Research Workflow

### Phase 1: Scope Definition

1. **Define the question** - What exactly are we trying to learn?
2. **Identify constraints** - Time, depth, sources available
3. **Set success criteria** - What would a complete answer look like?
4. **List known unknowns** - What gaps do we need to fill?

### Phase 2: Source Discovery

```
Primary Sources (highest credibility):
├── Official documentation
├── Academic papers
├── Authoritative blog posts (from maintainers)
└── GitHub repositories (code as source of truth)

Secondary Sources:
├── Technical tutorials
├── Community discussions (Stack Overflow, Reddit)
├── Conference talks
└── Third-party comparisons

Tertiary Sources (use cautiously):
├── AI-generated summaries
├── Aggregator sites
└── Outdated documentation
```

### Phase 3: Information Gathering

**For each source:**
1. Assess credibility (author expertise, date, citations)
2. Extract key claims with attribution
3. Note contradictions or disagreements
4. Identify gaps requiring follow-up

### Phase 4: Synthesis

**Pattern: CLAIM → EVIDENCE → CONFIDENCE**

```
CLAIM: [Statement about the topic]
EVIDENCE:
  - Source A says X (2024, high credibility)
  - Source B says Y (2023, medium credibility)
CONFIDENCE: High/Medium/Low
NOTES: Any caveats or contradictions
```

### Phase 5: Output

**Standard Research Report Structure:**

```markdown
# [Topic] Research Summary

## Executive Summary
[2-3 sentence overview]

## Key Findings
1. Finding 1 - [confidence level]
2. Finding 2 - [confidence level]
3. Finding 3 - [confidence level]

## Detailed Analysis

### [Subtopic 1]
[Analysis with citations]

### [Subtopic 2]
[Analysis with citations]

## Gaps & Uncertainties
- Unknown 1
- Conflicting information on X

## Recommendations
1. Recommendation 1
2. Recommendation 2

## Sources
- [Source 1](url) - brief description
- [Source 2](url) - brief description
```

## Quick Reference

| Stage | Output |
|-------|--------|
| Scope | Clear question + constraints |
| Discovery | Source list with credibility ratings |
| Gathering | Extracted claims with citations |
| Synthesis | Confidence-rated findings |
| Output | Structured report |

## Source Credibility Assessment

| Factor | High | Low |
|--------|------|-----|
| Author | Domain expert, maintainer | Anonymous, unknown |
| Date | Last 12 months | 3+ years old |
| Citations | Referenced by others | No references |
| Venue | Official docs, peer-reviewed | Random blog |
| Conflicts | Disclosed | Hidden |

## Research Prompts

### Initial Scoping
```
"What are the key questions I need to answer about [topic]?"
"What prior knowledge do I have, and what are my assumptions?"
"Who are the authoritative voices on this topic?"
```

### During Research
```
"Does this source contradict anything I've found before?"
"What's the date and context of this information?"
"Is this a primary source or interpretation?"
```

### Synthesis
```
"What patterns emerge across sources?"
"Where do sources disagree, and why?"
"What's still unknown or uncertain?"
```

## Common Pitfalls

- Confirmation bias - Seeking sources that agree with existing beliefs
- Recency bias - Assuming newer is always better
- Authority fallacy - Trusting big names without verification
- Shallow synthesis - Listing facts without connecting them
- Missing context - Ignoring conditions under which claims hold

## Comparison Research Template

```markdown
# [Option A] vs [Option B] Comparison

## Evaluation Criteria
| Criterion | Weight | A Score | B Score |
|-----------|--------|---------|---------|
| Criterion 1 | High | | |
| Criterion 2 | Medium | | |

## Detailed Comparison

### [Criterion 1]
**Option A:** [Analysis]
**Option B:** [Analysis]
**Winner:** [A/B/Tie] because...

## Recommendation
[Based on your specific context, choose X because...]
```

## Related Skills

- `data-analyst` - Quantitative analysis
- `competitive-intel` - Market research
- `prompt-engineer` - Structuring research queries
