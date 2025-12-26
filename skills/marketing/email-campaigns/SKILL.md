---
name: email-campaigns
description: Email marketing workflows, automation sequences, deliverability, and optimization
version: 1.0.0
category: marketing
---

# Email Campaigns

## When to Use

- Building email sequences
- Optimizing deliverability
- Creating newsletters
- Designing automation flows
- Improving engagement

## Email Types

| Type | Purpose | Frequency |
|------|---------|-----------|
| Newsletter | Value, updates | Weekly |
| Welcome series | Onboarding | Once |
| Nurture sequence | Education | Automated |
| Promotional | Offers, launches | As needed |
| Transactional | Receipts, alerts | Triggered |
| Re-engagement | Win back inactive | Monthly |

## Welcome Sequence

```
Day 0: Welcome + What to expect
Day 1: Quick win / best resource
Day 3: Core value + story
Day 5: Product intro (soft)
Day 7: Social proof + CTA
Day 10: Check-in + segment
```

### Email Templates

**Day 0: Welcome**
```
Subject: Welcome to [Brand]! Here's what's next

Hi [Name],

Welcome! You're now part of [X] subscribers who [benefit].

Here's what you'll get:
• Weekly [type of content]
• Exclusive [benefit]
• First access to [offering]

To make sure you never miss an email:
1. Add [email] to your contacts
2. Reply to this email with "Hi!"

Talk soon,
[Sender]

P.S. [Quick value/link to best resource]
```

## Subject Line Formulas

### Patterns That Work

```
Curiosity: "This changed everything..."
Number: "5 ways to [benefit]"
Question: "Struggling with [problem]?"
Personal: "[Name], quick question"
Urgency: "Last chance: [offer]"
How-to: "How to [achieve outcome]"
Story: "I almost gave up, then..."
Benefit: "[Result] in [timeframe]"
```

### A/B Testing Priority

```
1. Subject line (biggest impact)
2. Sender name
3. Preview text
4. CTA button
5. Send time
```

## Email Structure

```
┌─────────────────────────────┐
│  Subject + Preview Text     │
├─────────────────────────────┤
│  Header/Logo                │
├─────────────────────────────┤
│  Hook (first line)          │
├─────────────────────────────┤
│  Problem/Context            │
├─────────────────────────────┤
│  Solution/Value             │
├─────────────────────────────┤
│  CTA Button                 │
├─────────────────────────────┤
│  P.S. (reinforcement)       │
├─────────────────────────────┤
│  Footer (unsubscribe)       │
└─────────────────────────────┘
```

## Automation Flows

### Lead Nurture

```
Trigger: Form submission
    ↓
Day 0: Lead magnet delivery
    ↓
Day 2: Educational content #1
    ↓
Day 5: Case study
    ↓
Day 8: Educational content #2
    ↓
Day 12: Soft pitch
    ↓
Branch: Clicked? → Sales sequence
        No click? → Re-engage
```

### Onboarding

```
Trigger: Sign up
    ↓
Immediate: Welcome + getting started
    ↓
Day 1: Key feature #1
    ↓
Day 3: Key feature #2
    ↓
Day 5: Success story
    ↓
Day 7: Check-in (need help?)
    ↓
Branch: Active? → Upgrade prompt
        Inactive? → Win-back
```

### Cart Abandonment

```
Trigger: Cart abandoned
    ↓
1 hour: "Forgot something?"
    ↓
24 hours: Reminder + reviews
    ↓
48 hours: Scarcity/urgency
    ↓
72 hours: Final reminder + incentive
```

## Deliverability

### Best Practices

```
✅ Authenticate: SPF, DKIM, DMARC
✅ Clean list regularly
✅ Use double opt-in
✅ Easy unsubscribe
✅ Consistent sending frequency
✅ Monitor bounce rates

❌ Purchased lists
❌ Misleading subject lines
❌ Too many images
❌ Spammy words
❌ Broken links
```

### Spam Words to Avoid

```
High risk: Free, Urgent, Act now, Limited time
Medium risk: Guarantee, No obligation, Order now
Context-dependent: Click, Buy, Offer
```

### Health Metrics

| Metric | Good | Warning |
|--------|------|---------|
| Open rate | > 20% | < 15% |
| Click rate | > 2.5% | < 1.5% |
| Bounce rate | < 2% | > 5% |
| Unsubscribe | < 0.5% | > 1% |
| Spam complaints | < 0.1% | > 0.1% |

## Segmentation

### Common Segments

```
By engagement:
- Active (opened in 30 days)
- Engaged (clicked in 60 days)
- At-risk (no activity 60-90 days)
- Inactive (no activity 90+ days)

By behavior:
- Purchased vs. not
- Product interest
- Content preferences

By demographic:
- Role/industry
- Company size
- Location
```

## Quick Reference

| Element | Best Practice |
|---------|---------------|
| Subject | 6-10 words, clear benefit |
| Preview | Extend subject, add curiosity |
| From name | Person > Company |
| CTA | One clear action, button |
| Length | 50-200 words typical |
| Images | Minimal, alt text required |

## Testing Checklist

```
□ Subject line clear and compelling
□ Preview text supports subject
□ Links all work
□ Images have alt text
□ Mobile responsive
□ Unsubscribe visible
□ Personalization working
□ Sent from correct sender
□ Tracking enabled
```

## Common Pitfalls

| Pitfall | Solution |
|---------|----------|
| Low open rates | A/B test subjects, clean list |
| Low clicks | Clearer CTA, better content |
| High unsubscribes | Better segmentation, frequency |
| Spam folder | Check authentication, avoid triggers |
| No replies | Make emails conversational |

## Related Skills

- `copywriter` - Email copy
- `content-strategist` - Content planning
- `social-media` - Cross-channel
