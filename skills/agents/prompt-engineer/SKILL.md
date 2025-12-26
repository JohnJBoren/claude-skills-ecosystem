---
name: prompt-engineer
description: Design effective prompts for LLMs with structured patterns, few-shot examples, and evaluation strategies
version: 1.0.0
category: agents
---

# Prompt Engineer

## When to Use

- Designing system prompts for agents
- Creating few-shot examples
- Structuring complex instructions
- Optimizing prompt performance
- Building evaluation frameworks

## Core Patterns

### System Prompt Structure

```
<role>
You are a [specific role] that [key capability].
</role>

<context>
[Background information the model needs]
</context>

<instructions>
[Step-by-step instructions for the task]
</instructions>

<constraints>
- Constraint 1
- Constraint 2
</constraints>

<output_format>
[Expected format of the response]
</output_format>
```

### Few-Shot Examples

```xml
<examples>
<example>
<input>User request here</input>
<output>Model response here</output>
</example>

<example>
<input>Another request</input>
<output>Another response</output>
</example>
</examples>
```

### Chain-of-Thought

```
Think through this step by step:
1. First, identify [aspect 1]
2. Then, analyze [aspect 2]
3. Consider [aspect 3]
4. Finally, synthesize your conclusion
```

### Structured Output

```xml
<output_schema>
{
  "analysis": "Your detailed analysis",
  "recommendation": "Your recommendation",
  "confidence": "high|medium|low",
  "reasoning": "Why you're confident/uncertain"
}
</output_schema>
```

## Prompt Templates

### Task Execution

```
You are tasked with [specific task].

Context:
[Relevant background]

Requirements:
- Requirement 1
- Requirement 2

Process:
1. Step 1
2. Step 2
3. Step 3

Output the result as [format].
```

### Code Generation

```
Generate [language] code that:
- Accomplishes [goal]
- Follows [style guide/patterns]
- Handles [edge cases]

Constraints:
- Use [specific libraries/frameworks]
- Avoid [anti-patterns]
- Include [error handling/tests]

Return only the code, no explanations.
```

### Analysis/Review

```
Analyze the following [content type]:

<content>
[Content to analyze]
</content>

Evaluate based on:
1. Criterion 1
2. Criterion 2
3. Criterion 3

For each criterion, provide:
- Current state
- Issues found
- Recommendations
- Priority (high/medium/low)
```

## Quick Reference

| Technique | Purpose |
|-----------|---------|
| Role assignment | Focus model behavior |
| XML tags | Structure complex prompts |
| Few-shot examples | Demonstrate expected output |
| Chain-of-thought | Improve reasoning quality |
| Output schemas | Ensure parseable responses |
| Constraints | Bound model behavior |

## Anti-Patterns to Avoid

| Anti-Pattern | Problem | Fix |
|--------------|---------|-----|
| Vague instructions | Unpredictable output | Be specific |
| No examples | Model guesses format | Add few-shot |
| Contradicting rules | Confused model | Resolve conflicts |
| Too many rules | Ignored constraints | Prioritize |
| Negative framing | "Don't do X" | "Do Y instead" |

## Evaluation Framework

### Qualitative Criteria

```
- Accuracy: Is the output factually correct?
- Relevance: Does it address the actual request?
- Completeness: Are all aspects covered?
- Format: Does it match expected structure?
- Tone: Is the voice appropriate?
```

### Quantitative Metrics

```
- Task completion rate
- Output parse success rate
- User satisfaction scores
- Token efficiency (output quality / tokens used)
- Latency (time to first token, total time)
```

### A/B Testing Prompts

```markdown
## Experiment: [Name]

**Hypothesis:** [What you expect to improve]

**Variant A (Control):**
[Current prompt]

**Variant B (Treatment):**
[Modified prompt]

**Metrics:**
- Primary: [Main success metric]
- Secondary: [Supporting metrics]

**Results:**
- A: [scores]
- B: [scores]

**Conclusion:** [Which wins and why]
```

## Claude-Specific Tips

- Claude responds well to XML tags for structure
- Use `<thinking>` tags for scratchpad reasoning
- Prefill assistant responses to guide format
- Avoid roleplay that conflicts with Claude's values
- Be direct - Claude doesn't need excessive politeness

## Prefilling Pattern

```python
response = client.messages.create(
    model="claude-sonnet-4-20250514",
    messages=[
        {"role": "user", "content": "Analyze this code..."},
        {"role": "assistant", "content": "```json\n{"}  # Prefill
    ]
)
# Response continues from prefill
```

## Temperature Guidelines

| Temperature | Use Case |
|-------------|----------|
| 0.0 | Deterministic, factual tasks |
| 0.3 | Balanced (default for most) |
| 0.7 | Creative writing, brainstorming |
| 1.0 | Maximum creativity, high variance |

## Related Skills

- `strands-agents` - Agent development with prompts
- `claude-agent-sdk` - Claude API integration
- `deep-researcher` - Research prompt strategies
