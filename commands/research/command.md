---
name: research
description: Start a structured research workflow on a topic
version: 1.0.0
---

# /research

## Usage

```
/research <topic> [--depth level] [--output format]
```

## Description

Initiates a structured research workflow following the deep-researcher skill patterns. Guides through scoping, source discovery, information gathering, and synthesis.

## Options

| Option | Description | Default |
|--------|-------------|---------|
| `--depth` | Research depth (quick, standard, deep) | standard |
| `--output` | Output format (summary, report, comparison) | summary |
| `--sources` | Limit source types (docs, code, papers) | all |

## Depth Levels

| Level | Description | Time |
|-------|-------------|------|
| `quick` | Top sources only, key facts | ~5 min |
| `standard` | Multiple sources, balanced analysis | ~15 min |
| `deep` | Comprehensive, all sources, synthesis | ~30 min |

## Examples

```bash
# Quick research on a topic
/research "Strands vs LangChain" --depth quick

# Standard research with report output
/research "MCP best practices" --output report

# Deep research comparing options
/research "CDK vs Terraform" --output comparison --depth deep

# Research limited to documentation
/research "Claude tool use" --sources docs
```

## Output Formats

### Summary (default)
```
Key findings in 3-5 bullet points with confidence levels.
```

### Report
```
Full structured report with:
- Executive summary
- Detailed findings
- Gaps and uncertainties
- Recommendations
- Sources
```

### Comparison
```
Side-by-side comparison table:
- Evaluation criteria
- Scores for each option
- Winner per criterion
- Overall recommendation
```

## Workflow

1. **Scope** - Clarify the research question
2. **Discover** - Identify relevant sources
3. **Gather** - Extract key information
4. **Synthesize** - Combine findings
5. **Output** - Generate formatted result

## Interactive Mode

Without arguments, `/research` enters interactive mode:
```
> /research
? What topic would you like to research? [input]
? How deep should the research go? [quick/standard/deep]
? What output format? [summary/report/comparison]
```

## Related Commands

- `/analyze` - Data analysis workflow
- `/docs` - Documentation generation
- `/plan` - Project planning

## Related Skills

- `deep-researcher` - Research methodology
- `competitive-intel` - Market research
- `data-analyst` - Quantitative analysis
