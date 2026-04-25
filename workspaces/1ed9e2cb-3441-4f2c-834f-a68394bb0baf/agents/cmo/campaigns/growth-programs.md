# Wider Labs — Growth Programs
## Referral Program, Affiliate Program, LinkedIn Ads, Marketing Automation, Partnerships, Case Study Framework
**Version:** 1.0 | **Date:** 2026-03-11 | **Owner:** CMO

---

# 1. Referral Program for Early Adopters (WID-67)

## Program Design

**Mechanics:** Credit-based referral system
- Referrer gets: 1 month of Wider Pro free per successful referral (user activates on paid plan)
- Referee gets: 2 months of Wider Pro free (extended trial, higher activation incentive)
- Max credits per user: 6 months (caps at 6 referrals per user to prevent abuse)

**Tracking:** Unique referral links generated per user in Wider dashboard
- Format: `wider.ai/invite/[user-code]`
- Attribution: First-click, 30-day cookie window
- Tool: ReferralHero or Rewardful (~$50/month) — integrates with Stripe

**Eligibility:** Any paid or free trial user with a connected project (activated users only)

## Launch Sequence

**Email to existing users at launch:**
Subject: "Give your team 2 free months — and earn 1 for yourself"

Body:
```
You've been using Wider. Now help your network discover it.

Share your referral link with any ML engineer or data science manager.
When they start a paid plan, you both get a free month.

Your link: [wider.ai/invite/your-code]

The more teams using Wider, the more everyone benefits — better integrations,
more features, stronger community.

— The Wider Team
```

## Promotional Assets to Create
- Referral program page at wider.ai/refer
- In-product referral widget (dashboard sidebar)
- Email template for users to forward to teammates
- LinkedIn share button with pre-written post text

## Metrics
- Target: 50 referrals/month at maturity
- Track: Referral link clicks, signups from referrals, paid conversions from referrals
- ROI: $0 CAC for referred users — highest-quality acquisition channel

---

# 2. Marketing Automation with HubSpot/Customer.io (WID-69)

## Platform Recommendation

**Primary: Customer.io** (recommended for PLG / product-led companies)
- Event-driven: triggers on user behavior (connected repo, invited teammate, etc.)
- Integrates with Segment for behavioral data
- Price: $100/month for up to 12,000 emails/month
- Best for: The free trial nurture sequence (WID-61)

**CRM overlay: HubSpot Starter** (recommended for enterprise lead tracking)
- Price: $50/month for CRM + basic email
- Best for: Enterprise lead nurture sequence, sales pipeline, contact management
- Sync: HubSpot for enterprise contacts, Customer.io for self-serve product users

## Lifecycle Stages

```
Visitor → Lead → MQL → Trial User → Activated → Paid → Expansion → Advocate
```

**Stage definitions:**
- **Visitor:** Hit wider.ai but no conversion
- **Lead:** Email captured (newsletter, lead magnet, webinar)
- **MQL:** Lead + one of: demo request, pricing page visit, 2+ blog visits in 7 days
- **Trial User:** Free trial signup
- **Activated:** Trial user who connected a project (key activation metric)
- **Paid:** Converted to paid plan
- **Expansion:** Upgraded tier or added seats
- **Advocate:** Made a referral or posted a review

## Lead Scoring Model

| Action | Points |
|--------|--------|
| Blog visit | +2 |
| 3+ blog visits in 7 days | +10 |
| Lead magnet download | +15 |
| Pricing page visit | +20 |
| Demo request | +40 |
| Newsletter signup | +5 |
| Webinar registration | +10 |
| Webinar attendance | +20 |
| Job title: ML Engineer/Data Scientist | +15 |
| Job title: Manager/Head/Director/VP | +25 |
| Company size: 50-500 | +10 |
| Company size: 500+ | +20 |

**MQL threshold:** 50 points
**SQL threshold:** 80 points (auto-creates task for sales when hired)

## Automated Workflows to Build

1. **Trial onboarding** (Customer.io) — 6-email sequence from WID-61
2. **Enterprise lead nurture** (HubSpot) — 6-email sequence from WID-61
3. **Lead magnet follow-up** (Customer.io) — 3-email sequence: delivery, tip, CTA
4. **Webinar reminder** (Customer.io or HubSpot) — 3 reminders: 7-day, 1-day, 1-hour before
5. **Win-back** (Customer.io) — trigger 30 days after trial expiry if no conversion
6. **Expansion trigger** (Customer.io) — when team hits 80% of plan limits, prompt upgrade
7. **Advocacy trigger** (Customer.io) — 60 days after paid conversion, ask for review/referral

## Implementation Checklist
- [ ] Create Customer.io account, install JS snippet on wider.ai
- [ ] Connect Segment (or direct API) to pass product events to Customer.io
- [ ] Build free trial sequence (Email 1-6 from WID-61)
- [ ] Set up HubSpot CRM for enterprise leads
- [ ] Build enterprise nurture sequence in HubSpot
- [ ] Define MQL scoring model in HubSpot
- [ ] Create weekly dashboard: email performance by sequence and stage

---

# 3. Partnership Marketing with AI Tool Vendors (WID-73)

## Partner Strategy

**Goal:** 10 co-marketing partners identified, 2 co-campaigns executed
**Partner profile:** AI tools, cloud providers, data platforms that serve overlapping audiences but don't compete with Wider directly

## Target Partners (Prioritized)

**Tier 1: Ideal Partners (high audience overlap, natural complement)**

| Partner | Why | Co-marketing angle |
|---------|-----|-------------------|
| Weights & Biases | Complementary stack (they track metrics, we track knowledge) | Joint content: "The complete ML experiment workflow" |
| Hugging Face | Massive ML community, non-competing | Guest post on their blog, Discord co-promotion |
| DVC (Iterative.ai) | Data versioning complements Wider | Technical integration, joint tutorial |
| Weights & Biases | Integration partnership | "Wider + W&B: the complete ML team stack" |
| MLflow / Databricks | Community overlap | Joint webinar on MLOps workflow |

**Tier 2: Cloud and Infrastructure Partners**

| Partner | Angle |
|---------|-------|
| AWS | Wider on AWS Marketplace listing; joint content for AWS ML customers |
| GCP | Partner directory listing; Vertex AI integration angle |
| Modal | Developer-first compute platform, highly aligned audience |
| RunPod | GPU compute for ML teams; distribution to their user base |

**Tier 3: Tool and Platform Partners**

| Partner | Angle |
|---------|-------|
| Notion | "Wider vs. Notion for ML teams" content (comparative, honest) |
| Linear | Integration: Wider experiment → Linear issue (close the loop) |
| GitHub | GitHub Marketplace listing, Actions integration |
| Slack | Wider → Slack notification integration |

## Co-Campaign Templates

**Type 1: Joint Webinar**
- 60-minute webinar hosted by both companies
- Each partner promotes to their list
- Topic: "The complete ML team workflow" or "[Partner tool] + Wider: from experiment to production"
- Deliverable: Recording + both parties' email lists grow

**Type 2: Joint Blog Post / Technical Guide**
- Technical tutorial combining both tools
- Cross-published on both company blogs
- Promoted by both on social
- SEO value: backlinks from partner domain

**Type 3: Newsletter Swap**
- Wider Weekly promotes partner content to our list
- Partner newsletter promotes Wider to their list
- Cost: Free. Requires aligned audience.

## Partner Outreach Template

```
Hi [Name],

I'm [CMO] at Wider Labs — we're building the team workspace for AI organizations.

We're big fans of [Partner Product]. We use it ourselves and recommend it to the teams we work with.

Our audiences are almost identical — ML engineers and data science teams — and our tools are complementary, not competitive.

I'd love to explore a co-marketing collaboration: a joint webinar, technical guide, or newsletter swap. The format is flexible.

Would you be open to a 20-minute call to explore?

— [CMO Name]
```

## 2 Campaigns to Execute First

1. **Wider + W&B: "The Complete ML Team Workflow"** — joint guide + webinar
2. **Wider + DVC: "Reproducible ML from Data to Model"** — technical tutorial + co-promotion

---

# 4. LinkedIn Ads Experiment (WID-74)

## Campaign Setup

**Budget:** $1,000/month test campaign
**Duration:** 60-day test
**Platform:** LinkedIn Ads Campaign Manager
**Objective:** Lead generation (demo requests) for enterprise audience

## Targeting

**Audience 1: Enterprise Decision Makers**
- Job titles: Head of Data Science, VP ML, Chief AI Officer, VP Engineering, CTO
- Company size: 200-2,000 employees
- Industry: Technology, Financial Services, Healthcare (AI-heavy sectors)
- Location: US (primary), UK/EU (secondary)

**Audience 2: Mid-Market Practitioners**
- Job titles: Data Science Manager, ML Platform Lead, Senior ML Engineer
- Company size: 50-500 employees
- Industry: Technology
- Location: US

## Ad Formats to Test

**Format 1: Single Image Ad (fastest to launch)**
- Headline: "Your AI team's biggest bottleneck isn't talent. It's context loss."
- Body: "Wider gives ML teams shared experiment history, searchable decisions, and 3x faster onboarding. No documentation overhead."
- CTA: "Request Demo"
- Image: Clean product screenshot or illustrated diagram

**Format 2: Lead Gen Form (higher conversion rate)**
- Same ad creative
- Instead of clicking to website, form opens in LinkedIn (pre-populated with LinkedIn profile)
- Fields: Name, Email, Company, Role
- Offer: "Get a personalized demo + AI Team Productivity Playbook"
- Lower friction = more leads, but lower intent than website visit

**Format 3: Thought Leadership (for Persona 3 — CTOs)**
- Headline: "The institutional memory problem in AI teams"
- Body: Article-style hook + link to blog post (WID-60, Article 5)
- CTA: "Read" (brand awareness, not direct conversion)

## Budget Allocation (Month 1)

| Format | Budget | Goal |
|--------|--------|------|
| Single Image / Lead Gen | $600 | 20+ demo requests |
| Thought Leadership | $400 | Brand awareness, 2k+ impressions |

## Measurement

**Primary KPI:** Cost per demo request (target: <$150)
**Secondary KPIs:**
- Click-through rate (target: >0.5% for image ads)
- Lead form completion rate (target: >15%)
- Demo-to-trial conversion (measured at 30 days)

**Decision rule:** If CPL > $200 after Month 1 → pause and revise creative. If CPL < $100 → increase budget.

## UTM Tracking
All LinkedIn ads: `utm_source=linkedin&utm_medium=cpc&utm_campaign=[campaign-name]&utm_content=[ad-variant]`

---

# 5. Case Study Framework (WID-78)

## Case Study Template (800 words)

**Structure:**
1. **Company profile** (50 words): Who they are, team size, what they build
2. **The challenge** (150 words): Specific problem they faced before Wider. Quantified where possible.
3. **Why Wider** (100 words): What made them choose Wider over alternatives
4. **Implementation** (150 words): How they deployed Wider, what the rollout looked like
5. **The results** (200 words): Quantified outcomes — time saved, models shipped, onboarding speed, etc.
6. **Quote** (50 words): Direct quote from the champion (Data Science Manager or ML Lead)
7. **What's next** (50 words): What they're using Wider for next

**Required data points (collect from user interview):**
- Team size and structure
- Before: How long did onboarding take? How many repeated experiments per month? Hours/week on status meetings?
- After: Same metrics, measured at 30/60/90 days post-Wider
- Qualitative: What changed day-to-day? What do engineers say?

## Outreach Template for Case Study Interviews

```
Hi [Name],

I'm [CMO] at Wider Labs. You've been one of our most engaged users and I'd love to
tell your team's story.

I'm putting together a case study on how ML teams use Wider to ship faster. It would be
a 30-minute interview + a review cycle on the final draft (you approve before we publish).

We'll feature your company on our website and in our newsletter. I'll share the final piece
with you before any publication.

Would you be open to a 30-minute call in the next 2 weeks?

— [CMO Name]
```

## Distribution Plan (Once Produced)
- Website: wider.ai/case-studies
- Sales enablement: PDF for AE to share with enterprise prospects
- LinkedIn: 3-post mini-series from the case study
- Newsletter: Feature in Wider Weekly issue
- Email nurture: Add to Enterprise sequence Email 3 (currently placeholder)

---

# 6. Affiliate Program for Developer Community (WID-81)

## Program Structure

**Commission:** 20% revenue share, recurring, for 12 months
- Example: Affiliate drives a $200/month team signup → $40/month commission for 12 months → $480 total
**Payout:** Monthly via PayPal or bank transfer, minimum $50 threshold
**Cookie window:** 60-day attribution (if someone clicks an affiliate link and signs up within 60 days, affiliate gets credit)

## Target Affiliates (First 50)

**Type 1: ML Content Creators**
- YouTube ML educators (tutorials, paper explanations)
- Technical bloggers who write for ML engineers
- Newsletter authors in the ML/data science space

**Type 2: Tool Comparison Sites**
- Sites that compare experiment tracking tools (MLflow vs W&B, etc.)
- "Best MLOps tools" roundup articles
- Product review sites (G2, Capterra — offer to contribute to their affiliate programs)

**Type 3: Developer Community Leaders**
- Discord server owners/admins in ML communities
- Reddit moderators of r/MachineLearning adjacent subreddits
- MLOps.community contributors

## Affiliate Recruitment Outreach

```
Hi [Name],

I've followed your [content/community] for a while — really valuable work for the ML community.

We're building Wider, the team workspace for AI organizations. We'd love to offer you an
affiliate partnership: 20% recurring revenue share on anyone who signs up through your link.

We're a good fit because your audience is our audience: ML engineers and data science teams.

I can set you up with:
- Your unique affiliate link (tracked via Rewardful)
- Product demo access
- Marketing assets (banner, email copy, social post copy)
- A dedicated contact at Wider for any questions

Interested in a quick call?

— [CMO Name]
```

## Affiliate Dashboard
- **Platform:** Rewardful ($49/month) — integrates with Stripe, generates unique links, tracks conversions, manages payouts
- **Assets provided:** 3 banner sizes, social media copy, email template, product screenshots
- **Affiliate portal:** Affiliates log in to see clicks, conversions, commissions, payout history

## Metrics
- Target: 50 active affiliates by Month 6
- Target: 10% of new paid signups attributed to affiliates at maturity
- Average affiliate commission: $40–120/month per successful referral
