# Claude Skills Ecosystem

A comprehensive collection of 27 skills and 3 commands for Claude Code, covering agents, engineering, infrastructure, marketing, product, and research domains.

## Quick Install

```bash
git clone https://github.com/YOUR_USERNAME/claude-skills-ecosystem.git ~/.claude-skills
cd ~/.claude-skills
./install.sh
```

## Skills Overview

### Agents (5 skills)
| Skill | Description |
|-------|-------------|
| `strands-agents` | Strands Agents TypeScript SDK patterns |
| `strands-mcp` | MCP integration with Strands |
| `claude-agent-sdk` | Claude API agent patterns |
| `mcp-builder` | Build MCP servers |
| `prompt-engineer` | Prompt design patterns |

### Engineering (9 skills)
| Skill | Description |
|-------|-------------|
| `test-engineer` | Unit, integration, E2E testing |
| `debugger` | Debugging workflows |
| `js-typescript` | JavaScript/TypeScript patterns |
| `python-dev` | Python development |
| `refactor-guide` | Safe refactoring patterns |
| `code-reviewer` | Code review checklists |
| `git-workflow` | Git best practices |
| `ci-cd` | CI/CD pipelines |
| `documentation` | Technical writing |

### Infrastructure (3 skills)
| Skill | Description |
|-------|-------------|
| `cdk-architect` | AWS CDK patterns |
| `docker-compose` | Container orchestration |
| `terraform-infra` | Terraform IaC |

### Marketing (4 skills)
| Skill | Description |
|-------|-------------|
| `content-strategist` | Content planning |
| `copywriter` | Persuasive writing |
| `social-media` | Platform optimization |
| `email-campaigns` | Email marketing |

### Product (3 skills)
| Skill | Description |
|-------|-------------|
| `product-manager` | PRDs, prioritization |
| `ux-researcher` | User research methods |
| `frontend-design` | UI/UX implementation |

### Research (3 skills)
| Skill | Description |
|-------|-------------|
| `deep-researcher` | Research workflows |
| `data-analyst` | Data analysis patterns |
| `competitive-intel` | Competitive analysis |

## Commands

| Command | Description |
|---------|-------------|
| `/validate` | Syntax validation |
| `/scaffold` | Create from templates |
| `/research` | Research workflow |

## Directory Structure

```
claude-skills-ecosystem/
├── skills/
│   ├── agents/
│   │   ├── strands-agents/
│   │   ├── strands-mcp/
│   │   ├── claude-agent-sdk/
│   │   ├── mcp-builder/
│   │   └── prompt-engineer/
│   ├── engineering/
│   │   ├── test-engineer/
│   │   ├── debugger/
│   │   ├── js-typescript/
│   │   ├── python-dev/
│   │   ├── refactor-guide/
│   │   ├── code-reviewer/
│   │   ├── git-workflow/
│   │   ├── ci-cd/
│   │   └── documentation/
│   ├── infrastructure/
│   │   ├── cdk-architect/
│   │   ├── docker-compose/
│   │   └── terraform-infra/
│   ├── marketing/
│   │   ├── content-strategist/
│   │   ├── copywriter/
│   │   ├── social-media/
│   │   └── email-campaigns/
│   ├── product/
│   │   ├── product-manager/
│   │   ├── ux-researcher/
│   │   └── frontend-design/
│   ├── research/
│   │   ├── deep-researcher/
│   │   ├── data-analyst/
│   │   └── competitive-intel/
│   └── templates/
├── commands/
│   ├── validate/
│   ├── scaffold/
│   ├── research/
│   └── templates/
├── install.sh
└── README.md
```

## Updating

To get the latest skills:

```bash
cd ~/.claude-skills
git pull
```

Skills are symlinked, so updates take effect immediately.

## Creating Custom Skills

Use the template at `skills/templates/SKILL.md`:

```yaml
---
name: skill-name
description: One-line description
version: 1.0.0
category: agents|engineering|infrastructure|marketing|product|research
---

# Skill Name

## When to Use
- Trigger condition 1
- Trigger condition 2

## Core Workflow
...
```

## Uninstall

```bash
rm ~/.claude/skills
rm ~/.claude/commands
rm -rf ~/.claude-skills
```

## License

MIT
