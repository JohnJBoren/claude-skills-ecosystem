---
name: code-reviewer
description: Code review patterns, checklists, and feedback strategies for quality and security
version: 1.0.0
category: engineering
---

# Code Reviewer

## When to Use

- Reviewing pull requests
- Providing code feedback
- Checking for security issues
- Ensuring code quality standards
- Mentoring through reviews

## Review Workflow

### Step 1: Understand Context

```
1. Read PR description and linked issues
2. Understand the goal of the change
3. Check if approach makes sense
4. Note any architectural implications
```

### Step 2: Review Structure

```
1. Files changed - are they appropriate?
2. Size - is it reviewable (< 400 lines ideal)?
3. Tests - are they included?
4. Documentation - updated if needed?
```

### Step 3: Review Code

```
1. Correctness - does it work?
2. Security - any vulnerabilities?
3. Performance - any obvious issues?
4. Maintainability - readable and simple?
5. Style - follows conventions?
```

### Step 4: Provide Feedback

```
1. Be specific and actionable
2. Explain why, not just what
3. Distinguish blocking vs. suggestions
4. Acknowledge good work
```

## Review Checklist

### Correctness

- [ ] Logic is correct
- [ ] Edge cases handled
- [ ] Error handling present
- [ ] No obvious bugs
- [ ] Behavior matches requirements

### Security

- [ ] No hardcoded secrets
- [ ] Input validation present
- [ ] SQL injection prevented
- [ ] XSS prevented
- [ ] Auth/authz checked
- [ ] Sensitive data protected

### Performance

- [ ] No N+1 queries
- [ ] Efficient algorithms
- [ ] Appropriate caching
- [ ] No memory leaks
- [ ] Async where beneficial

### Maintainability

- [ ] Clear naming
- [ ] Functions are focused
- [ ] DRY (no duplication)
- [ ] Appropriate abstraction
- [ ] Comments where needed

### Testing

- [ ] Tests exist for new code
- [ ] Edge cases tested
- [ ] Tests are maintainable
- [ ] No flaky tests
- [ ] Good coverage

## Feedback Patterns

### Prefix Convention

```
[blocking] Must fix before merge
[suggestion] Consider this improvement
[question] Seeking clarification
[nit] Minor style preference
[praise] Calling out good work
```

### Good Feedback Examples

```markdown
[blocking] This query runs for each item in the loop, causing N+1.
Consider batch loading:
`const users = await User.findMany({ where: { id: { in: ids } } })`

[suggestion] This conditional logic is repeated in three places.
Consider extracting to a helper function like `isValidStatus(status)`.

[question] I'm not sure I understand the business logic here.
Could you add a comment explaining when this branch is taken?

[nit] Prefer `const` here since `user` is never reassigned.

[praise] Nice use of the builder pattern here - makes the API
very readable!
```

### Bad Feedback Examples

```markdown
❌ "This is wrong" (not specific)
❌ "I would do it differently" (no explanation)
❌ "???" (not helpful)
❌ "This code is bad" (not actionable)
```

## Security Review Checklist

### Injection

```
□ SQL: Using parameterized queries
□ Command: No shell exec with user input
□ XSS: Output encoding/escaping
□ Template: No user input in templates
□ Path: No user input in file paths
```

### Authentication

```
□ Passwords hashed (bcrypt/argon2)
□ Sessions properly managed
□ Tokens are secure (signed, expiring)
□ MFA considered for sensitive ops
```

### Authorization

```
□ Access controls on all endpoints
□ Object-level permissions checked
□ Admin functions protected
□ No privilege escalation possible
```

### Data Protection

```
□ Sensitive data encrypted at rest
□ PII handling compliant
□ Logging doesn't leak secrets
□ Error messages don't expose internals
```

## Quick Reference

| Priority | Impact | Examples |
|----------|--------|----------|
| Blocking | Breaks functionality | Logic errors, security holes |
| High | Causes problems | Performance issues, missing tests |
| Medium | Should improve | Maintainability, clarity |
| Low | Nice to have | Style, naming preferences |

## Anti-Patterns to Flag

| Anti-Pattern | Issue | Suggest |
|--------------|-------|---------|
| God class | Too many responsibilities | Split into focused classes |
| Magic numbers | Unexplained values | Named constants |
| Deep nesting | Hard to follow | Early returns, extract |
| Copy-paste | Maintenance burden | Extract shared code |
| Commented code | Clutter, confusion | Delete (use git history) |
| TODO without issue | Gets forgotten | Link to issue or remove |

## Positive Patterns to Praise

| Pattern | Why It's Good |
|---------|---------------|
| Guard clauses | Reduces nesting, clearer |
| Small functions | Focused, testable |
| Meaningful names | Self-documenting |
| Comprehensive tests | Prevents regressions |
| Clear error messages | Debugging easier |
| Type safety | Catches errors early |

## Review Communication

### Tone Guidelines

```
✅ "Consider using..." (collaborative)
❌ "You should..." (prescriptive)

✅ "I'm confused by..." (humble)
❌ "This is confusing" (accusatory)

✅ "Would it help to..." (suggestive)
❌ "You need to..." (demanding)
```

### Disagreement Handling

```
1. Assume good intent
2. Ask clarifying questions
3. Share your perspective with evidence
4. If stuck, escalate or defer to owner
5. Document decisions for future reference
```

## Related Skills

- `test-engineer` - Review test quality
- `refactor-guide` - Suggest refactorings
- `debugger` - Identify potential bugs
