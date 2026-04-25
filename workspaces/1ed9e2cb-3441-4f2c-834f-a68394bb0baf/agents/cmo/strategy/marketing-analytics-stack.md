# Wider Labs — Marketing Attribution & Analytics Stack
**Version:** 1.0 | **Date:** 2026-03-11 | **Owner:** CMO

---

## Overview

This document defines the marketing analytics infrastructure for Wider Labs: what to install, how to configure attribution, and what to measure weekly.

---

## Analytics Stack (Recommended)

### Layer 1: Web Analytics

**Primary: Plausible Analytics** (recommended for launch)
- Why: Privacy-first, no cookie banner required, lightweight script (< 1KB), GDPR compliant
- Cost: $9/month for up to 10k pageviews
- Install: One `<script>` tag on wider.ai, set up goals for key conversions
- Key views: Top pages, traffic sources, conversion funnels, UTM campaigns

**Secondary (add at 10k+ monthly visitors): Google Analytics 4**
- Why: Needed for Google Ads attribution, richer event tracking, funnel analysis
- Cost: Free
- Configure: Custom events for trial signup, demo request, pricing page visit, blog subscription
- Note: Requires cookie consent banner (use Cookiebot or similar — ~$10/month)

**Data warehouse (add at Series A+):** Segment → BigQuery → Looker/Metabase for full data stack

---

### Layer 2: UTM Tracking (Required from Day 1)

Every external link that drives traffic to wider.ai MUST include UTM parameters. No exceptions.

**UTM structure:**
```
?utm_source=[source]&utm_medium=[medium]&utm_campaign=[campaign]&utm_content=[variant]
```

**Standard sources:**
| Source | Medium | Example use |
|--------|--------|-------------|
| linkedin | social | LinkedIn organic posts |
| twitter | social | Twitter/X posts |
| linkedin | cpc | LinkedIn paid ads |
| google | cpc | Google paid ads |
| newsletter | email | Wider Weekly links |
| nurture | email | Email sequences (WID-61) |
| hacker-news | social | HN Show HN posts |
| reddit | social | Reddit ML communities |
| [partner] | referral | Partner co-marketing |
| [influencer] | influencer | Influencer content |

**Tool to generate UTMs at scale:** Use a shared Google Sheet or Notion database where any team member can generate UTM links. Prevents inconsistency.

---

### Layer 3: Marketing Attribution

**Model: First-touch + Last-touch (both tracked)**

At Wider's stage, run both:
- **First-touch** tells you which channel created awareness (where did they first hear of Wider?)
- **Last-touch** tells you which channel drove conversion (what pushed them to sign up?)

**How to implement:**
1. Use Plausible's UTM tracking (auto-captures first and last touch via utm params)
2. For email sequences, add `utm_campaign=nurture-trial` or `utm_campaign=nurture-enterprise` to all CTAs
3. For trial signup form: include hidden `referrer` field populated by JavaScript from the UTM params
4. Store: First UTM params on first visit (cookie or localStorage), Last UTM params on conversion

**Multi-touch attribution (add at Series A):** Tools like Triple Whale, Northbeam, or Rockerbox for PLG companies — when paid channels are significant.

---

### Layer 4: Conversion Tracking

**Key conversion events to track:**

| Event | Description | Tool |
|-------|-------------|------|
| `signup` | Free trial account created | Plausible + GA4 |
| `demo_request` | Enterprise demo form submitted | Plausible + GA4 |
| `repo_connected` | First project connected (activation) | Product analytics (Mixpanel/PostHog) |
| `teammate_invited` | First teammate added | Product analytics |
| `paid_conversion` | Upgrade to paid plan | Revenue analytics (Stripe) |
| `blog_subscribe` | Newsletter signup | Plausible + email tool |
| `lead_magnet_download` | Playbook downloaded | Plausible + email tool |

**Product analytics:** Add **PostHog** (open source, self-hostable) for in-product event tracking from day 1. Track the activation funnel: signup → repo connected → teammate invited → second session. This is the core PLG funnel.

---

## Marketing KPI Dashboard

**Update:** Weekly (every Monday morning)
**Audience:** CMO, CEO, relevant team leads

---

### Weekly KPI Dashboard Template

```
## Wider Marketing Dashboard — Week of [DATE]

### Pipeline Metrics
- New trial signups this week: [X] | MTD: [X] | MoM change: [+X%]
- New demo requests this week: [X] | MTD: [X]
- Trial-to-paid conversion rate (30-day): [X%]
- MQL count (marketing qualified leads): [X]

### Acquisition Metrics
- Total website sessions: [X] | vs prior week: [+X%]
- Top traffic sources: 1. [source] [X%] | 2. [source] [X%] | 3. [source] [X%]
- Organic (SEO) sessions: [X] | MoM: [+X%]
- Blog sessions: [X] | Top article: [title] ([X] sessions)

### Email Metrics
- Trial nurture: Open rate [X%] | Click rate [X%] | Unsubscribes [X]
- Enterprise nurture: Open rate [X%] | Click rate [X%] | Demos booked [X]
- Wider Weekly: Subscribers [X] | Open rate [X%]

### Social Metrics
- LinkedIn: Followers [X] | Post impressions this week [X] | Engagements [X]
- Twitter/X: Followers [X] | Impressions [X] | Link clicks [X]

### Content Metrics
- Blog posts published this week: [X]
- Lead magnet downloads this week: [X]
- SEO: Indexed pages [X] | Avg position for tracked keywords [X]

### CAC & Efficiency (Monthly)
- Blended CAC: $[X]
- CAC by channel: Organic $[X] | Paid $[X] | Referral $[X]
- LTV:CAC ratio: [X]:1 (target: 3:1 minimum)
- Marketing spend vs. pipeline: $[X] spend / $[X] pipeline created
```

---

## Attribution Model for Budget Decisions

**At launch (0–$5k/month marketing spend):** Track everything manually via UTM + Plausible. Attribution is directional, not precise — that's fine.

**At growth ($5k–$50k/month spend):** Add GA4, configure custom conversion funnels, use UTM first-touch for budget allocation decisions. Consider HubSpot or Customer.io for lead tracking.

**At scale ($50k+/month):** Full multi-touch attribution model, data warehouse (BigQuery), BI tool (Metabase or Looker). Hire or contract a marketing analyst.

---

## Implementation Checklist

### Day 1 (Do Now)
- [ ] Install Plausible on wider.ai (1 hour)
- [ ] Create UTM tracking spreadsheet and share with team (30 minutes)
- [ ] Configure Plausible goals for key conversions (2 hours)

### Week 1
- [ ] Install PostHog on Wider Platform for product analytics
- [ ] Set up Stripe revenue dashboard (MRR, churn, trial conversion)
- [ ] Configure signup form to capture UTM first-touch data

### Month 1
- [ ] Build first weekly marketing dashboard (Google Sheets or Notion)
- [ ] Set up GA4 (when cookie consent is ready)
- [ ] Create email performance tracking in Customer.io (open/click/conversion rates)

### Quarter 1
- [ ] Run first CAC analysis by channel
- [ ] Evaluate Segment + data warehouse if team is growing
- [ ] Set quarterly KPI targets based on Week 1–12 baseline data

---

## Key Metrics Benchmarks (SaaS / PLG context)

| Metric | Poor | Average | Good | Best-in-class |
|--------|------|---------|------|---------------|
| Trial-to-paid conversion | <5% | 5-15% | 15-25% | 25%+ |
| Email open rate (nurture) | <15% | 20-30% | 30-40% | 40%+ |
| Organic traffic % of total | <20% | 30-50% | 50-70% | 70%+ |
| LTV:CAC | <1:1 | 2:1 | 3:1 | 5:1+ |
| Time to activation | >7 days | 3-7 days | 1-3 days | <24 hours |
| Blog email subscriber growth | <10%/mo | 10-20%/mo | 20-30%/mo | 30%+/mo |
