---
name: frontend-design
description: UI/UX implementation patterns, component design, accessibility, and design systems
version: 1.0.0
category: product
---

# Frontend Design

## When to Use

- Implementing UI designs
- Building component libraries
- Ensuring accessibility
- Creating responsive layouts
- Applying design systems

## Design Principles

### Visual Hierarchy

```
1. Size - Larger = more important
2. Color - Contrast draws attention
3. Spacing - White space groups elements
4. Position - Top-left reads first (LTR)
5. Typography - Weight and style signal importance
```

### Layout Patterns

```
┌─────────────────────────────┐
│         Header              │
├──────┬──────────────────────┤
│ Side │     Content          │
│ bar  │                      │
│      │                      │
├──────┴──────────────────────┤
│         Footer              │
└─────────────────────────────┘

Common:
- Holy Grail (header, 3 cols, footer)
- Dashboard (sidebar + main)
- Card grid
- Split screen
```

## CSS Patterns

### Flexbox

```css
/* Center everything */
.center {
  display: flex;
  justify-content: center;
  align-items: center;
}

/* Space between */
.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

/* Stack vertically */
.stack {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}
```

### CSS Grid

```css
/* Basic grid */
.grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 1rem;
}

/* Responsive grid */
.responsive-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1rem;
}

/* Named areas */
.layout {
  display: grid;
  grid-template-areas:
    "header header"
    "sidebar content"
    "footer footer";
  grid-template-columns: 250px 1fr;
}
```

### Responsive Design

```css
/* Mobile-first breakpoints */
/* Base: mobile */
.container { padding: 1rem; }

/* Tablet: 768px+ */
@media (min-width: 768px) {
  .container { padding: 2rem; }
}

/* Desktop: 1024px+ */
@media (min-width: 1024px) {
  .container { padding: 3rem; max-width: 1200px; }
}
```

## Component Patterns

### Button Variants

```css
.btn {
  padding: 0.5rem 1rem;
  border-radius: 0.375rem;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s;
}

.btn-primary {
  background: #3b82f6;
  color: white;
}

.btn-primary:hover {
  background: #2563eb;
}

.btn-secondary {
  background: transparent;
  border: 1px solid #e5e7eb;
}

.btn:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}
```

### Card Component

```css
.card {
  background: white;
  border-radius: 0.5rem;
  box-shadow: 0 1px 3px rgba(0,0,0,0.1);
  overflow: hidden;
}

.card-header {
  padding: 1rem;
  border-bottom: 1px solid #e5e7eb;
}

.card-body {
  padding: 1rem;
}

.card-footer {
  padding: 1rem;
  background: #f9fafb;
}
```

### Form Elements

```css
.input {
  width: 100%;
  padding: 0.5rem 0.75rem;
  border: 1px solid #d1d5db;
  border-radius: 0.375rem;
  transition: border-color 0.2s;
}

.input:focus {
  outline: none;
  border-color: #3b82f6;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.input-error {
  border-color: #ef4444;
}

.label {
  display: block;
  margin-bottom: 0.25rem;
  font-weight: 500;
}
```

## Accessibility (a11y)

### Essential Checklist

```
□ Semantic HTML (header, nav, main, etc.)
□ Alt text on images
□ Keyboard navigable (tab order)
□ Focus indicators visible
□ Color contrast (4.5:1 text, 3:1 UI)
□ ARIA labels where needed
□ Form labels linked to inputs
□ Skip navigation link
□ Responsive text (no fixed px)
□ Touch targets (min 44x44px)
```

### ARIA Patterns

```html
<!-- Buttons that aren't <button> -->
<div role="button" tabindex="0" aria-pressed="false">
  Toggle
</div>

<!-- Loading states -->
<button aria-busy="true" aria-label="Saving...">
  Save
</button>

<!-- Live regions -->
<div aria-live="polite" aria-atomic="true">
  Form submitted successfully
</div>

<!-- Hidden but accessible -->
<span class="sr-only">Open menu</span>
```

### Screen Reader Only

```css
.sr-only {
  position: absolute;
  width: 1px;
  height: 1px;
  padding: 0;
  margin: -1px;
  overflow: hidden;
  clip: rect(0, 0, 0, 0);
  border: 0;
}
```

## Design Tokens

```css
:root {
  /* Colors */
  --color-primary: #3b82f6;
  --color-secondary: #6b7280;
  --color-success: #22c55e;
  --color-error: #ef4444;

  /* Typography */
  --font-sans: system-ui, sans-serif;
  --font-mono: ui-monospace, monospace;

  /* Spacing */
  --space-1: 0.25rem;
  --space-2: 0.5rem;
  --space-4: 1rem;
  --space-8: 2rem;

  /* Radii */
  --radius-sm: 0.25rem;
  --radius-md: 0.375rem;
  --radius-lg: 0.5rem;

  /* Shadows */
  --shadow-sm: 0 1px 2px rgba(0,0,0,0.05);
  --shadow-md: 0 4px 6px rgba(0,0,0,0.1);
}
```

## Animation

### Transitions

```css
/* Smooth hover */
.element {
  transition: transform 0.2s ease, opacity 0.2s ease;
}

.element:hover {
  transform: translateY(-2px);
  opacity: 0.9;
}

/* Prefer reduced motion */
@media (prefers-reduced-motion: reduce) {
  * {
    animation: none !important;
    transition: none !important;
  }
}
```

### Keyframe Animations

```css
@keyframes fadeIn {
  from { opacity: 0; transform: translateY(10px); }
  to { opacity: 1; transform: translateY(0); }
}

.animate-in {
  animation: fadeIn 0.3s ease-out;
}
```

## Quick Reference

| Pattern | Use Case |
|---------|----------|
| Flexbox | 1D layouts, alignment |
| Grid | 2D layouts, complex |
| CSS Variables | Theming, consistency |
| Clamp() | Responsive sizing |
| Container queries | Component-level responsive |

## Common Pitfalls

| Pitfall | Solution |
|---------|----------|
| Fixed heights | Use min-height or auto |
| Pixel fonts | Use rem/em for scaling |
| Missing focus styles | Always style :focus |
| Low contrast | Test with tools |
| Breaking on small screens | Mobile-first approach |

## Related Skills

- `ux-researcher` - User needs inform design
- `code-reviewer` - Review UI code
- `js-typescript` - Interactive components
