---
name: validate
description: Run syntax validation and linting on project files
version: 1.0.0
---

# /validate

## Usage

```
/validate [path] [--type language]
```

## Description

Validates syntax and runs linting checks on project files. Automatically detects file types and runs appropriate validators.

## Options

| Option | Description | Default |
|--------|-------------|---------|
| `path` | File or directory to validate | Current directory |
| `--type` | Force file type (js, ts, py, json) | Auto-detect |
| `--fix` | Attempt to auto-fix issues | false |

## Examples

```bash
# Validate all files in current directory
/validate

# Validate specific file
/validate src/index.ts

# Validate all JavaScript files
/validate --type js

# Validate and attempt fixes
/validate --fix
```

## Validation Commands by Type

| Type | Command |
|------|---------|
| JavaScript | `node --check file.js` |
| TypeScript | `npx tsc --noEmit` |
| Python | `python -m py_compile file.py` |
| JSON | `python -m json.tool file.json` |
| YAML | `python -c "import yaml; yaml.safe_load(...)"` |

## Workflow

1. Detect file types in target path
2. Run appropriate syntax checker for each type
3. Collect and report errors
4. Exit with status code (0 = success, 1 = errors)

## Related Commands

- `/test` - Run test suites
- `/build` - Build the project
- `/review` - Code review

## Related Skills

- `js-typescript` - JavaScript/TypeScript patterns
- `python-dev` - Python development
- `code-reviewer` - Code review patterns
