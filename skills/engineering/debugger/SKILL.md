---
name: debugger
description: Systematic debugging workflows, root cause analysis, and troubleshooting patterns
version: 1.0.0
category: engineering
---

# Debugger

## When to Use

- Tracking down bugs and errors
- Understanding unexpected behavior
- Performance profiling and optimization
- Memory leak detection
- Analyzing logs and stack traces

## Debugging Workflow

### Step 1: Reproduce

```
1. Get exact steps to reproduce
2. Identify minimum reproduction case
3. Note environment (OS, versions, config)
4. Document expected vs actual behavior
```

### Step 2: Isolate

```
1. Binary search through code/commits
2. Remove components until bug disappears
3. Add components back until bug appears
4. Narrow to smallest failing unit
```

### Step 3: Identify Root Cause

```
1. Form hypothesis about cause
2. Add targeted logging/breakpoints
3. Verify hypothesis with evidence
4. If wrong, form new hypothesis
```

### Step 4: Fix and Verify

```
1. Make minimal fix
2. Verify fix resolves issue
3. Check for regressions
4. Add test to prevent recurrence
```

## Console Debugging Patterns

### JavaScript/TypeScript

```typescript
// Structured logging
console.log('[Component] state:', JSON.stringify(state, null, 2))

// Conditional debugging
if (DEBUG) console.log('Debug info:', data)

// Performance timing
console.time('operation')
// ... code ...
console.timeEnd('operation')

// Stack trace
console.trace('How did we get here?')

// Group related logs
console.group('User Flow')
console.log('Step 1:', data1)
console.log('Step 2:', data2)
console.groupEnd()

// Table for arrays/objects
console.table(arrayOfObjects)
```

### Python

```python
import logging
logging.basicConfig(level=logging.DEBUG)
logger = logging.getLogger(__name__)

# Structured logging
logger.debug(f"Processing: {data!r}")
logger.info(f"Result: {result}")
logger.warning(f"Unexpected value: {value}")
logger.error(f"Failed: {error}", exc_info=True)

# Quick debugging
import pdb; pdb.set_trace()  # Interactive debugger

# Or with breakpoint() in Python 3.7+
breakpoint()

# Print with context
print(f"{__file__}:{inspect.currentframe().f_lineno} - {variable=}")
```

## Browser DevTools

### Network Debugging

```
1. Open Network tab
2. Filter by XHR/Fetch
3. Check request/response payloads
4. Look for failed requests (red)
5. Check timing waterfall
```

### Performance Profiling

```
1. Open Performance tab
2. Click Record
3. Perform slow action
4. Stop recording
5. Analyze flame chart for bottlenecks
```

### Memory Debugging

```
1. Open Memory tab
2. Take heap snapshot
3. Perform action
4. Take another snapshot
5. Compare for leaks
```

## Quick Reference

| Issue Type | First Check |
|------------|-------------|
| Crash | Stack trace, error message |
| Wrong output | Input values, logic flow |
| Performance | Profiler, timing logs |
| Memory leak | Heap snapshots, refs |
| Race condition | Timing, async flow |
| Network | Request/response, status |

## Common Bug Patterns

| Pattern | Symptom | Cause |
|---------|---------|-------|
| Off-by-one | Wrong count, missing item | Loop bounds |
| Null reference | Crash on property access | Missing null check |
| Race condition | Intermittent failures | Async timing |
| State mutation | Unexpected changes | Shared mutable state |
| Type coercion | Wrong comparisons | Implicit conversion |
| Closure capture | Wrong variable value | Loop variable capture |

## Git Bisect for Bug Hunting

```bash
# Start bisect
git bisect start

# Mark current (broken) as bad
git bisect bad

# Mark known good commit
git bisect good abc123

# Git checks out middle commit
# Test and mark:
git bisect good  # or
git bisect bad

# Repeat until found
# When done:
git bisect reset
```

## Log Analysis

### Grep Patterns

```bash
# Find errors
grep -i "error\|exception\|fail" app.log

# Get context around errors
grep -B 5 -A 5 "ERROR" app.log

# Count occurrences
grep -c "timeout" app.log

# Find in time range
grep "2024-01-15 1[0-2]:" app.log
```

### Log Correlation

```bash
# Follow request ID through logs
grep "req-123" *.log

# Find slow requests
grep "duration" app.log | awk '$NF > 1000'
```

## Error Message Analysis

```
Error: Cannot read property 'x' of undefined
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       1. 'x' is the property being accessed
       2. Something before .x is undefined
       3. Check what should have .x

TypeError: foo is not a function
           ^^^^^^^^^^^^^^^^^^^^^^
           1. foo exists but isn't a function
           2. Check foo's value and type
           3. Look for naming conflicts
```

## Debugging Mindset

| Do | Don't |
|----|-------|
| Form hypotheses | Randomly change code |
| Verify with evidence | Assume you know the cause |
| Change one thing at a time | Make multiple changes |
| Document findings | Forget what you tried |
| Take breaks | Tunnel vision for hours |

## Performance Debugging

### Node.js Profiling

```bash
# CPU profiling
node --prof app.js
node --prof-process isolate-*.log > profile.txt

# Memory profiling
node --inspect app.js
# Open chrome://inspect
```

### Python Profiling

```python
import cProfile
import pstats

# Profile function
cProfile.run('function_to_profile()', 'output.prof')

# Analyze
stats = pstats.Stats('output.prof')
stats.sort_stats('cumulative')
stats.print_stats(10)

# Or with line_profiler
# @profile decorator + kernprof -l -v script.py
```

## Related Skills

- `test-engineer` - Prevent bugs with tests
- `code-reviewer` - Catch bugs in review
- `refactor-guide` - Fix code structure issues
