---
name: data-analyst
description: Data analysis patterns, statistical methods, visualization selection, and insight extraction
version: 1.0.0
category: research
---

# Data Analyst

## When to Use

- Analyzing datasets
- Creating visualizations
- Statistical analysis
- Building dashboards
- Extracting insights

## Analysis Workflow

### 1. Define the Question

```
What are we trying to learn?
├── Business question (what decision does this inform?)
├── Data question (what data answers this?)
├── Success criteria (how do we know we've answered it?)
└── Constraints (timeline, data availability)
```

### 2. Collect & Clean Data

```python
import pandas as pd

# Load data
df = pd.read_csv('data.csv')

# Explore
df.head()
df.info()
df.describe()

# Clean
df = df.dropna()                    # Remove nulls
df = df.drop_duplicates()           # Remove dupes
df['date'] = pd.to_datetime(df['date'])  # Fix types
df = df[df['value'] > 0]            # Filter invalid
```

### 3. Explore & Analyze

```python
# Distributions
df['column'].hist()
df['column'].value_counts()

# Relationships
df.corr()
df.groupby('category')['value'].mean()

# Time trends
df.set_index('date')['value'].resample('M').mean().plot()
```

### 4. Visualize & Communicate

```python
import matplotlib.pyplot as plt
import seaborn as sns

# Choose appropriate chart
sns.barplot(data=df, x='category', y='value')
plt.title('Value by Category')
plt.savefig('chart.png')
```

## Statistical Methods

### Descriptive Statistics

| Metric | Purpose | pandas |
|--------|---------|--------|
| Mean | Central tendency | `df['col'].mean()` |
| Median | Robust center | `df['col'].median()` |
| Std Dev | Spread | `df['col'].std()` |
| Percentiles | Distribution | `df['col'].quantile([.25, .5, .75])` |

### Hypothesis Testing

```python
from scipy import stats

# T-test (compare two groups)
group_a = df[df['variant'] == 'A']['value']
group_b = df[df['variant'] == 'B']['value']
t_stat, p_value = stats.ttest_ind(group_a, group_b)

# Chi-square (categorical association)
contingency = pd.crosstab(df['category'], df['outcome'])
chi2, p, dof, expected = stats.chi2_contingency(contingency)

# Correlation
corr, p_value = stats.pearsonr(df['x'], df['y'])
```

### Interpretation Guide

| p-value | Interpretation |
|---------|----------------|
| < 0.01 | Strong evidence |
| 0.01 - 0.05 | Moderate evidence |
| 0.05 - 0.10 | Weak evidence |
| > 0.10 | No significant evidence |

## Visualization Selection

| Data Type | Chart Type |
|-----------|------------|
| Comparison (few items) | Bar chart |
| Comparison (many items) | Horizontal bar |
| Distribution | Histogram, box plot |
| Trend over time | Line chart |
| Part of whole | Pie chart (few), stacked bar |
| Relationship | Scatter plot |
| Correlation matrix | Heatmap |
| Geographic | Map/choropleth |

## SQL Patterns

### Aggregations

```sql
SELECT
  category,
  COUNT(*) as count,
  SUM(value) as total,
  AVG(value) as average,
  PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY value) as median
FROM table
GROUP BY category
ORDER BY total DESC
```

### Window Functions

```sql
SELECT
  date,
  value,
  SUM(value) OVER (ORDER BY date) as cumulative,
  AVG(value) OVER (ORDER BY date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) as moving_avg,
  LAG(value) OVER (ORDER BY date) as previous_value,
  value - LAG(value) OVER (ORDER BY date) as change
FROM table
```

### Cohort Analysis

```sql
WITH cohorts AS (
  SELECT
    user_id,
    DATE_TRUNC('month', first_purchase) as cohort_month,
    DATE_TRUNC('month', purchase_date) as purchase_month
  FROM purchases
)
SELECT
  cohort_month,
  purchase_month,
  COUNT(DISTINCT user_id) as users
FROM cohorts
GROUP BY 1, 2
ORDER BY 1, 2
```

## Insight Communication

### Findings Template

```markdown
## Finding: [Headline with key number]

**Insight**: [1-2 sentence summary]

**Evidence**:
- [Metric 1]: [Value] ([comparison/benchmark])
- [Metric 2]: [Value] ([change over time])

**Visualization**: [Chart showing the insight]

**Recommendation**: [What to do based on this]

**Confidence**: [High/Medium/Low] because [reason]
```

### Dashboard Design

```
Layout:
┌─────────────────────────────────────┐
│  KPIs (top-level metrics)           │
├─────────────────┬───────────────────┤
│  Trend Chart    │  Comparison Chart │
├─────────────────┼───────────────────┤
│  Breakdown      │  Detail Table     │
└─────────────────┴───────────────────┘

Principles:
- Most important info at top
- Filter controls accessible
- Consistent time periods
- Clear labels and legends
```

## Quick Reference

| Tool | Use Case |
|------|----------|
| pandas | Data manipulation |
| numpy | Numerical operations |
| matplotlib | Basic plotting |
| seaborn | Statistical visualization |
| plotly | Interactive charts |
| SQL | Database queries |
| Excel/Sheets | Quick analysis |

## Common Pitfalls

| Pitfall | Solution |
|---------|----------|
| Correlation ≠ causation | Identify confounders |
| Small sample size | Calculate confidence intervals |
| Selection bias | Understand data collection |
| Outliers skewing | Use median, investigate outliers |
| Misleading scales | Start axes at zero (usually) |

## Related Skills

- `deep-researcher` - Research methodology
- `product-manager` - Metrics for product decisions
- `ux-researcher` - User analytics
