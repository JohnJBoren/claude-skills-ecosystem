---
name: test-engineer
description: Testing strategy, test patterns, and coverage optimization for unit, integration, and E2E tests
version: 1.0.0
category: engineering
---

# Test Engineer

## When to Use

- Writing unit, integration, or E2E tests
- Improving test coverage
- Designing test strategies
- Creating mocks, stubs, and fixtures
- Debugging flaky tests

## Testing Pyramid

```
        /\
       /E2E\        Few, slow, high confidence
      /------\
     /Integration\   Medium count, medium speed
    /--------------\
   /    Unit Tests   \  Many, fast, focused
  /--------------------\
```

## Unit Test Patterns

### Jest (JavaScript/TypeScript)

```typescript
describe('Calculator', () => {
  let calculator: Calculator

  beforeEach(() => {
    calculator = new Calculator()
  })

  describe('add', () => {
    it('should add two positive numbers', () => {
      expect(calculator.add(2, 3)).toBe(5)
    })

    it('should handle negative numbers', () => {
      expect(calculator.add(-1, 1)).toBe(0)
    })

    it('should throw for non-numbers', () => {
      expect(() => calculator.add('a' as any, 1)).toThrow()
    })
  })
})
```

### pytest (Python)

```python
import pytest
from calculator import Calculator

@pytest.fixture
def calculator():
    return Calculator()

class TestCalculator:
    def test_add_positive_numbers(self, calculator):
        assert calculator.add(2, 3) == 5

    def test_add_negative_numbers(self, calculator):
        assert calculator.add(-1, 1) == 0

    def test_add_non_numbers_raises(self, calculator):
        with pytest.raises(TypeError):
            calculator.add("a", 1)

    @pytest.mark.parametrize("a,b,expected", [
        (1, 1, 2),
        (0, 0, 0),
        (-1, -1, -2),
    ])
    def test_add_parametrized(self, calculator, a, b, expected):
        assert calculator.add(a, b) == expected
```

## Mocking Patterns

### Jest Mocks

```typescript
// Mock module
jest.mock('./api', () => ({
  fetchUser: jest.fn()
}))

// Mock implementation
import { fetchUser } from './api'
const mockFetchUser = fetchUser as jest.MockedFunction<typeof fetchUser>

beforeEach(() => {
  mockFetchUser.mockResolvedValue({ id: 1, name: 'Test' })
})

it('should fetch user', async () => {
  const user = await getUser(1)
  expect(mockFetchUser).toHaveBeenCalledWith(1)
  expect(user.name).toBe('Test')
})
```

### pytest Mocks

```python
from unittest.mock import Mock, patch, MagicMock

def test_with_mock():
    mock_api = Mock()
    mock_api.fetch_user.return_value = {"id": 1, "name": "Test"}

    result = get_user(1, api=mock_api)

    mock_api.fetch_user.assert_called_once_with(1)
    assert result["name"] == "Test"

@patch('module.external_api')
def test_with_patch(mock_api):
    mock_api.return_value = {"data": "test"}
    result = function_under_test()
    assert result == expected
```

## Integration Test Patterns

```typescript
describe('User API Integration', () => {
  let app: Express
  let db: Database

  beforeAll(async () => {
    db = await createTestDatabase()
    app = createApp({ db })
  })

  afterAll(async () => {
    await db.close()
  })

  beforeEach(async () => {
    await db.clear()
  })

  it('should create and retrieve user', async () => {
    // Create
    const createRes = await request(app)
      .post('/users')
      .send({ name: 'Test', email: 'test@test.com' })
      .expect(201)

    // Retrieve
    const getRes = await request(app)
      .get(`/users/${createRes.body.id}`)
      .expect(200)

    expect(getRes.body.name).toBe('Test')
  })
})
```

## E2E Test Patterns (Playwright)

```typescript
import { test, expect } from '@playwright/test'

test.describe('Login Flow', () => {
  test('should login successfully', async ({ page }) => {
    await page.goto('/login')

    await page.fill('[data-testid="email"]', 'user@test.com')
    await page.fill('[data-testid="password"]', 'password123')
    await page.click('[data-testid="submit"]')

    await expect(page).toHaveURL('/dashboard')
    await expect(page.locator('[data-testid="welcome"]')).toBeVisible()
  })

  test('should show error for invalid credentials', async ({ page }) => {
    await page.goto('/login')
    await page.fill('[data-testid="email"]', 'wrong@test.com')
    await page.fill('[data-testid="password"]', 'wrong')
    await page.click('[data-testid="submit"]')

    await expect(page.locator('[data-testid="error"]')).toContainText('Invalid')
  })
})
```

## Quick Reference

| Test Type | Scope | Speed | When to Use |
|-----------|-------|-------|-------------|
| Unit | Single function/class | Fast | Logic, calculations |
| Integration | Multiple components | Medium | API, database |
| E2E | Full user flow | Slow | Critical paths |

## Test Naming Convention

```
test_[unit]_[scenario]_[expected_result]

# Examples:
test_add_positive_numbers_returns_sum
test_login_invalid_password_shows_error
test_checkout_empty_cart_disables_button
```

## Coverage Guidelines

| Coverage | Meaning |
|----------|---------|
| < 50% | Critical gaps, high risk |
| 50-70% | Acceptable for most projects |
| 70-80% | Good coverage |
| 80-90% | High coverage |
| > 90% | Diminishing returns |

## Common Pitfalls

- Testing implementation details instead of behavior
- Not isolating tests (shared state between tests)
- Flaky tests from timing/network issues
- Over-mocking (testing mocks, not code)
- Missing edge cases (null, empty, boundary)
- Slow test suites from too many E2E tests

## Flaky Test Fixes

| Symptom | Cause | Fix |
|---------|-------|-----|
| Random failures | Race condition | Add proper waits |
| Timeout errors | Slow environment | Increase timeout, optimize |
| Order-dependent | Shared state | Isolate with beforeEach |
| Network errors | External dependency | Mock external calls |

## Related Skills

- `debugger` - Debugging test failures
- `code-reviewer` - Review test quality
- `js-typescript` - JavaScript testing specifics
- `python-dev` - Python testing specifics
