---
name: documentation
description: Technical writing patterns, API docs, README templates, and ADRs
version: 1.0.0
category: engineering
---

# Documentation

## When to Use

- Writing READMEs
- Creating API documentation
- Recording architecture decisions
- Maintaining changelogs
- Documenting code

## README Template

```markdown
# Project Name

Brief description of what this project does.

## Features

- Feature 1
- Feature 2
- Feature 3

## Quick Start

\`\`\`bash
npm install
npm start
\`\`\`

## Installation

### Prerequisites

- Node.js 20+
- PostgreSQL 15+

### Setup

1. Clone the repository
2. Install dependencies: `npm install`
3. Configure environment: `cp .env.example .env`
4. Run migrations: `npm run migrate`
5. Start server: `npm start`

## Usage

\`\`\`javascript
import { Client } from 'mylib'

const client = new Client({ apiKey: 'xxx' })
const result = await client.doThing()
\`\`\`

## API Reference

See [API Documentation](./docs/api.md)

## Configuration

| Variable | Description | Default |
|----------|-------------|---------|
| `PORT` | Server port | `3000` |
| `DATABASE_URL` | Database connection | Required |

## Contributing

See [CONTRIBUTING.md](./CONTRIBUTING.md)

## License

MIT - see [LICENSE](./LICENSE)
```

## API Documentation

### Endpoint Documentation

```markdown
## Create User

Creates a new user account.

**Endpoint:** `POST /api/users`

**Authentication:** Required (Bearer token)

**Request Body:**

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| email | string | Yes | User email address |
| name | string | Yes | Display name |
| role | string | No | User role (default: "user") |

**Example Request:**

\`\`\`bash
curl -X POST https://api.example.com/users \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{"email": "user@example.com", "name": "John"}'
\`\`\`

**Success Response (201):**

\`\`\`json
{
  "id": "usr_123",
  "email": "user@example.com",
  "name": "John",
  "role": "user",
  "createdAt": "2024-01-15T10:30:00Z"
}
\`\`\`

**Error Responses:**

| Status | Description |
|--------|-------------|
| 400 | Invalid request body |
| 401 | Unauthorized |
| 409 | Email already exists |
```

## Architecture Decision Records (ADR)

```markdown
# ADR-001: Use PostgreSQL for primary database

## Status

Accepted

## Context

We need to choose a primary database for our application.
Requirements include:
- ACID transactions
- JSON support
- Strong ecosystem
- Team familiarity

## Decision

We will use PostgreSQL 15+ as our primary database.

## Alternatives Considered

1. **MySQL** - Good option but weaker JSON support
2. **MongoDB** - Flexible schema but lack of transactions
3. **SQLite** - Not suitable for production scale

## Consequences

### Positive
- Strong data integrity
- Excellent JSON/JSONB support
- Rich extension ecosystem
- Good cloud provider support

### Negative
- More complex than SQLite for development
- Requires more operational knowledge
- Connection pooling needed at scale

## References

- [PostgreSQL Documentation](https://postgresql.org/docs)
- [Team RFC Discussion](link)
```

## Changelog (Keep a Changelog)

```markdown
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Added
- New feature X

## [1.2.0] - 2024-01-15

### Added
- User authentication via OAuth2
- Rate limiting on API endpoints

### Changed
- Improved error messages

### Fixed
- Memory leak in connection pool

### Security
- Updated dependencies to patch CVE-2024-XXX

## [1.1.0] - 2024-01-01

### Added
- Initial release
```

## Code Comments

### When to Comment

```
✅ Comment:
- Why (not what) - explain reasoning
- Complex algorithms
- Non-obvious side effects
- TODO/FIXME with issue links
- Public API documentation

❌ Don't Comment:
- What the code does (make code clearer instead)
- Obvious things
- Commented-out code (delete it)
- Outdated information
```

### JSDoc/TSDoc

```typescript
/**
 * Calculates the total price including tax.
 *
 * @param items - Array of cart items
 * @param taxRate - Tax rate as decimal (e.g., 0.08 for 8%)
 * @returns Total price with tax applied
 *
 * @example
 * ```ts
 * const total = calculateTotal([{ price: 10 }], 0.08)
 * // Returns 10.80
 * ```
 */
function calculateTotal(items: CartItem[], taxRate: number): number {
  const subtotal = items.reduce((sum, item) => sum + item.price, 0)
  return subtotal * (1 + taxRate)
}
```

### Python Docstrings

```python
def calculate_total(items: list[CartItem], tax_rate: float) -> float:
    """Calculate the total price including tax.

    Args:
        items: List of cart items with price attribute.
        tax_rate: Tax rate as decimal (e.g., 0.08 for 8%).

    Returns:
        Total price with tax applied.

    Raises:
        ValueError: If tax_rate is negative.

    Example:
        >>> calculate_total([CartItem(price=10)], 0.08)
        10.80
    """
    if tax_rate < 0:
        raise ValueError("Tax rate cannot be negative")
    subtotal = sum(item.price for item in items)
    return subtotal * (1 + tax_rate)
```

## Quick Reference

| Doc Type | Purpose | Update Frequency |
|----------|---------|------------------|
| README | Project overview | Each release |
| API docs | Endpoint reference | Each API change |
| ADRs | Architecture decisions | When decisions made |
| Changelog | Version history | Each release |
| Inline comments | Code clarification | With code changes |

## Documentation Tools

| Tool | Purpose |
|------|---------|
| MkDocs | Documentation sites |
| Docusaurus | React-based docs |
| Swagger/OpenAPI | API documentation |
| TypeDoc | TypeScript API docs |
| Sphinx | Python documentation |

## Common Pitfalls

| Issue | Solution |
|-------|----------|
| Outdated docs | Automate where possible |
| Too verbose | Focus on essential info |
| No examples | Add code examples |
| Missing context | Explain why, not just what |
| Inconsistent style | Use templates |

## Related Skills

- `code-reviewer` - Review documentation
- `content-strategist` - Writing strategy
