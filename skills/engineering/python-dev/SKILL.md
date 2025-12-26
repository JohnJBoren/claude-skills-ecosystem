---
name: python-dev
description: Python development patterns, package management, type hints, testing, and virtual environments
version: 1.0.0
category: engineering
---

# Python Development

## When to Use

- Writing Python code
- Managing packages with pip, poetry, or uv
- Adding type hints for better tooling
- Setting up virtual environments
- Testing with pytest

## Virtual Environments

### venv (Standard Library)

```bash
# Create
python -m venv venv

# Activate
source venv/bin/activate   # macOS/Linux
venv\Scripts\activate       # Windows

# Deactivate
deactivate

# Install packages
pip install -r requirements.txt
```

### Poetry (Recommended)

```bash
# Install poetry
curl -sSL https://install.python-poetry.org | python3 -

# New project
poetry new my-project
poetry init  # In existing project

# Add dependencies
poetry add requests
poetry add --dev pytest

# Install all
poetry install

# Run in environment
poetry run python script.py
poetry shell  # Activate shell
```

### uv (Fastest)

```bash
# Install uv
curl -LsSf https://astral.sh/uv/install.sh | sh

# Create venv
uv venv

# Install packages (10-100x faster than pip)
uv pip install requests
uv pip install -r requirements.txt

# Sync from lockfile
uv pip sync requirements.txt
```

## Type Hints

### Basic Types

```python
from typing import Optional, List, Dict, Tuple, Union, Callable

def greet(name: str) -> str:
    return f"Hello, {name}"

def process(items: List[int]) -> Dict[str, int]:
    return {"sum": sum(items), "count": len(items)}

def maybe_parse(data: str) -> Optional[int]:
    try:
        return int(data)
    except ValueError:
        return None

# Union types (Python 3.10+)
def handle(value: int | str) -> str:
    return str(value)

# Callable
def apply(fn: Callable[[int], int], value: int) -> int:
    return fn(value)
```

### Type Aliases and Generics

```python
from typing import TypeVar, Generic, TypeAlias

# Type alias
UserId: TypeAlias = int
UserMap: TypeAlias = Dict[UserId, "User"]

# Generic type variable
T = TypeVar("T")
K = TypeVar("K")
V = TypeVar("V")

def first(items: List[T]) -> T | None:
    return items[0] if items else None

# Generic class
class Result(Generic[T]):
    def __init__(self, value: T | None, error: str | None = None):
        self.value = value
        self.error = error

    def is_ok(self) -> bool:
        return self.error is None
```

### Protocols (Structural Typing)

```python
from typing import Protocol

class Drawable(Protocol):
    def draw(self) -> None: ...

def render(item: Drawable) -> None:
    item.draw()

# Any class with draw() method works
class Circle:
    def draw(self) -> None:
        print("Drawing circle")

render(Circle())  # Works!
```

## Project Structure

```
my_project/
├── pyproject.toml       # Project metadata and dependencies
├── src/
│   └── my_project/
│       ├── __init__.py
│       ├── main.py
│       └── utils.py
├── tests/
│   ├── __init__.py
│   ├── conftest.py      # Shared fixtures
│   └── test_main.py
├── docs/
└── README.md
```

### pyproject.toml

```toml
[project]
name = "my-project"
version = "0.1.0"
description = "Project description"
requires-python = ">=3.10"
dependencies = [
    "requests>=2.28.0",
    "pydantic>=2.0.0",
]

[project.optional-dependencies]
dev = [
    "pytest>=7.0.0",
    "mypy>=1.0.0",
    "ruff>=0.1.0",
]

[build-system]
requires = ["hatchling"]
build-backend = "hatchling.build"

[tool.pytest.ini_options]
testpaths = ["tests"]
addopts = "-v --tb=short"

[tool.mypy]
strict = true
python_version = "3.10"

[tool.ruff]
line-length = 88
select = ["E", "F", "I", "N", "W"]
```

## Testing with pytest

```python
import pytest
from my_project import process

# Basic test
def test_process_returns_sum():
    result = process([1, 2, 3])
    assert result["sum"] == 6

# Parametrized test
@pytest.mark.parametrize("input,expected", [
    ([1, 2], 3),
    ([], 0),
    ([-1, 1], 0),
])
def test_process_sum(input, expected):
    assert process(input)["sum"] == expected

# Fixtures
@pytest.fixture
def sample_data():
    return {"users": [{"id": 1, "name": "Test"}]}

def test_with_fixture(sample_data):
    assert len(sample_data["users"]) == 1

# Async tests
@pytest.mark.asyncio
async def test_async_function():
    result = await async_fetch()
    assert result is not None

# Exception testing
def test_raises_on_invalid():
    with pytest.raises(ValueError, match="invalid"):
        validate("bad input")
```

## Quick Reference

| Tool | Purpose |
|------|---------|
| `pip` | Package installer |
| `poetry` | Dependency management |
| `uv` | Fast package installer |
| `pytest` | Testing framework |
| `mypy` | Static type checker |
| `ruff` | Fast linter/formatter |
| `black` | Code formatter |

## Common Commands

```bash
# Type checking
mypy src/

# Linting
ruff check src/
ruff check --fix src/  # Auto-fix

# Formatting
ruff format src/
# or
black src/

# Testing
pytest
pytest -v                    # Verbose
pytest -k "test_name"        # Filter by name
pytest --cov=src             # Coverage
pytest -x                    # Stop on first failure

# Package building
python -m build
pip install -e .             # Editable install
```

## Common Pitfalls

| Pitfall | Problem | Fix |
|---------|---------|-----|
| Mutable defaults | `def f(x=[])` shares list | Use `None` default |
| Late binding | Closures capture by ref | Use default arg `i=i` |
| Import cycles | Circular imports | Restructure or TYPE_CHECKING |
| Global state | Hard to test | Dependency injection |
| `except:` bare | Catches everything | Catch specific exceptions |

## Async Python

```python
import asyncio
import aiohttp

async def fetch(url: str) -> dict:
    async with aiohttp.ClientSession() as session:
        async with session.get(url) as response:
            return await response.json()

async def fetch_all(urls: list[str]) -> list[dict]:
    tasks = [fetch(url) for url in urls]
    return await asyncio.gather(*tasks)

# Run async code
asyncio.run(fetch_all(["http://example.com"]))
```

## Related Skills

- `test-engineer` - pytest patterns
- `debugger` - Python debugging
- `refactor-guide` - Code improvement
