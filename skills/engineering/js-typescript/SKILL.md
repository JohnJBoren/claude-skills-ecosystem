---
name: js-typescript
description: JavaScript and TypeScript development patterns, module systems, async patterns, and tooling
version: 1.0.0
category: engineering
---

# JavaScript & TypeScript

## When to Use

- Writing JavaScript or TypeScript code
- Configuring build tools and bundlers
- Working with module systems (ESM, CJS)
- Implementing async patterns
- Type definitions and generics

## Module Systems

### ES Modules (ESM) - Preferred

```typescript
// Named exports
export const helper = () => {}
export function process() {}

// Default export
export default class MyClass {}

// Named imports
import { helper, process } from './utils'

// Default import
import MyClass from './MyClass'

// Namespace import
import * as utils from './utils'

// Dynamic import
const module = await import('./dynamic')
```

### CommonJS (CJS) - Legacy

```javascript
// Exports
module.exports = { helper, process }
module.exports.helper = () => {}

// Imports
const { helper } = require('./utils')
const utils = require('./utils')
```

### Package.json Configuration

```json
{
  "type": "module",           // Use ESM by default
  "main": "./dist/index.cjs", // CJS entry
  "module": "./dist/index.js", // ESM entry
  "exports": {
    ".": {
      "import": "./dist/index.js",
      "require": "./dist/index.cjs"
    }
  }
}
```

## TypeScript Patterns

### Type Definitions

```typescript
// Interface (extendable)
interface User {
  id: string
  name: string
  email?: string  // Optional
}

// Type alias
type Status = 'pending' | 'active' | 'inactive'
type UserWithStatus = User & { status: Status }

// Generic types
type Result<T> = { data: T; error: null } | { data: null; error: Error }

// Utility types
type PartialUser = Partial<User>           // All optional
type RequiredUser = Required<User>         // All required
type UserName = Pick<User, 'name'>         // Subset
type UserNoEmail = Omit<User, 'email'>     // Exclude
type ReadonlyUser = Readonly<User>         // Immutable
```

### Generic Functions

```typescript
function first<T>(arr: T[]): T | undefined {
  return arr[0]
}

function map<T, U>(arr: T[], fn: (item: T) => U): U[] {
  return arr.map(fn)
}

// With constraints
function getProperty<T, K extends keyof T>(obj: T, key: K): T[K] {
  return obj[key]
}
```

### Type Guards

```typescript
// typeof guard
function process(value: string | number) {
  if (typeof value === 'string') {
    return value.toUpperCase()  // TypeScript knows it's string
  }
  return value * 2  // TypeScript knows it's number
}

// Custom type guard
function isUser(obj: unknown): obj is User {
  return typeof obj === 'object' && obj !== null && 'id' in obj
}

if (isUser(data)) {
  console.log(data.name)  // TypeScript knows it's User
}
```

## Async Patterns

### Promises

```typescript
// Promise creation
const promise = new Promise<string>((resolve, reject) => {
  setTimeout(() => resolve('done'), 1000)
})

// Chaining
fetchData()
  .then(process)
  .then(save)
  .catch(handleError)
  .finally(cleanup)

// Parallel execution
const [a, b, c] = await Promise.all([fetchA(), fetchB(), fetchC()])

// Race (first to resolve/reject)
const fastest = await Promise.race([fetchA(), fetchB()])

// All settled (never rejects)
const results = await Promise.allSettled([fetchA(), fetchB()])
results.forEach(r => {
  if (r.status === 'fulfilled') console.log(r.value)
  else console.log(r.reason)
})
```

### Async/Await

```typescript
async function fetchUser(id: string): Promise<User> {
  try {
    const response = await fetch(`/api/users/${id}`)
    if (!response.ok) throw new Error(`HTTP ${response.status}`)
    return await response.json()
  } catch (error) {
    console.error('Failed to fetch user:', error)
    throw error
  }
}

// Parallel with async/await
async function fetchAll() {
  const [users, posts] = await Promise.all([
    fetchUsers(),
    fetchPosts()
  ])
  return { users, posts }
}
```

### Error Handling

```typescript
// Result pattern (no exceptions)
type Result<T, E = Error> =
  | { ok: true; value: T }
  | { ok: false; error: E }

async function safeFetch<T>(url: string): Promise<Result<T>> {
  try {
    const res = await fetch(url)
    const data = await res.json()
    return { ok: true, value: data }
  } catch (error) {
    return { ok: false, error: error as Error }
  }
}

const result = await safeFetch<User>('/api/user')
if (result.ok) {
  console.log(result.value.name)
} else {
  console.error(result.error.message)
}
```

## Quick Reference

| Pattern | Use Case |
|---------|----------|
| `interface` | Object shapes, extendable |
| `type` | Unions, intersections, mapped |
| `generics` | Reusable type-safe functions |
| `as const` | Literal types from values |
| `satisfies` | Type check without widening |

## tsconfig.json Essentials

```json
{
  "compilerOptions": {
    "target": "ES2022",
    "module": "NodeNext",
    "moduleResolution": "NodeNext",
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "outDir": "dist",
    "declaration": true,
    "sourceMap": true
  },
  "include": ["src"],
  "exclude": ["node_modules", "dist"]
}
```

## Common Pitfalls

| Pitfall | Problem | Fix |
|---------|---------|-----|
| `any` overuse | Loses type safety | Use `unknown` + guards |
| Missing `await` | Promise not resolved | Add await or .then() |
| Callback hell | Unreadable nested code | Use async/await |
| `==` vs `===` | Type coercion bugs | Always use `===` |
| `this` binding | Lost context | Arrow functions or bind |
| Array mutation | Unexpected changes | Use spread/map |

## Build Tools

### Vite (Recommended for new projects)

```bash
npm create vite@latest my-app -- --template react-ts
```

### esbuild (Fast bundling)

```javascript
import { build } from 'esbuild'

await build({
  entryPoints: ['src/index.ts'],
  bundle: true,
  outfile: 'dist/bundle.js',
  platform: 'node',
  format: 'esm'
})
```

### TypeScript Compiler

```bash
# Type check only
tsc --noEmit

# Build
tsc

# Watch mode
tsc --watch
```

## Related Skills

- `test-engineer` - Jest testing patterns
- `debugger` - JavaScript debugging
- `refactor-guide` - Code improvement patterns
