---
name: git-workflow
description: Git best practices, branching strategies, commit conventions, and collaboration workflows
version: 1.0.0
category: engineering
---

# Git Workflow

## When to Use

- Version control best practices
- Branching strategies
- Commit message conventions
- Pull request workflows
- Resolving conflicts

## Branching Strategies

### GitHub Flow (Simple)

```
main (always deployable)
  └── feature/add-login
  └── feature/update-api
  └── fix/button-alignment
```

```bash
# Create feature branch
git checkout -b feature/my-feature

# Work, commit, push
git add .
git commit -m "feat: add new feature"
git push -u origin feature/my-feature

# Open PR, review, merge to main
```

### Git Flow (Releases)

```
main (production)
  └── develop (integration)
        ├── feature/x
        ├── feature/y
        └── release/1.0
              └── hotfix/urgent-fix
```

### Trunk-Based (CI/CD)

```
main (trunk)
  └── short-lived branches (< 1 day)
  └── feature flags for incomplete work
```

## Commit Message Convention

### Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

| Type | Use For |
|------|---------|
| `feat` | New feature |
| `fix` | Bug fix |
| `docs` | Documentation |
| `style` | Formatting (no code change) |
| `refactor` | Code restructuring |
| `perf` | Performance improvement |
| `test` | Adding tests |
| `chore` | Maintenance, deps |
| `ci` | CI/CD changes |

### Examples

```bash
# Feature
git commit -m "feat(auth): add OAuth2 login support"

# Bug fix
git commit -m "fix(api): handle null response from server"

# Breaking change
git commit -m "feat(api)!: change response format

BREAKING CHANGE: API now returns nested objects"

# With body
git commit -m "fix(cart): prevent duplicate items

- Add item ID check before adding
- Show error toast for duplicates
- Closes #123"
```

## Common Operations

### Undo Changes

```bash
# Discard working directory changes
git checkout -- file.txt
git restore file.txt          # Git 2.23+

# Unstage file
git reset HEAD file.txt
git restore --staged file.txt # Git 2.23+

# Undo last commit (keep changes)
git reset --soft HEAD~1

# Undo last commit (discard changes)
git reset --hard HEAD~1

# Revert a pushed commit
git revert <commit-hash>
```

### Stashing

```bash
# Save work in progress
git stash
git stash push -m "WIP: feature work"

# List stashes
git stash list

# Apply stash
git stash pop              # Apply and remove
git stash apply stash@{0}  # Apply and keep

# Drop stash
git stash drop stash@{0}
```

### Rebasing

```bash
# Rebase onto main
git checkout feature-branch
git rebase main

# Interactive rebase (squash, edit, reorder)
git rebase -i HEAD~3

# Continue after conflict resolution
git rebase --continue

# Abort rebase
git rebase --abort
```

### Cherry-pick

```bash
# Apply specific commit to current branch
git cherry-pick <commit-hash>

# Cherry-pick without committing
git cherry-pick -n <commit-hash>
```

## Conflict Resolution

```bash
# 1. Update and attempt merge
git checkout main
git pull
git checkout feature-branch
git merge main

# 2. See conflicts
git status

# 3. Edit conflicted files
<<<<<<< HEAD
your changes
=======
incoming changes
>>>>>>> main

# 4. Mark resolved and commit
git add .
git commit -m "fix: resolve merge conflicts"
```

## Quick Reference

| Task | Command |
|------|---------|
| Create branch | `git checkout -b branch-name` |
| Switch branch | `git checkout branch-name` |
| Delete branch | `git branch -d branch-name` |
| See history | `git log --oneline` |
| See changes | `git diff` |
| Blame | `git blame file.txt` |
| Find commit | `git log --grep="text"` |
| Clean untracked | `git clean -fd` |

## Pull Request Best Practices

### PR Checklist

```markdown
## Description
[What does this PR do?]

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation

## Testing
- [ ] Tests added/updated
- [ ] Manual testing done

## Checklist
- [ ] Code follows style guide
- [ ] Self-reviewed
- [ ] No console.log/debuggers
- [ ] Documentation updated
```

### Review Guidelines

```
✅ Small PRs (< 400 lines)
✅ Single responsibility
✅ Clear description
✅ Tests included
✅ No unrelated changes
```

## Git Configuration

```bash
# User setup
git config --global user.name "Your Name"
git config --global user.email "you@example.com"

# Useful aliases
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.ci commit
git config --global alias.st status
git config --global alias.lg "log --oneline --graph --all"

# Default branch name
git config --global init.defaultBranch main

# Auto-setup remote tracking
git config --global push.autoSetupRemote true
```

## Common Pitfalls

| Issue | Solution |
|-------|----------|
| Committing secrets | Use .gitignore, git-secrets |
| Giant commits | Commit early and often |
| Merge conflicts | Pull frequently, small branches |
| Lost work | Use branches, stash, never force push main |
| Wrong branch | Cherry-pick or rebase |

## Related Skills

- `ci-cd` - Automated workflows
- `code-reviewer` - PR review process
