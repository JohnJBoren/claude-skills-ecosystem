---
name: refactor-guide
description: Safe refactoring patterns, code smell identification, and migration strategies
version: 1.0.0
category: engineering
---

# Refactor Guide

## When to Use

- Improving code structure without changing behavior
- Reducing technical debt
- Preparing code for new features
- Migrating between patterns or libraries
- Simplifying complex code

## Refactoring Principles

### The Rules

1. **Tests first** - Ensure tests exist before refactoring
2. **Small steps** - One change at a time, verify after each
3. **Behavior unchanged** - No new features during refactor
4. **Commit often** - Each small step gets a commit

### When to Refactor

```
✅ Good times:
- Before adding a feature (prepare the ground)
- After getting tests passing (clean up)
- During code review (address feedback)
- When you understand the code well

❌ Bad times:
- Under deadline pressure
- Without tests
- Without understanding the code
- Mixing with feature work
```

## Code Smells

### Functions

| Smell | Sign | Fix |
|-------|------|-----|
| Too long | > 20 lines | Extract functions |
| Too many params | > 3 parameters | Use object/config |
| Flag arguments | Boolean params | Split into two functions |
| Dead code | Unused code paths | Delete it |
| Duplicated code | Copy-paste | Extract shared function |

### Classes

| Smell | Sign | Fix |
|-------|------|-----|
| God class | Does everything | Split responsibilities |
| Data class | Only getters/setters | Add behavior or use struct |
| Feature envy | Uses other class's data | Move method |
| Inappropriate intimacy | Too coupled | Reduce dependencies |

### Structure

| Smell | Sign | Fix |
|-------|------|-----|
| Deep nesting | > 3 levels | Early returns, extract |
| Long chains | `a.b.c.d.e` | Intermediate vars, Law of Demeter |
| Magic numbers | Unexplained values | Named constants |
| Primitive obsession | Strings for everything | Value objects |

## Refactoring Patterns

### Extract Function

```typescript
// Before
function processOrder(order) {
  // Validate
  if (!order.items || order.items.length === 0) {
    throw new Error('Empty order')
  }
  if (!order.customer) {
    throw new Error('No customer')
  }
  // Calculate total
  let total = 0
  for (const item of order.items) {
    total += item.price * item.quantity
  }
  // ... more code
}

// After
function processOrder(order) {
  validateOrder(order)
  const total = calculateTotal(order.items)
  // ... more code
}

function validateOrder(order) {
  if (!order.items || order.items.length === 0) {
    throw new Error('Empty order')
  }
  if (!order.customer) {
    throw new Error('No customer')
  }
}

function calculateTotal(items) {
  return items.reduce((sum, item) => sum + item.price * item.quantity, 0)
}
```

### Replace Conditional with Polymorphism

```typescript
// Before
function getSpeed(vehicle) {
  switch (vehicle.type) {
    case 'car': return vehicle.enginePower * 0.5
    case 'bicycle': return vehicle.gears * 3
    case 'airplane': return vehicle.thrust * 10
  }
}

// After
interface Vehicle {
  getSpeed(): number
}

class Car implements Vehicle {
  getSpeed() { return this.enginePower * 0.5 }
}

class Bicycle implements Vehicle {
  getSpeed() { return this.gears * 3 }
}

class Airplane implements Vehicle {
  getSpeed() { return this.thrust * 10 }
}
```

### Replace Nested Conditionals with Guard Clauses

```typescript
// Before
function getPayAmount(employee) {
  let result
  if (employee.isSeparated) {
    result = { amount: 0, reason: 'separated' }
  } else {
    if (employee.isRetired) {
      result = { amount: 0, reason: 'retired' }
    } else {
      result = { amount: employee.salary, reason: 'active' }
    }
  }
  return result
}

// After
function getPayAmount(employee) {
  if (employee.isSeparated) return { amount: 0, reason: 'separated' }
  if (employee.isRetired) return { amount: 0, reason: 'retired' }
  return { amount: employee.salary, reason: 'active' }
}
```

### Introduce Parameter Object

```typescript
// Before
function createUser(name, email, age, country, city, zip) { }

// After
interface Address {
  country: string
  city: string
  zip: string
}

interface CreateUserParams {
  name: string
  email: string
  age: number
  address: Address
}

function createUser(params: CreateUserParams) { }
```

## Quick Reference

| Refactoring | When to Use |
|-------------|-------------|
| Extract function | Long function, repeated code |
| Inline function | Overly simple delegation |
| Extract variable | Complex expression |
| Rename | Unclear naming |
| Move function | Feature envy |
| Replace temp with query | Temp used multiple times |
| Split loop | Loop does multiple things |
| Replace magic number | Unexplained literals |

## Migration Strategies

### Strangler Fig Pattern

```
1. Identify component to replace
2. Create new implementation alongside old
3. Route new features to new code
4. Gradually migrate existing features
5. Remove old code when fully migrated
```

### Branch by Abstraction

```
1. Create abstraction over existing code
2. Change clients to use abstraction
3. Create new implementation
4. Switch abstraction to new implementation
5. Remove old implementation
```

### Feature Flags

```typescript
function getFeatureImplementation() {
  if (featureFlags.useNewImplementation) {
    return new NewImplementation()
  }
  return new LegacyImplementation()
}
```

## Safe Refactoring Checklist

```
□ Tests exist and pass
□ I understand what the code does
□ I have a clear goal for this refactoring
□ I'm making one small change at a time
□ I'm running tests after each change
□ I'm committing after each successful change
□ I'm not mixing refactoring with new features
□ I have a way to revert if needed
```

## Common Pitfalls

- Refactoring without tests
- Too many changes at once
- Mixing refactoring with features
- Not committing intermediate steps
- Premature abstraction
- Over-engineering simple code

## Related Skills

- `test-engineer` - Tests before refactoring
- `code-reviewer` - Review refactoring PRs
- `debugger` - Understanding code to refactor
