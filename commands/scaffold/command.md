---
name: scaffold
description: Create new components, modules, or projects from templates
version: 1.0.0
---

# /scaffold

## Usage

```
/scaffold <type> <name> [--template name] [--path dir]
```

## Description

Scaffolds new code structures from templates. Supports various project types and can use custom templates.

## Types

| Type | Description | Creates |
|------|-------------|---------|
| `skill` | Claude Code skill | SKILL.md + scripts/ |
| `command` | Slash command | command.md |
| `agent` | Strands agent | Agent setup with tools |
| `mcp-server` | MCP server | Server with stdio transport |
| `lambda` | AWS Lambda | Handler + CDK stack |
| `component` | React component | Component + tests |
| `api` | API endpoint | Route + handler |

## Options

| Option | Description | Default |
|--------|-------------|---------|
| `--template` | Template name to use | default |
| `--path` | Output directory | Current directory |
| `--force` | Overwrite existing files | false |

## Examples

```bash
# Create a new skill
/scaffold skill my-skill

# Create a Strands agent
/scaffold agent weather-agent

# Create an MCP server
/scaffold mcp-server file-tools

# Create a Lambda function
/scaffold lambda process-orders --path lib/

# Create with custom template
/scaffold component UserProfile --template typescript
```

## Skill Scaffold Output

```
skills/my-skill/
├── SKILL.md         # Skill documentation
├── scripts/         # Helper scripts
│   └── helper.sh
└── references/      # Reference materials (optional)
```

## Agent Scaffold Output

```
agents/weather-agent/
├── index.ts         # Main agent file
├── tools/           # Tool definitions
│   └── weather.ts
├── package.json
└── tsconfig.json
```

## MCP Server Scaffold Output

```
mcp-servers/file-tools/
├── src/
│   ├── index.ts     # Server entry point
│   └── tools.ts     # Tool implementations
├── package.json
└── tsconfig.json
```

## Workflow

1. Select type and template
2. Create directory structure
3. Generate files from template
4. Replace placeholders with provided name
5. Run post-scaffold hooks (npm install, etc.)

## Related Commands

- `/validate` - Validate generated code
- `/test` - Run tests on new code
- `/docs` - Generate documentation

## Related Skills

- `strands-agents` - Agent development
- `mcp-builder` - MCP server development
- `cdk-architect` - AWS CDK patterns
